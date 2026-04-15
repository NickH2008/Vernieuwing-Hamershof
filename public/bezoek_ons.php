<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <link rel="stylesheet" href="/public/css/header.css">
    <link rel="stylesheet" href="/public/css/footer.css">
    <link rel="stylesheet" href="/public/css/bezoek_ons.css">
    <title>Bezoek-ons</title>
</head>
<body>
<?php require_once __DIR__ . '/../component/header.php'; ?>
<main>

    <div class="page-header">
        <h1>Bezoek Ons</h1>
        <p>Kom langs en ontdek alles wat de Hamershof te bieden heeft</p>
    </div>

    <!-- GOOGLE MAPS EMBED -->
    <div class="google-maps-container">
        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2634.2705433920905!2d5.427467699999999!3d52.128908700000004!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x47c645b8b821cce9%3A0x4a39a271140d0e0b!2sShopping%20Centre%20The%20Hamershof!5e1!3m2!1sen!2snl!4v1776247940980!5m2!1sen!2snl" width="100%" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
    </div>

    <!-- INFO ROW -->
    <div class="info-row">
        <div class="info-block">
            <div class="icon">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7z"/>
                    <circle cx="12" cy="9" r="2.5"/>
                </svg>
            </div>
            <strong>Adres</strong>
            <span>Hamershof 1<br>3833 GK Leusden</span>
        </div>
        <div class="info-block">
            <div class="icon">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <path d="M22 16.92v3a2 2 0 01-2.18 2 19.79 19.79 0 01-8.63-3.07A19.5 19.5 0 013.95 12a19.79 19.79 0 01-3.07-8.67A2 2 0 012.88 1.18h3a2 2 0 012 1.72c.127.96.361 1.903.7 2.81a2 2 0 01-.45 2.11L7.09 8.91a16 16 0 006 6l1.06-1.06a2 2 0 012.11-.45c.907.339 1.85.573 2.81.7a2 2 0 011.72 2.03z"/>
                </svg>
            </div>
            <strong>Telefoon</strong>
            <a href="tel:+31334947700">033 494 77 00</a>
        </div>
        <div class="info-block">
            <div class="icon">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <rect x="3" y="4" width="18" height="18" rx="2"/>
                    <path d="M16 2v4M8 2v4M3 10h18"/>
                </svg>
            </div>
            <strong>Openingstijden</strong>
            <span>Ma – Za: 09:00 – 18:00<br>Zo: gesloten</span>
        </div>
    </div>

    <!-- OPENINGSTIJDEN TABLE -->
    <div class="section-box">
        <h2>Volledige Openingstijden</h2>
        <table class="hours-table">
            <tr>
                <td>Maandag</td>
                <td>09:00 – 18:00</td>
            </tr>
            <tr>
                <td>Dinsdag</td>
                <td>09:00 – 18:00</td>
            </tr>
            <tr>
                <td>Woensdag</td>
                <td>09:00 – 18:00</td>
            </tr>
            <tr>
                <td>Donderdag</td>
                <td>09:00 – 21:00</td>
            </tr>
            <tr>
                <td>Vrijdag</td>
                <td>09:00 – 18:00</td>
            </tr>
            <tr>
                <td>Zaterdag</td>
                <td>09:00 – 17:00</td>
            </tr>
            <tr>
                <td>Zondag</td>
                <td>Gesloten</td>
            </tr>
        </table>
        <p class="hours-note">Openingstijden kunnen afwijken tijdens feestdagen. Raadpleeg onze website of social media
            voor actuele informatie.</p>
    </div>

    <!-- BEREIKBAARHEID -->
    <h2 style="font-family:'Playfair Display',serif;font-size:18px;font-weight:400;text-align:center;margin-bottom:20px;">
        Bereikbaarheid</h2>
    <div class="bereik-grid">
        <div class="bereik-card">
            <div class="bereik-icon">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <rect x="1" y="3" width="15" height="13" rx="2"/>
                    <path d="M16 8h4l3 5v3h-7V8zM5.5 21a1.5 1.5 0 100-3 1.5 1.5 0 000 3zM18.5 21a1.5 1.5 0 100-3 1.5 1.5 0 000 3z"/>
                </svg>
            </div>
            <h3>Auto</h3>
            <p>Ruime gratis parkeergelegenheid direct bij het winkelcentrum</p>
            <a href="#" class="btn-small">Route plannen</a>
        </div>
        <div class="bereik-card">
            <div class="bereik-icon">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <path d="M3 12h18M3 6l3 6-3 6M21 6l-3 6 3 6"/>
                </svg>
            </div>
            <h3>Bus</h3>
            <p>Bushalte op loopafstand, diverse lijnen vanuit Amersfoort</p>
        </div>
        <div class="bereik-card">
            <div class="bereik-icon">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <circle cx="12" cy="12" r="10"/>
                    <polyline points="12 6 12 12 16 14"/>
                </svg>
            </div>
            <h3>Fiets</h3>
            <p>Gratis fietsstalling aanwezig bij de hoofdingang</p>
        </div>
    </div>

    <!-- CONTACT FORM -->
    <div class="contact-section section-box">
        <h2>Stel een Vraag</h2>
        <form>
            <div class="form-group">
                <label for="naam">Naam</label>
                <input type="text" id="naam" placeholder="Uw naam"/>
            </div>
            <div class="form-group">
                <label for="contact-email">E-mail</label>
                <input type="email" id="contact-email" placeholder="uw@email.nl"/>
            </div>
            <div class="form-group">
                <label for="bericht">Bericht</label>
                <textarea id="bericht" placeholder="Schrijf hier uw vraag of opmerking..."></textarea>
            </div>
            <button type="submit" class="btn-submit">Verstuur bericht</button>
        </form>
    </div>

</main>
<?php require_once __DIR__ . '/../component/footer.php'; ?>
</body>
</html>