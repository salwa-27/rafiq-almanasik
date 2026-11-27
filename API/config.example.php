<?php
// Copy these example settings into config.php and fill them on the server.
// Never place real credentials in JavaScript or HTML.
return [
    'db' => [
        'host' => '127.0.0.1',
        'port' => 3306,
        'name' => 'rafiq_almanasik',
        'user' => 'YOUR_MYSQL_USERNAME',
        'password' => 'YOUR_MYSQL_PASSWORD',
        'charset' => 'utf8mb4',
    ],
    'smtp' => [
        'host' => 'smtp.gmail.com',
        'port' => 587,
        'username' => 'YOUR_GMAIL_ADDRESS',
        'password' => 'YOUR_GOOGLE_APP_PASSWORD',
        'from_email' => 'YOUR_GMAIL_ADDRESS',
        'from_name' => 'Rafiq Al-Manasik',
        'encryption' => 'tls',
    ],
    'security' => [
        'code_minutes' => 10,
        'resend_wait_seconds' => 60,
        'max_code_attempts' => 5,
        'max_requests_per_ip_hour' => 10,
        // Replace with a long random secret before deployment.
        'ip_hash_secret' => 'REPLACE_WITH_A_LONG_RANDOM_SECRET',
    ],
];
