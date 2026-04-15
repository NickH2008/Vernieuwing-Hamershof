<!doctype html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="/public/css/main.css">
    <link rel="stylesheet" href="/public/css/header.css">
    <link rel="stylesheet" href="/public/css/footer.css">
    <link rel="stylesheet" href="/public/css/winkels.css">
    <link rel="stylesheet" href="/public/css/winkel_detail.css">
</head>
<body>
<?php include_once __DIR__ . '/../component/header.php'; ?>

<div class="detail-cover-wrap">
    <?php if ($winkel['cover_image']): ?>
        <img src="/<?= htmlspecialchars($winkel['cover_image']) ?>" alt="<?= htmlspecialchars($winkel['winkel_name']) ?>" class="detail-cover">
    <?php endif; ?>
</div>

<div class="detail-container">

    <div class="detail-header">
        <?php if ($winkel['logo']): ?>
            <img src="/<?= htmlspecialchars($winkel['logo']) ?>" class="detail-logo" alt="logo">
        <?php endif; ?>
        <div>
            <h1 class="detail-name"><?= htmlspecialchars($winkel['winkel_name']) ?></h1>
            <span class="card-category"><?= htmlspecialchars($winkel['category_name']) ?></span>
        </div>
    </div>

    <?php if ($winkel['description']): ?>
        <p class="detail-desc"><?= htmlspecialchars($winkel['description']) ?></p>
    <?php endif; ?>

    <div class="detail-info">
        <?php if ($winkel['phone']): ?>
            <div class="detail-info-row">
                <span class="detail-info-label">Telefoon</span>
                <a href="tel:<?= htmlspecialchars($winkel['phone']) ?>"><?= htmlspecialchars($winkel['phone']) ?></a>
            </div>
        <?php endif; ?>
        <?php if ($winkel['email']): ?>
            <div class="detail-info-row">
                <span class="detail-info-label">E-mail</span>
                <a href="mailto:<?= htmlspecialchars($winkel['email']) ?>"><?= htmlspecialchars($winkel['email']) ?></a>
            </div>
        <?php endif; ?>
        <?php if ($winkel['website']): ?>
            <div class="detail-info-row">
                <span class="detail-info-label">Website</span>
                <a href="<?= htmlspecialchars($winkel['website']) ?>" target="_blank"><?= htmlspecialchars($winkel['website']) ?></a>
            </div>
        <?php endif; ?>
        <?php if ($winkel['location']): ?>
            <div class="detail-info-row">
                <span class="detail-info-label">Locatie</span>
                <span><?= htmlspecialchars($winkel['location']) ?></span>
            </div>
        <?php endif; ?>
    </div>

    <?php if (!empty($openingstijden)): ?>
        <div class="detail-tijden">
            <h2 class="detail-section-title">Openingstijden</h2>
            <?php
            $vandaag = strtolower((new DateTime())->format('l'));
            $dagNamen = ['monday'=>'Maandag','tuesday'=>'Dinsdag','wednesday'=>'Woensdag',
                    'thursday'=>'Donderdag','friday'=>'Vrijdag','saturday'=>'Zaterdag','sunday'=>'Zondag'];
            $vandaagNL = $dagNamen[$vandaag] ?? '';
            ?>
            <?php foreach ($openingstijden as $t): ?>
                <div class="tijden-row <?= $t['dag'] === $vandaagNL ? 'tijden-vandaag' : '' ?>">
                    <span class="tijden-dag"><?= htmlspecialchars($t['dag']) ?></span>
                    <span class="tijden-tijd">
                <?php if ($t['gesloten']): ?>
                    <span class="tijden-gesloten">Gesloten</span>
                <?php else: ?>
                    <?= substr($t['open_tijd'], 0, 5) ?> – <?= substr($t['sluit_tijd'], 0, 5) ?>
                <?php endif; ?>
            </span>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>

    <?php if ($winkel['fotos']): ?>
        <div class="detail-fotos">
            <?php foreach (explode(',', $winkel['fotos']) as $foto): ?>
                <img src="/<?= htmlspecialchars($foto) ?>" alt="foto" class="detail-foto">
            <?php endforeach; ?>
        </div>
    <?php endif; ?>

    <a href="/winkels" class="btn-bezoek">← Terug naar winkels</a>
</div>

<?php include_once __DIR__ . '/../component/footer.php'; ?>
</body>
</html>