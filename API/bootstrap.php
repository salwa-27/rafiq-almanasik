<?php


$allowedOrigins = [
    'http://localhost:57738',
    'http://localhost:64854',
];

$origin = $_SERVER['HTTP_ORIGIN'] ?? '';

if (in_array($origin, $allowedOrigins, true)) {
    header('Access-Control-Allow-Origin: ' . $origin);
    header('Access-Control-Allow-Credentials: true');
    header('Vary: Origin');
}

header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}


use PHPMailer\PHPMailer\PHPMailer;

require_once __DIR__ . '/vendor/autoload.php';
$config = require __DIR__ . '/config.php';

function json_response(array $body, int $status = 200): never
{
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-store, max-age=0');
    echo json_encode($body, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
    header('Allow: POST');
    json_response(['ok' => false, 'error' => 'method_not_allowed'], 405);
}

function post_data(): array
{
    $raw = file_get_contents('php://input');
    $data = json_decode($raw ?: '', true);
    if (!is_array($data)) {
        json_response(['ok' => false, 'error' => 'invalid_request'], 400);
    }
    return $data;
}

function app_config(): array
{
    global $config;
    return $config;
}

function db(): PDO
{
    static $pdo = null;
    if ($pdo instanceof PDO) return $pdo;

    $settings = app_config()['db'];
    $dsn = sprintf(
        'mysql:host=%s;port=%d;dbname=%s;charset=%s',
        $settings['host'],
        (int)$settings['port'],
        $settings['name'],
        $settings['charset']
    );
    $pdo = new PDO($dsn, $settings['user'], $settings['password'], [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
    return $pdo;
}

function normalized_email(mixed $value): string
{
    return strtolower(trim(is_string($value) ? $value : ''));
}

function begin_session(): void
{
    if (session_status() === PHP_SESSION_ACTIVE) return;
  $isHttps = !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off';

session_set_cookie_params([
    'lifetime' => 0,
    'path' => '/',
    'secure' => $isHttps,
    'httponly' => true,
    'samesite' => 'None',
]);

session_start();
}

function send_reset_email(string $email, string $code): void
{
    $smtp = app_config()['smtp'];
    $mail = new PHPMailer(true);
    $mail->isSMTP();
    $mail->Host = $smtp['host'];
    $mail->SMTPAuth = true;
    $mail->Username = $smtp['username'];
    $mail->Password = $smtp['password'];
    $mail->Port = (int)$smtp['port'];
    $mail->SMTPSecure = $smtp['encryption'];
    $mail->CharSet = 'UTF-8';
    $mail->setFrom($smtp['from_email'], $smtp['from_name']);
    $mail->addAddress($email);
    $mail->isHTML(true);
    $mail->Subject = 'رمز إعادة تعيين كلمة المرور';
    $minutes = (int)app_config()['security']['code_minutes'];
    $safeCode = htmlspecialchars($code, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    $mail->Body = '<div dir="rtl" style="font-family:Arial,sans-serif;line-height:1.8">'
        . '<h2>إعادة تعيين كلمة المرور</h2>'
        . '<p>رمز التحقق الخاص بك هو:</p>'
        . '<p style="font-size:30px;font-weight:bold;letter-spacing:6px">' . $safeCode . '</p>'
        . '<p>ينتهي الرمز خلال ' . $minutes . ' دقائق. إذا لم تطلب إعادة التعيين فتجاهل هذه الرسالة.</p>'
        . '</div>';
    $mail->AltBody = "رمز إعادة تعيين كلمة المرور: {$code}. ينتهي خلال {$minutes} دقائق.";
    $mail->send();
}

function client_ip_hash(): string
{
    $secret = app_config()['security']['ip_hash_secret'];
    $ip = $_SERVER['REMOTE_ADDR'] ?? 'unknown';
    return hash_hmac('sha256', $ip, $secret);
}

