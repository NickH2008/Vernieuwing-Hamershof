<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <link rel="stylesheet" href="/public/css/login.css">
    <link rel="stylesheet" href="/public/css/header.css">
    <link rel="stylesheet" href="/public/css/footer.css">
    <title>Login – de Hamershof</title>
</head>
<body>
<?php require_once __DIR__ . '/../component/header.php'; ?>
<main>
    <div class="card">
        <h1>Welkom terug</h1>
        <p>Log in om toegang te krijgen tot uw account</p>

        <?php if (isset($error)): ?>
            <div class="error-message">
                <?php echo htmlspecialchars($error); ?>
            </div>
        <?php endif; ?>

        <form method="POST">
            <div class="field">
                <label for="email">E-mailadres</label>
                <input type="email" id="email" name="email" placeholder="voorbeeld@email.nl" autocomplete="email" required value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>" />
            </div>

            <div class="field">
                <div class="field-row">
                    <label for="password">Wachtwoord</label>
                    <a href="#">Wachtwoord vergeten?</a>
                </div>
                <input type="password" id="password" name="password" placeholder="••••••••" autocomplete="current-password" required />
            </div>

            <div class="remember">
                <input type="checkbox" id="remember" name="remember" />
                <label for="remember">Onthoud mij</label>
            </div>

            <button type="submit">Inloggen</button>
        </form>
    </div>
</main>

</body>
</html>