<?php

class Auth
{
    /**
     * Initialize session
     */
    public static function init()
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }
    }

    /**
     * Check if user is logged in
     */
    public static function isLoggedIn()
    {
        self::init();
        return isset($_SESSION['user_id']);
    }

    /**
     * Get current user ID
     */
    public static function getUserId()
    {
        self::init();
        return $_SESSION['user_id'] ?? null;
    }

    /**
     * Get current user data
     */
    public static function getUser()
    {
        self::init();
        return [
            'user_id' => $_SESSION['user_id'] ?? null,
            'username' => $_SESSION['username'] ?? null,
            'email' => $_SESSION['email'] ?? null,
            'role' => $_SESSION['role'] ?? null,
        ];
    }

    /**
     * Get current username
     */
    public static function getUsername()
    {
        self::init();
        return $_SESSION['username'] ?? null;
    }

    /**
     * Get current user role
     */
    public static function getRole()
    {
        self::init();
        return $_SESSION['role'] ?? null;
    }

    /**
     * Check if user is admin
     */
    public static function isAdmin()
    {
        self::init();
        return (isset($_SESSION['role']) && $_SESSION['role'] === 'admin');
    }

    /**
     * Require login (redirect if not logged in)
     */
    public static function requireLogin()
    {
        self::init();
        if (!self::isLoggedIn()) {
            header('Location: /login');
            exit;
        }
    }

    /**
     * Require admin (redirect if not admin)
     */
    public static function requireAdmin()
    {
        self::init();
        if (!self::isAdmin()) {
            header('Location: /');
            exit;
        }
    }

    /**
     * Logout user
     */
    public static function logout()
    {
        self::init();
        session_destroy();

        // Clear cookies
        setcookie('user_id', '', time() - 3600, '/');
        setcookie('remember_token', '', time() - 3600, '/');

        header('Location: /login');
        exit;
    }
}

