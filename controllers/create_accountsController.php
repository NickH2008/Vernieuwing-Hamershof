<?php

class create_accountsController
{
    public function __construct($router)
    {
        $router->get('/create-accounts', [$this, 'index']);
        $router->post('/create-accounts', [$this, 'store']);
    }

    public function index(){
        include __DIR__ . '/../admin/create_accounts.php';
    }

    public function store()
    {
        // Check if form was submitted
        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            header('Location: /create-accounts');
            exit;
        }

        // Get form data
        $username = $_POST['username'] ?? '';
        $email = $_POST['email'] ?? '';
        $password = $_POST['password'] ?? '';
        $confirm_password = $_POST['confirm_password'] ?? '';

        // Validate that passwords match
        if ($password !== $confirm_password) {
            $message = 'De wachtwoorden komen niet overeen.';
            $messageType = 'error';
            include __DIR__ . '/../admin/create_accounts.php';
            return;
        }

        // Use UserService to create account
        require_once __DIR__ . '/../services/userService.php';
        $userService = new UserService();
        $result = $userService->createUser($username, $email, $password);

        $message = $result['message'];
        $messageType = $result['success'] ? 'success' : 'error';

        // If successful, show success message and reset form
        if ($result['success']) {
            $_POST = [];
        }

        include __DIR__ . '/../admin/create_accounts.php';
    }
}
