<?php

class UserService
{
    private $db;

    public function __construct()
    {
        require_once __DIR__ . '/../controllers/databaseController.php';
        $this->db = new databaseController();
    }

    /**
     * Create a new user account
     *
     * @param string $username
     * @param string $email
     * @param string $password
     * @return array ['success' => bool, 'message' => string]
     */
    public function createUser($username, $email, $password)
    {
        // Validate inputs
        $validation = $this->validateInput($username, $email, $password);
        if (!$validation['valid']) {
            return ['success' => false, 'message' => $validation['message']];
        }

        // Check if username already exists
        if ($this->usernameExists($username)) {
            return ['success' => false, 'message' => 'Deze gebruikersnaam bestaat al.'];
        }

        // Check if email already exists
        if ($this->emailExists($email)) {
            return ['success' => false, 'message' => 'Dit e-mailadres is al in gebruik.'];
        }

        // Hash password
        $hashedPassword = password_hash($password, PASSWORD_BCRYPT);

        // Insert user into database
        $query = "INSERT INTO users (username, email, password, role, created_at) VALUES (:username, :email, :password, 'user', NOW())";
        $params = [
            ':username' => $username,
            ':email' => $email,
            ':password' => $hashedPassword
        ];

        $result = $this->db->save($query, $params);

        if ($result) {
            return ['success' => true, 'message' => 'Account succesvol aangemaakt!'];
        } else {
            return ['success' => false, 'message' => 'Er is een fout opgetreden bij het aanmaken van het account.'];
        }
    }

    /**
     * Validate user input
     */
    private function validateInput($username, $email, $password)
    {
        $username = trim($username);
        $email = trim($email);

        // Check if fields are empty
        if (empty($username) || empty($email) || empty($password)) {
            return ['valid' => false, 'message' => 'Alle velden zijn verplicht.'];
        }

        // Check username length
        if (strlen($username) < 3 || strlen($username) > 100) {
            return ['valid' => false, 'message' => 'Gebruikersnaam moet tussen 3 en 100 karakters lang zijn.'];
        }

        // Check email format
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            return ['valid' => false, 'message' => 'Ongeldig e-mailadres.'];
        }

        // Check password length
        if (strlen($password) < 6) {
            return ['valid' => false, 'message' => 'Wachtwoord moet minimaal 6 karakters lang zijn.'];
        }


        return ['valid' => true];
    }

    /**
     * Check if username already exists
     */
    private function usernameExists($username)
    {
        $query = "SELECT user_id FROM users WHERE username = :username";
        $result = $this->db->read($query, [':username' => $username]);
        return $result !== false;
    }

    /**
     * Check if email already exists
     */
    private function emailExists($email)
    {
        $query = "SELECT user_id FROM users WHERE email = :email";
        $result = $this->db->read($query, [':email' => $email]);
        return $result !== false;
    }

    /**
     * Get all users
     */
    public function getAllUsers()
    {
        $query = "SELECT user_id, username, email, role, created_at FROM users ORDER BY created_at DESC";
        return $this->db->read($query);
    }

    /**
     * Get user by ID
     */
    public function getUserById($user_id)
    {
        $query = "SELECT user_id, username, email, role, created_at FROM users WHERE user_id = :user_id";
        $result = $this->db->read($query, [':user_id' => $user_id]);
        return $result ? $result[0] : null;
    }

    /**
     * Get user by email (for login)
     */
    public function getUserByEmail($email)
    {
        $query = "SELECT user_id, username, email, password, role, created_at FROM users WHERE email = :email";
        $result = $this->db->read($query, [':email' => $email]);
        return $result ? $result[0] : null;
    }

    /**
     * Delete user
     */
    public function deleteUser($user_id)
    {
        $query = "DELETE FROM users WHERE user_id = :user_id";
        return $this->db->save($query, [':user_id' => $user_id]);
    }

    /**
     * Update user
     */
    public function updateUser($user_id, $username, $email, $role)
    {
        $query = "UPDATE users SET username = :username, email = :email, role = :role WHERE user_id = :user_id";
        $params = [
            ':user_id' => $user_id,
            ':username' => $username,
            ':email' => $email,
            ':role' => $role
        ];

        return $this->db->save($query, $params);
    }
}

