<?php
return [
    'database' => [
        'host' => $_ENV['DB_HOST'] ?? 'db',
        'dbname' => $_ENV['DB_NAME'] ?? 'patient_management',
        'username' => $_ENV['DB_USER'] ?? 'root',
        'password' => $_ENV['DB_PASSWORD'] ?? 'rootpassword',
        'charset' => 'utf8mb4'
    ],
    'smarty' => [
        'template_dir' => __DIR__ . '/../templates/',
        'compile_dir' => __DIR__ . '/../templates_c/',
        'cache_dir' => __DIR__ . '/../cache/',
        'config_dir' => __DIR__ . '/../configs/'
    ],
    'app' => [
        'name' => 'Patient Management System',
        'version' => '1.0.0',
        'timezone' => 'UTC'
    ]
];