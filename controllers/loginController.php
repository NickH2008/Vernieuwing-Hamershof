<?php

class loginController
{
    public function __construct($router)
    {
        $router->get('/login', [$this, 'index']);
        $router->post('/login', [$this, 'authenticate']);
        $router->get('/logout', [$this, 'logout']);
    }

    public function index()
    {
        // Redirect if already logged in
        if ($this->isLoggedIn()) {
            header('Location: /');
            exit;
        }

        include __DIR__ . '/../public/login.php';
    }

    public function authenticate()
    {
        // Start session if not started
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        $email = $_POST['email'] ?? '';
        $password = $_POST['password'] ?? '';
        $remember = isset($_POST['remember']) ? true : false;

        // Validate inputs
        if (empty($email) || empty($password)) {
            $error = 'E-mailadres en wachtwoord zijn verplicht.';
            include __DIR__ . '/../public/login.php';
            return;
        }

        // Use UserService to authenticate
        require_once __DIR__ . '/../services/userService.php';
        $userService = new UserService();
        $user = $userService->getUserByEmail($email);

        // Verify user exists and password is correct
        if (!$user || !password_verify($password, $user['password'])) {
            $error = 'E-mailadres of wachtwoord is onjuist.';
            include __DIR__ . '/../public/login.php';
            return;
        }

        // Set session
        $_SESSION['user_id'] = $user['user_id'];
        $_SESSION['username'] = $user['username'];
        $_SESSION['email'] = $user['email'];
        $_SESSION['role'] = $user['role'];

        // Remember me for 30 days
        if ($remember) {
            setcookie('user_id', $user['user_id'], time() + (30 * 24 * 60 * 60), '/');
            setcookie('remember_token', password_hash($user['user_id'] . $user['email'], PASSWORD_BCRYPT), time() + (30 * 24 * 60 * 60), '/');
        }

        // Redirect to home
        header('Location: /');
        exit;
    }

    public function logout()
    {
        // Start session if not started
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        // Clear session
        session_destroy();

        // Clear cookies
        setcookie('user_id', '', time() - 3600, '/');
        setcookie('remember_token', '', time() - 3600, '/');

        // Redirect to login
        header('Location: /login');
        exit;
    }

    private function isLoggedIn()
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        return isset($_SESSION['user_id']);
    }
}

