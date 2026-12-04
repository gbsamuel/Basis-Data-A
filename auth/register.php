<?php
require_once __DIR__ . '/../config/database.php';
$pdo = getDB();

if (isLoggedIn()) {
    header('Location: ' . BASE_URL . '/user/dashboard.php');
    exit;
}

$errors = [];
$formData = [
    'nik' => '',
    'nama' => '',
    'email' => '',
    'no_telepon' => '',
    'tanggal_lahir' => '',
    'pendidikan_terakhir' => '',
    'tahun_lulus' => date('Y'),
    'alamat' => ''
];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $formData['nik'] = trim($_POST['nik'] ?? '');
    $formData['nama'] = trim($_POST['nama'] ?? '');
    $formData['email'] = trim($_POST['email'] ?? '');
    $formData['no_telepon'] = trim($_POST['no_telepon'] ?? '');
    $formData['tanggal_lahir'] = trim($_POST['tanggal_lahir'] ?? '');
    $formData['pendidikan_terakhir'] = trim($_POST['pendidikan_terakhir'] ?? '');
    $formData['tahun_lulus'] = (int)($_POST['tahun_lulus'] ?? 0);
    $formData['alamat'] = trim($_POST['alamat'] ?? '');
    $password = $_POST['password'] ?? '';
    $confirmPassword = $_POST['confirm_password'] ?? '';

    // Validation
    if (empty($formData['nik']) || strlen($formData['nik']) !== 16 || !ctype_digit($formData['nik'])) {
        $errors[] = 'NIK harus berupa 16 digit angka sesuai KTP.';
    }

    if (empty($formData['nama'])) {
        $errors[] = 'Nama lengkap wajib diisi.';
    }

    if (empty($formData['email']) || !filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Format alamat email tidak valid.';
    }

    if (empty($formData['no_telepon'])) {
        $errors[] = 'Nomor telepon/WhatsApp wajib diisi.';
    }

    if (empty($formData['tanggal_lahir'])) {
        $errors[] = 'Tanggal lahir wajib diisi.';
    }

    if (empty($formData['pendidikan_terakhir'])) {
        $errors[] = 'Pendidikan terakhir wajib dipilih.';
    }

    if (empty($formData['alamat'])) {
        $errors[] = 'Alamat domisili wajib diisi.';
    }

    if (strlen($password) < 6) {
        $errors[] = 'Kata sandi minimal 6 karakter.';
    }

    if ($password !== $confirmPassword) {
        $errors[] = 'Konfirmasi kata sandi tidak cocok.';
    }

    // Check unique NIK & Email
    if (empty($errors)) {
        $stmtCheck = $pdo->prepare("SELECT nik FROM user_all WHERE nik = ?");
        $stmtCheck->execute([$formData['nik']]);
        if ($stmtCheck->fetch()) {
            $errors[] = 'NIK tersebut sudah terdaftar di sistem SIREKA.';
        }

        $stmtCheckEmail = $pdo->prepare("SELECT email FROM user_all WHERE email = ?");
        $stmtCheckEmail->execute([$formData['email']]);
        if ($stmtCheckEmail->fetch()) {
            $errors[] = 'Alamat email tersebut sudah terdaftar di sistem SIREKA.';
        }
    }

    // Insert user
    if (empty($errors)) {
        $hashedPassword = password_hash($password, PASSWORD_DEFAULT);
        $stmtInsert = $pdo->prepare("
            INSERT INTO user_all (nik, nama, email, no_telepon, tanggal_lahir, pendidikan_terakhir, tahun_lulus, alamat, password, role)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'user')
        ");
        $success = $stmtInsert->execute([
            $formData['nik'],
            $formData['nama'],
            $formData['email'],
            $formData['no_telepon'],
            $formData['tanggal_lahir'],
            $formData['pendidikan_terakhir'],
            $formData['tahun_lulus'],
            $formData['alamat'],
            $hashedPassword
        ]);

        if ($success) {
            setFlash('success', 'Pendaftaran akun berhasil! Silakan login dan lengkapi keahlian Anda.');
            header('Location: ' . BASE_URL . '/auth/login.php');
            exit;
        } else {
            $errors[] = 'Gagal menyimpan data akun. Silakan coba lagi.';
        }
    }
}

$pageTitle = 'Daftar Akun Pelamar - SIREKA';
$hideFooter = true;
require_once __DIR__ . '/../includes/header.php';
?>

<div class="auth-ebolt-screen">
    <!-- Semi-transparent dark blue overlay with soft blur -->
    <div class="auth-ebolt-overlay" aria-hidden="true"></div>

    <!-- Arc decorative line matching reference design -->
    <div class="auth-ebolt-arc" aria-hidden="true"></div>

    <!-- Top Left Brand Badge -->
    <a href="<?= BASE_URL ?>/" class="auth-ebolt-brand" title="Kembali ke Beranda">
        <i class="bi bi-briefcase-fill text-primary fs-5"></i>
        <span>SIREKA</span>
    </a>

    <!-- Top Right Quick Links -->
    <div class="auth-ebolt-nav">
        <a href="<?= BASE_URL ?>/jobs.php" class="btn btn-sm btn-light rounded-pill border shadow-sm px-3 fw-medium">
            <i class="bi bi-search me-1"></i> Lowongan
        </a>
        <a href="<?= BASE_URL ?>/auth/login.php" class="btn btn-sm btn-dark rounded-pill shadow-sm px-3 fw-medium">
            Masuk ke Akun
        </a>
    </div>

    <!-- Wide Floating Glassmorphic Register Card -->
    <div class="auth-ebolt-card auth-ebolt-card-wide my-4">
        <!-- Floating square icon box -->
        <div class="auth-ebolt-icon-box">
            <i class="bi bi-person-plus-fill fs-4 text-dark"></i>
        </div>

        <h3 class="fw-bolder mb-1 text-center text-dark" style="letter-spacing: -0.02em;">Daftar Akun Pelamar</h3>
        <p class="text-muted small text-center mb-4 px-1" style="line-height: 1.45;">
            Bergabunglah dengan SIREKA untuk memulai perjalanan karier teknologi Anda
        </p>

        <?php if (!empty($errors)): ?>
            <div class="alert alert-danger alert-dismissible fade show border-0 shadow-sm rounded-3 py-2.5 px-3 mb-4" role="alert">
                <div class="fw-bold small mb-1"><i class="bi bi-exclamation-triangle-fill me-1"></i> Mohon perbaiki kesalahan berikut:</div>
                <ul class="mb-0 small ps-3">
                    <?php foreach ($errors as $err): ?>
                        <li><?= htmlspecialchars($err) ?></li>
                    <?php endforeach; ?>
                </ul>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <?php endif; ?>

        <form method="POST" action="<?= BASE_URL ?>/auth/register.php" class="row g-3">
            <div class="col-md-6">
                <label class="form-label">NIK KTP (16 Digit) <span class="text-danger">*</span></label>
                <input type="text" name="nik" maxlength="16" required class="form-control auth-ebolt-control" placeholder="3201xxxxxxxxxxxx" value="<?= htmlspecialchars($formData['nik']) ?>">
            </div>

            <div class="col-md-6">
                <label class="form-label">Nama Lengkap <span class="text-danger">*</span></label>
                <input type="text" name="nama" required class="form-control auth-ebolt-control" placeholder="Nama sesuai KTP" value="<?= htmlspecialchars($formData['nama']) ?>">
            </div>

            <div class="col-md-6">
                <label class="form-label">Alamat Email <span class="text-danger">*</span></label>
                <input type="email" name="email" required class="form-control auth-ebolt-control" placeholder="nama@email.com" value="<?= htmlspecialchars($formData['email']) ?>">
            </div>

            <div class="col-md-6">
                <label class="form-label">Nomor WhatsApp / Telepon <span class="text-danger">*</span></label>
                <input type="tel" name="no_telepon" required class="form-control auth-ebolt-control" placeholder="0812xxxxxxxx" value="<?= htmlspecialchars($formData['no_telepon']) ?>">
            </div>

            <div class="col-md-4">
                <label class="form-label">Tanggal Lahir <span class="text-danger">*</span></label>
                <input type="date" name="tanggal_lahir" required class="form-control auth-ebolt-control" value="<?= htmlspecialchars($formData['tanggal_lahir']) ?>">
            </div>

            <div class="col-md-4">
                <label class="form-label">Pendidikan Terakhir <span class="text-danger">*</span></label>
                <select name="pendidikan_terakhir" required class="form-select auth-ebolt-control">
                    <option value="">Pilih Jenjang</option>
                    <option value="SMA / SMK" <?= $formData['pendidikan_terakhir'] === 'SMA / SMK' ? 'selected' : '' ?>>SMA / SMK</option>
                    <option value="D3" <?= $formData['pendidikan_terakhir'] === 'D3' ? 'selected' : '' ?>>D3</option>
                    <option value="D4 / S1" <?= $formData['pendidikan_terakhir'] === 'D4 / S1' ? 'selected' : '' ?>>D4 / S1</option>
                    <option value="S2" <?= $formData['pendidikan_terakhir'] === 'S2' ? 'selected' : '' ?>>S2</option>
                    <option value="S3" <?= $formData['pendidikan_terakhir'] === 'S3' ? 'selected' : '' ?>>S3</option>
                </select>
            </div>

            <div class="col-md-4">
                <label class="form-label">Tahun Lulus <span class="text-danger">*</span></label>
                <input type="number" name="tahun_lulus" min="1970" max="<?= date('Y') + 1 ?>" required class="form-control auth-ebolt-control" value="<?= htmlspecialchars((string)$formData['tahun_lulus']) ?>">
            </div>

            <div class="col-12">
                <label class="form-label">Alamat Domisili <span class="text-danger">*</span></label>
                <textarea name="alamat" rows="2" required class="form-control auth-ebolt-control" placeholder="Alamat lengkap tempat tinggal saat ini"><?= htmlspecialchars($formData['alamat']) ?></textarea>
            </div>

            <div class="col-md-6">
                <label class="form-label">Kata Sandi <span class="text-danger">*</span></label>
                <div class="auth-ebolt-input-group">
                    <i class="bi bi-lock text-muted me-2 fs-6"></i>
                    <input type="password" id="reg_password" name="password" minlength="6" required class="auth-ebolt-input" placeholder="Minimal 6 karakter">
                    <button type="button" class="auth-ebolt-toggle toggle-password" data-target="#reg_password" title="Lihat/Sembunyikan kata sandi" aria-label="Lihat kata sandi">
                        <i class="bi bi-eye-slash text-muted fs-6"></i>
                    </button>
                </div>
            </div>

            <div class="col-md-6">
                <label class="form-label">Ulangi Kata Sandi <span class="text-danger">*</span></label>
                <div class="auth-ebolt-input-group">
                    <i class="bi bi-lock text-muted me-2 fs-6"></i>
                    <input type="password" id="reg_confirm_password" name="confirm_password" minlength="6" required class="auth-ebolt-input" placeholder="Ketik ulang kata sandi">
                    <button type="button" class="auth-ebolt-toggle toggle-password" data-target="#reg_confirm_password" title="Lihat/Sembunyikan kata sandi" aria-label="Lihat kata sandi">
                        <i class="bi bi-eye-slash text-muted fs-6"></i>
                    </button>
                </div>
            </div>

            <div class="col-12 pt-3">
                <button type="submit" class="auth-ebolt-btn w-100">
                    Selesaikan Pendaftaran
                </button>
            </div>

            <div class="col-12 text-center mt-3">
                <span class="small text-muted">Sudah memiliki akun SIREKA? </span>
                <a href="<?= BASE_URL ?>/auth/login.php" class="small fw-bold text-dark text-decoration-underline">Masuk ke Akun</a>
            </div>
        </form>
    </div>
</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>

