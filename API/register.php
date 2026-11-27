<?php
declare(strict_types=1);
$origin = $_SERVER['HTTP_ORIGIN'] ?? '';

if (preg_match('~^http://localhost:\d+$~', $origin)) {
    header('Access-Control-Allow-Origin: ' . $origin);
    header('Vary: Origin');
}header('Access-Control-Allow-Methods: POST, OPTIONS');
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
    respond(405, ['success' => false, 'message' => 'Method not allowed']);
}

try {   
require_once __DIR__ . '/bootstrap.php';
    $input = json_decode(file_get_contents('php://input'), true);

    if (!is_array($input)) {
        respond(400, ['success' => false, 'message' => 'Invalid JSON']);
    }

    $name = trim((string)($input['full_name'] ?? ''));
    $email = trim((string)($input['email'] ?? ''));
    $phone = trim((string)($input['phone'] ?? ''));
    $password = (string)($input['password'] ?? '');

if ($name === '' || $password === '' || ($email === '' && $phone === '')) {
        respond(422, ['success' => false, 'message' => 'Missing required fields']);
    }

    if ($email !== '' && !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        respond(422, ['success' => false, 'message' => 'Invalid email']);
    }

    if (strlen($password) < 8) {
        respond(422, ['success' => false, 'message' => 'Password must be at least 8 characters']);
    }

  $pdo = db();

    $stmt = $pdo->prepare(
        'INSERT INTO users (full_name, email, phone, password_hash)
         VALUES (:name, :email, :phone, :hash)'
    );

    $stmt->execute([
        ':name' => $name,
        ':email' => $email !== '' ? $email : null,
        ':phone' => $phone !== '' ? $phone : null,
        ':hash' => password_hash($password, PASSWORD_DEFAULT),
    ]);

    respond(201, ['success' => true, 'message' => 'Account created']);
} catch (PDOException $e) {
    if ($e->getCode() === '23000') {
        respond(409, ['success' => false, 'message' => 'Email or phone already registered']);
    }
    error_log($e->getMessage());
    respond(500, ['success' => false, 'message' => 'Server error']);
} catch (Throwable $e) {
    error_log($e->getMessage());
    respond(500, ['success' => false, 'message' => 'Server error']);
}