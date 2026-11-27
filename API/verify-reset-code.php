<?php
declare(strict_types=1);

// إعدادات CORS لتطبيق Flutter Web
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

// السماح بطلب التحقق التمهيدي
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

require_once __DIR__ . '/bootstrap.php';

$data = post_data();
$email = normalized_email($data['email'] ?? null);
$code = trim(is_string($data['code'] ?? null) ? $data['code'] : '');
if (!filter_var($email, FILTER_VALIDATE_EMAIL) || !preg_match('/^\d{6}$/', $code)) {
    json_response(['ok' => false, 'error' => 'invalid_or_expired_code'], 400);
}

try {
    $pdo = db();
    $pdo->beginTransaction();
    $stmt = $pdo->prepare(
        'SELECT u.id AS user_id, r.code_hash, r.expires_at, r.attempts '
        . 'FROM users u JOIN password_reset_codes r ON r.user_id = u.id '
        . 'WHERE u.email = ? FOR UPDATE'
    );
    $stmt->execute([$email]);
    $row = $stmt->fetch();
    $maxAttempts = (int)app_config()['security']['max_code_attempts'];

    if (!$row || (int)$row['attempts'] >= $maxAttempts || strtotime((string)$row['expires_at'] . ' UTC') < time()) {
        $pdo->commit();
        json_response(['ok' => false, 'error' => 'invalid_or_expired_code'], 400);
    }

    if (!password_verify($code, (string)$row['code_hash'])) {
        $pdo->prepare('UPDATE password_reset_codes SET attempts = attempts + 1 WHERE user_id = ?')->execute([(int)$row['user_id']]);
        $pdo->commit();
        json_response(['ok' => false, 'error' => 'invalid_or_expired_code'], 400);
    }

    $pdo->prepare('DELETE FROM password_reset_codes WHERE user_id = ?')->execute([(int)$row['user_id']]);
    $pdo->commit();

    begin_session();
    session_regenerate_id(true);
    $_SESSION['password_reset_user_id'] = (int)$row['user_id'];
    $_SESSION['password_reset_expires_at'] = time() + 600;
    json_response(['ok' => true]);
} catch (Throwable $error) {
    if (isset($pdo) && $pdo->inTransaction()) $pdo->rollBack();
    error_log('Password reset code verification failed: ' . $error->getMessage());
    json_response(['ok' => false, 'error' => 'server_error'], 500);
}
