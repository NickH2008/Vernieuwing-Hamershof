# Account Aanmaken (Create Accounts) - Implementation Guide

## Overview
A complete user account creation system for the Vernieuwing-Hamershof admin panel, allowing administrators to create new user accounts with roles (user/admin).

## Features Implemented

### 1. **Account Creation Form** (`admin/create_accounts.php`)
- Responsive HTML form with validation
- Form fields:
  - Gebruikersnaam (Username) - required, 3-100 characters
  - E-mail (Email) - required, valid email format
  - Wachtwoord (Password) - required, minimum 6 characters
  - Wachtwoord Bevestigen (Confirm Password) - must match password
  - Rol (Role) - select between "Gebruiker" (User) or "Admin"

- Form features:
  - Displays success/error messages
  - Persists form values on validation errors (except passwords for security)
  - Back link to admin dashboard
  - Responsive design

### 2. **Styling** (`public/css/create-accounts.css`)
- Professional, modern design
- Mobile-responsive layout
- Alert messages with color-coded feedback
  - Success (green): `alert-success`
  - Error (red): `alert-error`
  - Info (blue): `alert-info`
- Form styling with focus states and hover effects
- Consistent with Hamershof's design system (blue #185fa5 accent color)

### 3. **Controller** (`controllers/create_accountsController.php`)
- Routes:
  - `GET /create-accounts` - Display form
  - `POST /create-accounts` - Process form submission
- Features:
  - Validates password match before processing
  - Calls UserService for database operations
  - Displays appropriate success/error messages
  - Clears form after successful submission

### 4. **UserService** (`services/userService.php`)
Comprehensive user management service with the following methods:

#### `createUser($username, $email, $password, $role)`
- Validates all inputs
- Checks for duplicate username and email
- Hashes password using PASSWORD_BCRYPT
- Inserts new user into database
- Returns: `['success' => bool, 'message' => string]`

#### Validation Logic:
- Username: 3-100 characters
- Email: Valid email format
- Password: Minimum 6 characters
- Role: Must be "user" or "admin"
- Duplicate check: Username and email uniqueness

#### Additional Methods:
- `getAllUsers()` - Retrieve all users ordered by creation date
- `getUserById($user_id)` - Get specific user by ID
- `deleteUser($user_id)` - Delete user account
- `updateUser($user_id, $username, $email, $role)` - Update user information

## Database Schema

### Users Table
```sql
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(45) DEFAULT NULL,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

## Security Features

1. **Password Hashing**: Uses PHP's `password_hash()` with BCRYPT algorithm
2. **Input Validation**: Comprehensive validation on all form inputs
3. **SQL Injection Prevention**: Uses prepared statements with PDO
4. **XSS Protection**: Outputs escaped with `htmlspecialchars()`
5. **Duplicate Prevention**: Checks for existing username and email before creation

## Usage

### Accessing the Form
Navigate to: `/create-accounts` (accessible from admin panel)

### Creating an Account
1. Fill in all required fields
2. Ensure passwords match
3. Select user role
4. Click "Account Aanmaken" button
5. See success message if account created
6. Form clears on success for next account creation

### Error Handling
- Shows specific error messages for:
  - Password mismatch
  - Duplicate username/email
  - Invalid input format
  - Database errors

## Project Structure

```
├── admin/
│   └── create_accounts.php          # Account creation form
├── controllers/
│   ├── create_accountsController.php # Route handler
│   └── databaseController.php        # Database connection
├── services/
│   └── userService.php              # User business logic
├── public/css/
│   └── create-accounts.css          # Form styling
├── config/
│   └── db_config.php                # Database configuration
└── database/
    └── hamershof.sql                # Database schema
```

## Integration with Existing System

The implementation integrates seamlessly with:
- **Router**: Uses existing route dispatcher (`/create-accounts`)
- **DatabaseController**: Leverages existing PDO database abstraction
- **Config**: Uses `config/db_config.php` for database connection
- **Autoloader**: Automatically loaded via controller glob pattern in `index.php`

## Testing Checklist

- [ ] Navigate to `/create-accounts`
- [ ] Verify form displays correctly
- [ ] Test with valid data - should create account and show success
- [ ] Test password mismatch - should show error
- [ ] Test duplicate username - should show error
- [ ] Test duplicate email - should show error
- [ ] Test invalid email - should show error
- [ ] Test short password - should show error
- [ ] Test short username - should show error
- [ ] Verify form persists values on error (except passwords)
- [ ] Verify created accounts appear in database

## Future Enhancements

1. Add user management page to list, edit, and delete users
2. Add user search and filtering
3. Add email verification on account creation
4. Add password reset functionality
5. Add user profile editing
6. Add audit logging for account changes
7. Add bulk user import from CSV
8. Add two-factor authentication options

## Notes

- Passwords are never displayed or logged
- Email field is optional in database but required in form
- Created accounts are immediately active
- All dates stored in UTC timezone
- Messages displayed to users are in Dutch (Nederlands)

