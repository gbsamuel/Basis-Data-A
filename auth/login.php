<?php
require_once __DIR__ . '/../config/database.php';

if (isLoggedIn()) {
    if (hasRole(['admin', 'interviewer'])) {
        header('Location: ' . BASE_URL . '/admin/dashboard.php');
    } else {
        header('Location: ' . BASE_URL . '/user/dashboard.php');
    }
    exit;
}

$pageTitle = 'Sign in - SIREKA IT Recruitment';
$redirect = $_GET['redirect'] ?? '';
$hideFooter = true;

require_once __DIR__ . '/../includes/header.php';
?>

<div class="auth-ebolt-screen">
    <!-- Semi-transparent overlay with soft ambient blur over building image -->
    <div class="auth-ebolt-overlay" aria-hidden="true"></div>

    <!-- Arc decorative line matching reference design -->
    <div class="auth-ebolt-arc" aria-hidden="true"></div>

    <!-- Top Left Brand Badge (Like Ebolt in reference) -->
    <a href="<?= BASE_URL ?>/" class="auth-ebolt-brand" title="Kembali ke Beranda">
        <i class="bi bi-briefcase-fill text-primary fs-5"></i>
        <span>SIREKA</span>
    </a>

    <!-- Top Right Quick Links -->
    <div class="auth-ebolt-nav">
        <a href="<?= BASE_URL ?>/jobs.php" class="btn btn-sm btn-light rounded-pill border shadow-sm px-3 fw-medium">
            <i class="bi bi-search me-1"></i> Lowongan
        </a>
        <a href="<?= BASE_URL ?>/auth/register.php" class="btn btn-sm btn-dark rounded-pill shadow-sm px-3 fw-medium">
            Daftar Akun
        </a>
    </div>

    <!-- Center Floating Glassmorphism Card -->
    <div class="auth-ebolt-card">
        <!-- Floating square icon box (matching reference [->] icon) -->
        <div class="auth-ebolt-icon-box">
            <i class="bi bi-box-arrow-in-right fs-4 text-dark"></i>
        </div>

        <h3 class="fw-bolder mb-1 text-center text-dark" style="letter-spacing: -0.02em;">Sign in with email</h3>
        <p class="text-muted small text-center mb-4 px-1" style="line-height: 1.45;">
            Portal Rekrutmen Terpadu & Pengelolaan Kandidat IT Nusantara
        </p>

        <?php renderFlash(); ?>

        <form method="POST" action="<?= BASE_URL ?>/auth/process_login.php">
            <input type="hidden" name="redirect" value="<?= htmlspecialchars($redirect) ?>">

            <!-- Email Input -->
            <div class="mb-3">
                <div class="auth-ebolt-input-group">
                    <i class="bi bi-envelope text-muted me-2 fs-6"></i>
                    <input type="email" class="auth-ebolt-input" id="email" name="email" required placeholder="Email" autocomplete="email">
                </div>
            </div>

            <!-- Password Input with Toggle Eye Icon -->
            <div class="mb-2">
                <div class="auth-ebolt-input-group">
                    <i class="bi bi-lock text-muted me-2 fs-6"></i>
                    <input type="password" class="auth-ebolt-input" id="password" name="password" required placeholder="Password" autocomplete="current-password">
                    <button type="button" class="auth-ebolt-toggle toggle-password" data-target="#password" title="Lihat/Sembunyikan kata sandi" aria-label="Lihat kata sandi">
                        <i class="bi bi-eye-slash text-muted fs-6"></i>
                    </button>
                </div>
            </div>

            <!-- Forgot Password Link -->
            <div class="d-flex justify-content-between align-items-center mb-4 mt-2">
                <div class="form-check mb-0">
                    <input class="form-check-input" type="checkbox" id="remember" name="remember">
                    <label class="form-check-label text-muted" for="remember" style="font-size: 0.8rem;">
                        Ingat saya
                    </label>
                </div>
                <a href="#" class="small text-muted text-decoration-none fw-medium" data-bs-toggle="modal" data-bs-target="#forgotModal">
                    Forgot password?
                </a>
            </div>

            <!-- Submit Button (Dark rounded button matching "Get Started") -->
            <button type="submit" class="auth-ebolt-btn mb-3">
                Get Started
            </button>

            <!-- Bottom Register Link -->
            <div class="text-center mt-3 pt-2">
                <span class="small text-muted">Belum memiliki akun pelamar? </span>
                <a href="<?= BASE_URL ?>/auth/register.php" class="small fw-bold text-dark text-decoration-underline">Daftar Akun Baru</a>
            </div>
        </form>
    </div>
</div>

<!-- Modal Forgot Password -->
<div class="modal fade" id="forgotModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg rounded-4">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-bold text-dark"><i class="bi bi-question-circle text-primary me-2"></i> Lupa Kata Sandi?</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body small text-muted py-3">
                <p>Untuk kebutuhan presentasi tugas Basis Data, seluruh akun pelamar demo menggunakan password <code>user123</code> dan akun admin menggunakan <code>admin123</code>.</p>
                <p class="mb-0">Jika Anda baru mendaftar, silakan gunakan kata sandi yang Anda tentukan pada formulir pendaftaran.</p>
            </div>
            <div class="modal-footer border-0 pt-0">
                <button type="button" class="btn btn-secondary btn-sm rounded-pill px-3" data-bs-dismiss="modal">Tutup</button>
            </div>
        </div>
    </div>
</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
