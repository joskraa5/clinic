<?php require_once __DIR__.'/init.php'; $u=user(); $r=$u['role'] ?? ''; ?>
<!doctype html><html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><?= e($title ?? 'Smart Clinic') ?> | Smart Clinic</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
<link href="assets/style.css" rel="stylesheet"></head><body>
<nav class="navbar navbar-expand-lg bg-white border-bottom sticky-top"><div class="container">
  <a class="navbar-brand fw-bold text-brand" href="index.php"><i class="bi bi-plus-square-fill"></i> SmartClinic</a>
  <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#nav"><span class="navbar-toggler-icon"></span></button>
  <div class="collapse navbar-collapse" id="nav">
    <ul class="navbar-nav me-auto">
      <li class="nav-item"><a class="nav-link" href="index.php">Home</a></li>
      <li class="nav-item"><a class="nav-link" href="doctors.php">Doctors</a></li>
      <?php if($u): ?><li class="nav-item"><a class="nav-link" href="dashboard.php">Dashboard</a></li>
      <li class="nav-item"><a class="nav-link" href="appointments.php">Appointments</a></li>
      <?php if(in_array($r,['patient','receptionist','admin'])): ?><li class="nav-item"><a class="nav-link" href="book.php">Book</a></li><?php endif; ?>
      <?php if($r!=='patient'): ?><li class="nav-item"><a class="nav-link" href="patients.php">Patients</a></li><?php endif; ?>
      <?php if($r==='admin'): ?><li class="nav-item"><a class="nav-link" href="admin.php">Manage doctors</a></li><?php endif; ?>
      <?php endif; ?>
    </ul>
    <?php if($u): ?><span class="me-3 small text-muted"><?= e($u['name']) ?> (<?= e($r) ?>)</span>
      <a class="btn btn-outline-primary btn-sm" href="logout.php">Log out</a>
    <?php else: ?><a class="btn btn-outline-primary btn-sm me-2" href="login.php">Log in</a>
      <a class="btn btn-primary btn-sm" href="register.php">Create account</a><?php endif; ?>
  </div></div></nav>
<main class="container py-4">
<?php if($f=flash()): ?><div class="alert alert-<?= $f[1] ?>"><?= e($f[0]) ?></div><?php endif; ?>
