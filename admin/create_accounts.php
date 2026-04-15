<!doctype html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Account Aanmaken</title>
    <link rel="stylesheet" href="../public/css/create-accounts.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <h1>Account Aanmaken</h1>
            
            <?php if (isset($message)): ?>
                <div class="alert alert-<?php echo $messageType ?? 'info'; ?>">
                    <?php echo htmlspecialchars($message); ?>
                </div>
            <?php endif; ?>

            <form method="POST" class="form">
                <div class="form-group">
                    <label for="username">Gebruikersnaam *</label>
                    <input type="text" id="username" name="username" required placeholder="Voer gebruikersnaam in" value="<?php echo isset($_POST['username']) ? htmlspecialchars($_POST['username']) : ''; ?>">
                </div>

                <div class="form-group">
                    <label for="email">E-mail *</label>
                    <input type="email" id="email" name="email" required placeholder="Voer e-mailadres in" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>">
                </div>

                <div class="form-group">
                    <label for="password">Wachtwoord *</label>
                    <input type="password" id="password" name="password" required placeholder="Voer wachtwoord in">
                </div>

                <div class="form-group">
                    <label for="confirm_password">Wachtwoord Bevestigen *</label>
                    <input type="password" id="confirm_password" name="confirm_password" required placeholder="Bevestig wachtwoord">
                </div>


                <button type="submit" class="btn btn-primary">Account Aanmaken</button>
            </form>

            <div class="form-footer">
                <a href="admin.php">Terug naar beheer</a>
            </div>
        </div>
    </div>
</body>
</html>