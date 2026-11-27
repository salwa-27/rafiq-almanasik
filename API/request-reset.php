<?php
declare(strict_types=1);

// السماح لتطبيق Flutter Web بالاتصال بالاستضافة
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

// معالجة طلب المتصفح التمهيدي
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

require_once __DIR__ . '/bootstrap.php';

$data = post_data();
$email = normalized_email($data['email'] ?? null);
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    json_response(['ok' => false, 'error' => 'invalid_email'], 400);
}

try {
    $pdo = db();
    $security = app_config()['security'];
    $pdo->exec('DELETE FROM password_reset_requests WHERE created_at < (UTC_TIMESTAMP() - INTERVAL 1 DAY)');

    // Basic abuse limit: at most N requests per IP per rolling hour.
    $ipHash = client_ip_hash();
    $limit = (int)$security['max_requests_per_ip_hour'];
    $stmt = $pdo->prepare('SELECT COUNT(*) FROM password_reset_requests WHERE ip_hash = ? AND created_at >= (UTC_TIMESTAMP() - INTERVAL 1 HOUR)');
    $stmt->execute([$ipHash]);
    if ((int)$stmt->fetchColumn() >= $limit) {
        json_response(['ok' => false, 'error' => 'too_many_requests'], 429);
    }
    $stmt = $pdo->prepare('INSERT INTO password_reset_requests (ip_hash, created_at) VALUES (?, UTC_TIMESTAMP())');
    $stmt->execute([$ipHash]);

    $stmt = $pdo->prepare('SELECT id, email FROM users WHERE email = ? LIMIT 1');
    $stmt->execute([$email]);
    $user = $stmt->fetch();

    // Always return the same success message so the endpoint does not reveal
    // whether an email address belongs to an account.
    if (!$user) {
        json_response(['ok' => true]);
    }

    $stmt = $pdo->prepare('SELECT last_sent_at, TIMESTAMPDIFF(SECOND, last_sent_at, UTC_TIMESTAMP()) AS seconds_since_sent FROM password_reset_codes WHERE user_id = ? LIMIT 1');
    $stmt->execute([(int)$user['id']]);
    $lastSent = $stmt->fetch();
    if ($lastSent && (int)$lastSent['seconds_since_sent'] < (int)$security['resend_wait_seconds']) {
        json_response(['ok' => false, 'error' => 'please_wait'], 429);
    }

    $code = (string)random_int(100000, 999999);
    $hash = password_hash($code, PASSWORD_DEFAULT);
    $expiresAt = gmdate('Y-m-d H:i:s', time() + ((int)$security['code_minutes'] * 60));
    $stmt = $pdo->prepare(
        'INSERT INTO password_reset_codes (user_id, code_hash, expires_at, attempts, last_sent_at) '
        . 'VALUES (?, ?, ?, 0, UTC_TIMESTAMP()) ON DUPLICATE KEY UPDATE '
        . 'code_hash = VALUES(code_hash), expires_at = VALUES(expires_at), attempts = 0, last_sent_at = UTC_TIMESTAMP()'
    );
    $stmt->execute([(int)$user['id'], $hash, $expiresAt]);

    try {
        send_reset_email($email, $code);
    } catch (Throwable $mailError) {
        $pdo->prepare('DELETE FROM password_reset_codes WHERE user_id = ?')->execute([(int)$user['id']]);
        error_log('Password reset email delivery failed: ' . $mailError->getMessage());
        json_response(['ok' => false, 'error' => 'email_delivery_failed'], 500);
    }

    json_response(['ok' => true]);
} catch (Throwable $error) {
    error_log('Password reset request failed: ' . $error->getMessage());
    json_response(['ok' => false, 'error' => 'server_error'], 500);
}




