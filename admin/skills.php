<?php
require_once __DIR__ . '/../config/database.php';
requireRole(['admin', 'interviewer']);

$pdo = getDB();
$pageTitle = 'Master Data Keahlian (Skills) - SIREKA Admin';
$activeSidebar = 'skills';

// Handle Create / Update Skill
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['action_save_skill'])) {
    $idSkill = (int)($_POST['id_skill'] ?? 0);
    $namaSkill = trim($_POST['nama_skill'] ?? '');
    $category = trim($_POST['category'] ?? 'General');

    if (!empty($namaSkill)) {
        if ($idSkill > 0) {
            // Check for duplicate name excluding current ID
            $stmtCheck = $pdo->prepare("SELECT COUNT(*) FROM skill WHERE LOWER(TRIM(nama_skill)) = LOWER(?) AND id_skill != ?");
            $stmtCheck->execute([$namaSkill, $idSkill]);
            if ($stmtCheck->fetchColumn() > 0) {
                setFlash('danger', "Keahlian dengan nama '{$namaSkill}' sudah ada.");
            } else {
                $stmt = $pdo->prepare("UPDATE skill SET nama_skill = ?, category = ? WHERE id_skill = ?");
                $stmt->execute([$namaSkill, $category, $idSkill]);
                setFlash('success', "Keahlian '{$namaSkill}' berhasil diperbarui.");
            }
        } else {
            // Check for duplicate name
            $stmtCheck = $pdo->prepare("SELECT COUNT(*) FROM skill WHERE LOWER(TRIM(nama_skill)) = LOWER(?)");
            $stmtCheck->execute([$namaSkill]);
            if ($stmtCheck->fetchColumn() > 0) {
                setFlash('warning', "Keahlian dengan nama '{$namaSkill}' sudah ada di katalog.");
            } else {
                $stmt = $pdo->prepare("INSERT INTO skill (nama_skill, category) VALUES (?, ?)");
                $stmt->execute([$namaSkill, $category]);
                setFlash('success', "Keahlian baru '{$namaSkill}' berhasil ditambahkan ke katalog!");
            }
        }
    } else {
        setFlash('danger', 'Nama keahlian tidak boleh kosong.');
    }
    header('Location: ' . BASE_URL . '/admin/skills.php');
    exit;
}

// Handle Delete Skill
if (isset($_GET['delete'])) {
    $delId = (int)$_GET['delete'];
    $stmtCheck = $pdo->prepare("SELECT nama_skill FROM skill WHERE id_skill = ?");
    $stmtCheck->execute([$delId]);
    $skillName = $stmtCheck->fetchColumn();

    if ($skillName) {
        $stmtDel = $pdo->prepare("DELETE FROM skill WHERE id_skill = ?");
        $stmtDel->execute([$delId]);
        setFlash('info', "Keahlian '{$skillName}' berhasil dihapus.");
    }
    header('Location: ' . BASE_URL . '/admin/skills.php');
    exit;
}

// Search & Filter
$search = trim($_GET['q'] ?? '');
$catFilter = trim($_GET['category'] ?? '');

$sql = "
    SELECT s.*, 
           COUNT(DISTINCT js.id_job) as total_jobs,
           COUNT(DISTINCT us.nik) as total_users
    FROM skill s
    LEFT JOIN job_skill js ON s.id_skill = js.id_skill
    LEFT JOIN user_skill us ON s.id_skill = us.id_skill
    WHERE 1=1
";
$params = [];

if (!empty($search)) {
    $sql .= " AND (s.nama_skill LIKE ? OR s.category LIKE ?)";
    $params[] = "%{$search}%";
    $params[] = "%{$search}%";
}

if (!empty($catFilter)) {
    $sql .= " AND s.category = ?";
    $params[] = $catFilter;
}

$sql .= " GROUP BY s.id_skill ORDER BY s.category ASC, s.nama_skill ASC";
$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$skillsList = $stmt->fetchAll();

// Get unique categories for filter
$allCategories = $pdo->query("SELECT DISTINCT category FROM skill ORDER BY category ASC")->fetchAll(PDO::FETCH_COLUMN);

require_once __DIR__ . '/../includes/header.php';
?>

<div class="dashboard-layout">
    <?php require_once __DIR__ . '/../includes/sidebar_admin.php'; ?>

    <main class="main-content">
        <header class="top-navbar d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center gap-3">
                <button class="btn btn-outline-secondary d-md-none" id="sidebarToggle">
                    <i class="bi bi-list"></i>
                </button>
                <div>
                    <h4 class="mb-0 fw-bold text-dark">Master Data Keahlian (Skills)</h4>
                    <small class="text-muted">Katalog referensi keahlian untuk kalkulasi Smart Match Score</small>
                </div>
            </div>
            <div>
                <button type="button" class="btn btn-primary btn-sm fw-bold px-3 shadow-sm" data-bs-toggle="modal" data-bs-target="#addSkillModal">
                    <i class="bi bi-plus-circle me-1"></i> Tambah Keahlian Baru
                </button>
            </div>
        </header>

        <div class="dashboard-body">
            <?php renderFlash(); ?>

            <!-- Metrics Cards -->
            <div class="row g-3 mb-4">
                <div class="col-md-4">
                    <div class="card-custom p-3 border-0 shadow-sm d-flex align-items-center gap-3">
                        <div class="rounded-3 bg-primary-subtle text-primary p-3">
                            <i class="bi bi-stars fs-3"></i>
                        </div>
                        <div>
                            <div class="text-muted small fw-semibold">Total Keahlian Terdaftar</div>
                            <h3 class="fw-bold mb-0 text-dark"><?= count($skillsList) ?> <small class="fs-6 text-muted fw-normal">Skill</small></h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card-custom p-3 border-0 shadow-sm d-flex align-items-center gap-3">
                        <div class="rounded-3 bg-success-subtle text-success p-3">
                            <i class="bi bi-tags fs-3"></i>
                        </div>
                        <div>
                            <div class="text-muted small fw-semibold">Kategori Keahlian</div>
                            <h3 class="fw-bold mb-0 text-dark"><?= count($allCategories) ?> <small class="fs-6 text-muted fw-normal">Kategori</small></h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card-custom p-3 border-0 shadow-sm d-flex align-items-center gap-3">
                        <div class="rounded-3 bg-warning-subtle text-warning p-3">
                            <i class="bi bi-lightning-charge fs-3"></i>
                        </div>
                        <div>
                            <div class="text-muted small fw-semibold">Fungsi Relasional</div>
                            <div class="fw-bold text-dark small">Matching Junction: <code>JOB_SKILL</code> & <code>USER_SKILL</code></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Filter & Search Bar -->
            <div class="card-custom p-3 border-0 shadow-sm mb-4">
                <form method="GET" action="<?= BASE_URL ?>/admin/skills.php" class="row g-2 align-items-center">
                    <div class="col-md-6">
                        <div class="input-group input-group-sm">
                            <span class="input-group-text bg-white"><i class="bi bi-search"></i></span>
                            <input type="text" name="q" class="form-control" placeholder="Cari nama keahlian atau kategori..." value="<?= htmlspecialchars($search) ?>">
                        </div>
                    </div>
                    <div class="col-md-4">
                        <select name="category" class="form-select form-select-sm">
                            <option value="">Semua Kategori</option>
                            <?php foreach ($allCategories as $cat): ?>
                                <option value="<?= htmlspecialchars($cat) ?>" <?= $catFilter === $cat ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($cat) ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="col-md-2 d-flex gap-1">
                        <button type="submit" class="btn btn-sm btn-primary w-100 fw-bold">Filter</button>
                        <?php if (!empty($search) || !empty($catFilter)): ?>
                            <a href="<?= BASE_URL ?>/admin/skills.php" class="btn btn-sm btn-outline-secondary" title="Reset"><i class="bi bi-x"></i></a>
                        <?php endif; ?>
                    </div>
                </form>
            </div>

            <!-- Skills Table -->
            <div class="card-custom p-4 border-0 shadow-sm">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th style="width: 60px;">ID</th>
                                <th>Nama Keahlian</th>
                                <th>Kategori</th>
                                <th class="text-center">Dibutuhkan di Lowongan</th>
                                <th class="text-center">Dimiliki Kandidat</th>
                                <th class="text-end">Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if (empty($skillsList)): ?>
                                <tr>
                                    <td colspan="6" class="text-center py-4 text-muted">
                                        <i class="bi bi-inbox fs-3 d-block mb-1"></i>
                                        Tidak ada keahlian yang cocok dengan pencarian.
                                    </td>
                                </tr>
                            <?php else: ?>
                                <?php foreach ($skillsList as $sk): ?>
                                    <tr>
                                        <td class="text-muted small">#<?= $sk['id_skill'] ?></td>
                                        <td>
                                            <div class="fw-bold text-dark"><?= htmlspecialchars($sk['nama_skill']) ?></div>
                                        </td>
                                        <td>
                                            <span class="badge bg-light text-primary border">
                                                <?= htmlspecialchars($sk['category']) ?>
                                            </span>
                                        </td>
                                        <td class="text-center">
                                            <span class="badge <?= $sk['total_jobs'] > 0 ? 'bg-primary-subtle text-primary' : 'bg-light text-muted' ?>">
                                                <?= $sk['total_jobs'] ?> Lowongan
                                            </span>
                                        </td>
                                        <td class="text-center">
                                            <span class="badge <?= $sk['total_users'] > 0 ? 'bg-success-subtle text-success' : 'bg-light text-muted' ?>">
                                                <?= $sk['total_users'] ?> Pelamar
                                            </span>
                                        </td>
                                        <td class="text-end">
                                            <button type="button" 
                                                    class="btn btn-sm btn-outline-primary me-1" 
                                                    title="Edit Keahlian"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#editSkillModal"
                                                    data-id="<?= $sk['id_skill'] ?>"
                                                    data-name="<?= htmlspecialchars($sk['nama_skill']) ?>"
                                                    data-cat="<?= htmlspecialchars($sk['category']) ?>">
                                                <i class="bi bi-pencil"></i>
                                            </button>
                                            <a href="<?= BASE_URL ?>/admin/skills.php?delete=<?= $sk['id_skill'] ?>" 
                                               class="btn btn-sm btn-outline-danger" 
                                               onclick="return confirm('Hapus keahlian \'<?= htmlspecialchars(addslashes($sk['nama_skill'])) ?>\'? Seluruh relasi di user_skill & job_skill akan ikut terhapus.')" 
                                               title="Hapus Keahlian">
                                                <i class="bi bi-trash"></i>
                                            </a>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>
</div>

<!-- Modal Add Skill -->
<div class="modal fade" id="addSkillModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="POST" action="<?= BASE_URL ?>/admin/skills.php">
                <input type="hidden" name="action_save_skill" value="1">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="bi bi-plus-circle text-primary me-2"></i> Tambah Keahlian Baru</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Nama Keahlian <span class="text-danger">*</span></label>
                        <input type="text" name="nama_skill" required class="form-control" placeholder="Contoh: Flutter, Next.js, Kubernetes...">
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Kategori Keahlian <span class="text-danger">*</span></label>
                        <select name="category" required class="form-select">
                            <option value="Backend Web">Backend Web</option>
                            <option value="Frontend">Frontend</option>
                            <option value="Mobile Development">Mobile Development</option>
                            <option value="DevOps & Cloud">DevOps & Cloud</option>
                            <option value="Data & AI">Data & AI</option>
                            <option value="Database">Database</option>
                            <option value="Security">Security</option>
                            <option value="Quality Assurance">Quality Assurance</option>
                            <option value="Design & Product">Design & Product</option>
                            <option value="Management">Management</option>
                            <option value="Soft Skills">Soft Skills</option>
                            <option value="General" selected>General</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-primary btn-sm fw-bold">Simpan Keahlian</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal Edit Skill -->
<div class="modal fade" id="editSkillModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="POST" action="<?= BASE_URL ?>/admin/skills.php">
                <input type="hidden" name="action_save_skill" value="1">
                <input type="hidden" name="id_skill" id="edit_id_skill" value="0">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="bi bi-pencil-square text-primary me-2"></i> Edit Keahlian</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Nama Keahlian <span class="text-danger">*</span></label>
                        <input type="text" name="nama_skill" id="edit_nama_skill" required class="form-control">
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Kategori Keahlian <span class="text-danger">*</span></label>
                        <select name="category" id="edit_category" required class="form-select">
                            <option value="Backend Web">Backend Web</option>
                            <option value="Frontend">Frontend</option>
                            <option value="Mobile Development">Mobile Development</option>
                            <option value="DevOps & Cloud">DevOps & Cloud</option>
                            <option value="Data & AI">Data & AI</option>
                            <option value="Database">Database</option>
                            <option value="Security">Security</option>
                            <option value="Quality Assurance">Quality Assurance</option>
                            <option value="Design & Product">Design & Product</option>
                            <option value="Management">Management</option>
                            <option value="Soft Skills">Soft Skills</option>
                            <option value="General">General</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-primary btn-sm fw-bold">Update Keahlian</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const editModal = document.getElementById('editSkillModal');
    if (editModal) {
        editModal.addEventListener('show.bs.modal', function(event) {
            const button = event.relatedTarget;
            const id = button.getAttribute('data-id');
            const name = button.getAttribute('data-name');
            const cat = button.getAttribute('data-cat');

            document.getElementById('edit_id_skill').value = id;
            document.getElementById('edit_nama_skill').value = name;
            document.getElementById('edit_category').value = cat;
        });
    }
});
</script>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
