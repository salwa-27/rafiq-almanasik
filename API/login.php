<?php
declare(strict_types=1);

header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

header('Content-Type: application/json; charset=utf-8');

function respond(int $status, array $data): void {
    http_response_code($status);
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Allow: POST');
    respond(405, [
        'success' => false,
        'message' => 'Method not allowed'
    ]);
}

try {
    require_once __DIR__ . '/bootstrap.php';

    $input = json_decode(file_get_contents('php://input'), true);

    if (!is_array($input)) {
        respond(400, [
            'success' => false,
            'message' => 'Invalid JSON'
        ]);
    }

    $identifier = trim((string) (
        $input['email'] ?? $input['identifier'] ?? ''
    ));
    $password = (string) ($input['password'] ?? '');

    if ($identifier === '' || $password === '') {
        respond(422, [
            'success' => false,
            'message' => 'Missing required fields'
        ]);
    }

   
$pdo = db();


    $stmt = $pdo->prepare(
        'SELECT id, full_name, email, password_hash
         FROM users
         WHERE email = :email OR phone = :phone
         LIMIT 1'
    );

    $stmt->execute([
        'email' => $identifier,
        'phone' => $identifier
    ]);

    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$user || !password_verify($password, $user['password_hash'])) {
        respond(401, [
            'success' => false,
            'message' => 'Invalid credentials'
        ]);
    }

    // إعداد جلسة تسجيل الدخول لمدة 30 يومًا

$sessionLifetime = 30 * 24 * 60 * 60;

ini_set('session.gc_maxlifetime', (string) $sessionLifetime);
ini_set('session.use_strict_mode', '1');

session_set_cookie_params([
    'lifetime' => $sessionLifetime,
    'path' => '/',
    'secure' => true,
    'httponly' => true,
    'samesite' => 'Lax',
]);

session_start();
session_regenerate_id(true);

$_SESSION['user_id'] = $user['id'];
    
    respond(200, [
        'success' => true,
        'message' => 'Login successful',
        'user' => [
            'id' => $user['id'],
            'full_name' => $user['full_name'],
            'email' => $user['email']
        ]
    ]);

} catch (Throwable $e) {
    error_log($e->getMessage());

    respond(500, [
        'success' => false,
        'message' => 'Server error'
    ]);
}
