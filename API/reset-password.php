<?php
declare(strict_types=1);

// السماح لتطبيق Flutter Web بالاتصال
$origin = $_SERVER['HTTP_ORIGIN'] ?? '';

if (preg_match(
    '~^https?://localhost(?::[0-9]+)?$~',
    $origin
)) {
    header('Access-Control-Allow-Origin: ' . $origin);
    header('Access-Control-Allow-Credentials: true');
    header('Vary: Origin');
}

header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');
header('Access-Control-Max-Age: 600');

// معالجة طلب OPTIONS
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

require_once __DIR__ . '/bootstrap.php';

begin_session();

$userId = (int)($_SESSION['password_reset_user_id'] ?? 0);
$expiresAt = (int)($_SESSION['password_reset_expires_at'] ?? 0);
if ($userId < 1 || $expiresAt < time()) {
    unset($_SESSION['password_reset_user_id'], $_SESSION['password_reset_expires_at']);
    json_response(['ok' => false, 'error' => 'verification_required'], 401);
}

$data = post_data();
$password = is_string($data['password'] ?? null) ? $data['password'] : '';
if (strlen($password) < 8 || !preg_match('/\d/', $password) || !preg_match('/[^A-Za-z0-9]/', $password)) {
    json_response(['ok' => false, 'error' => 'weak_password'], 400);
}

try {
    $pdo = db();
    $hash = password_hash($password, PASSWORD_DEFAULT);
    $pdo->beginTransaction();
    $stmt = $pdo->prepare('UPDATE users SET password_hash = ? WHERE id = ?');
    $stmt->execute([$hash, $userId]);
    if ($stmt->rowCount() !== 1) {
        $pdo->rollBack();
        json_response(['ok' => false, 'error' => 'account_not_found'], 404);
    }
    $pdo->prepare('DELETE FROM password_reset_codes WHERE user_id = ?')->execute([$userId]);
    $pdo->commit();

    $_SESSION = [];
    if (ini_get('session.use_cookies')) {
        $params = session_get_cookie_params();
        setcookie(session_name(), '', time() - 42000, $params['path'], $params['domain'] ?? '', $params['secure'], $params['httponly']);
    }
    session_destroy();
    json_response(['ok' => true]);
} catch (Throwable $error) {
    if (isset($pdo) && $pdo->inTransaction()) $pdo->rollBack();
    error_log('Password reset completion failed: ' . $error->getMessage());
    json_response(['ok' => false, 'error' => 'server_error'], 500);
}
