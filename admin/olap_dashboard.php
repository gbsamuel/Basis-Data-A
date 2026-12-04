<?php
require_once __DIR__ . '/../config/database.php';
requireRole(['admin', 'interviewer']);

$pageTitle = 'Analisis OLAP - SIREKA';
$activeSidebar = 'olap';

$dw = getDWDB();
$errorMsg = null;

$tab = $_GET['tab'] ?? 'lamaran';
if (!in_array($tab, ['lamaran', 'talent', 'keluhan'], true)) $tab = 'lamaran';

function dwQuery($dw, $sql, $params = []) {
    $stmt = $dw->prepare($sql);
    $stmt->execute($params);
    return $stmt->fetchAll();
}

function heatStyle($p) {
    if ($p >= 100) return 'background:#1e40af;color:#fff;';
    if ($p >= 50)  return 'background:#60a5fa;color:#fff;';
    if ($p > 0)    return 'background:#dbeafe;color:#1e3a8a;';
    return 'color:#94a3b8;';
}

function formatPersen($p) {
    return rtrim(rtrim(number_format((float)$p, 2, ',', '.'), '0'), ',') . '%';
}

function renderSumbu(array $items) {
    echo '<dl class="olap-axes">';
    foreach ($items as $label => $value) {
        echo '<div><dt>' . htmlspecialchars($label) . '</dt><dd>' . htmlspecialchars($value) . '</dd></div>';
    }
    echo '</dl>';
}

$e = fn($s) => htmlspecialchars((string)$s);
$js = fn($v) => json_encode($v, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE);

$periodeList = [];
$periode = '';

if ($dw) {
    try {
        foreach ($dw->query("SELECT DISTINCT tahun, kuartal FROM DIM_TIME ORDER BY tahun, kuartal") as $r) {
            $periodeList[$r['tahun'] . '-' . $r['kuartal']] = $r['kuartal'] . ' ' . $r['tahun'];
        }
        $periode = $_GET['periode'] ?? '';
        if (!isset($periodeList[$periode])) $periode = '';
        $tf = '';
        $tp = [];
        if ($periode !== '') {
            [$tahunSel, $kuartalSel] = explode('-', $periode);
            $tf = ' AND t.tahun = ? AND t.kuartal = ?';
            $tp = [(int)$tahunSel, $kuartalSel];
        }

        // ---------- Tren lamaran per divisi (FACT_LAMARAN) ----------
        $tipeList = $dw->query("SELECT DISTINCT tipe_program FROM DIM_JOB ORDER BY tipe_program")->fetchAll(PDO::FETCH_COLUMN);
        $divisiList = $dw->query("SELECT nama_divisi FROM DIM_DIVISI WHERE id_division IS NOT NULL ORDER BY nama_divisi")->fetchAll(PDO::FETCH_COLUMN);

        $dw1Rows = dwQuery($dw, "
            SELECT d.nama_divisi, j.tipe_program, SUM(f.jumlah_lamaran) AS jumlah
            FROM FACT_LAMARAN f
            JOIN DIM_TIME t   ON t.sk_time   = f.sk_time
            JOIN DIM_JOB j    ON j.sk_job    = f.sk_job
            JOIN DIM_DIVISI d ON d.sk_divisi = f.sk_divisi
            WHERE 1=1 $tf
            GROUP BY d.nama_divisi, j.tipe_program
        ", $tp);

        $pivot1 = array_fill_keys($divisiList, []);
        $divisiTotal = array_fill_keys($divisiList, 0);
        $tipeTotal = array_fill_keys($tipeList, 0);
        foreach ($dw1Rows as $r) {
            $pivot1[$r['nama_divisi']][$r['tipe_program']] = (int)$r['jumlah'];
            $divisiTotal[$r['nama_divisi']] = ($divisiTotal[$r['nama_divisi']] ?? 0) + (int)$r['jumlah'];
            $tipeTotal[$r['tipe_program']] += (int)$r['jumlah'];
        }
        arsort($divisiTotal);
        $totalLamaran = array_sum($divisiTotal);

        // Tren per kuartal selalu menampilkan semua periode
        $trendRows = dwQuery($dw, "
            SELECT t.tahun, t.kuartal, d.nama_divisi, SUM(f.jumlah_lamaran) AS jumlah
            FROM FACT_LAMARAN f
            JOIN DIM_TIME t   ON t.sk_time   = f.sk_time
            JOIN DIM_DIVISI d ON d.sk_divisi = f.sk_divisi
            GROUP BY t.tahun, t.kuartal, d.nama_divisi
        ");
        $trendPeriode = [];
        foreach ($dw->query("
            SELECT DISTINCT t.tahun, t.kuartal FROM FACT_LAMARAN f JOIN DIM_TIME t ON t.sk_time = f.sk_time
            ORDER BY t.tahun, t.kuartal
        ") as $r) {
            $trendPeriode[] = $r['kuartal'] . ' ' . $r['tahun'];
        }
        $trend = [];
        foreach ($divisiList as $d) $trend[$d] = array_fill_keys($trendPeriode, 0);
        foreach ($trendRows as $r) {
            $trend[$r['nama_divisi']][$r['kuartal'] . ' ' . $r['tahun']] = (int)$r['jumlah'];
        }
        $periodeTotal = array_fill_keys($trendPeriode, 0);
        foreach ($trend as $vals) foreach ($vals as $p => $v) $periodeTotal[$p] += $v;

        // Rincian kubus: divisi x tipe program x kuartal
        $cube = [];
        $tipePeriode = [];
        foreach ($tipeList as $t) $tipePeriode[$t] = array_fill_keys($trendPeriode, 0);
        foreach (dwQuery($dw, "
            SELECT t.tahun, t.kuartal, d.nama_divisi, j.tipe_program, SUM(f.jumlah_lamaran) AS jumlah
            FROM FACT_LAMARAN f
            JOIN DIM_TIME t   ON t.sk_time   = f.sk_time
            JOIN DIM_JOB j    ON j.sk_job    = f.sk_job
            JOIN DIM_DIVISI d ON d.sk_divisi = f.sk_divisi
            GROUP BY t.tahun, t.kuartal, d.nama_divisi, j.tipe_program
        ") as $r) {
            $label = $r['kuartal'] . ' ' . $r['tahun'];
            $cube[$r['nama_divisi']][$r['tipe_program']] ??= array_fill_keys($trendPeriode, 0);
            $cube[$r['nama_divisi']][$r['tipe_program']][$label] = (int)$r['jumlah'];
            $tipePeriode[$r['tipe_program']][$label] += (int)$r['jumlah'];
        }
        foreach ($cube as &$perTipe) {
            uksort($perTipe, fn($a, $b) => array_search($a, $tipeList) <=> array_search($b, $tipeList));
        }
        unset($perTipe);

        // ---------- Kecocokan skill talent pool (FACT_TALENT_POOL) ----------
        $dw2Rows = dwQuery($dw, "
            SELECT p.nama AS kandidat, p.skill_dimiliki, j.nama_job, j.nama_divisi, j.skill AS skill_job,
                   f.jumlah_skill_cocok, f.persen_kecocokan
            FROM FACT_TALENT_POOL f
            JOIN DIM_TIME t    ON t.sk_time    = f.sk_time
            JOIN DIM_PELAMAR p ON p.sk_pelamar = f.sk_pelamar
            JOIN DIM_JOB j     ON j.sk_job     = f.sk_job
            WHERE 1=1 $tf
            ORDER BY p.nama, j.nama_divisi, j.nama_job
        ", $tp);

        $jobs = $matrix = $kandidat = $best = [];
        foreach ($dw2Rows as $r) {
            $jobs[$r['nama_job']] = ['divisi' => $r['nama_divisi'], 'skill' => $r['skill_job']];
            $kandidat[$r['kandidat']] = $r['skill_dimiliki'];
            $matrix[$r['kandidat']][$r['nama_job']] = $r;
            if (!isset($best[$r['kandidat']]) || $r['persen_kecocokan'] > $best[$r['kandidat']]['persen_kecocokan']) {
                $best[$r['kandidat']] = $r;
            }
        }
        uasort($jobs, fn($a, $b) => strcmp($a['divisi'], $b['divisi']));
        uasort($best, fn($a, $b) => $b['persen_kecocokan'] <=> $a['persen_kecocokan']);

        // ---------- Penyelesaian keluhan (FACT_COMPLAINT) ----------
        $dw3Rows = dwQuery($dw, "
            SELECT c.id_complaint, t.tanggal, d.nama_divisi, c.kategori, c.nama_pelamar,
                   f.total_solved AS solved, f.total_not_solved AS not_solved
            FROM FACT_COMPLAINT f
            JOIN DIM_TIME t      ON t.sk_time      = f.sk_time
            JOIN DIM_DIVISI d    ON d.sk_divisi    = f.sk_divisi
            JOIN DIM_COMPLAINT c ON c.sk_complaint = f.sk_complaint
            WHERE 1=1 $tf
            ORDER BY f.total_not_solved DESC, t.tanggal DESC
        ", $tp);

        $totalComplaint = count($dw3Rows);
        $totalSolved = array_sum(array_column($dw3Rows, 'solved'));
        $totalNotSolved = array_sum(array_column($dw3Rows, 'not_solved'));

        $pivot3 = $kategori = [];
        foreach ($dw3Rows as $r) {
            $kat = $r['kategori'] ?? 'Lainnya';
            $pivot3[$r['nama_divisi']][$kat] = ($pivot3[$r['nama_divisi']][$kat] ?? 0) + 1;
            $kategori[$kat]['selesai'] = ($kategori[$kat]['selesai'] ?? 0) + (int)$r['solved'];
            $kategori[$kat]['belum'] = ($kategori[$kat]['belum'] ?? 0) + (int)$r['not_solved'];
        }
        uasort($kategori, fn($a, $b) => ($b['selesai'] + $b['belum']) <=> ($a['selesai'] + $a['belum']));
        ksort($pivot3);

        // Isi keluhan diambil langsung dari tabel complaint di sireka_db (drill-through)
        $detailKeluhan = [];
        $ids = array_map('intval', array_column($dw3Rows, 'id_complaint'));
        if ($ids) {
            $place = implode(',', array_fill(0, count($ids), '?'));
            $stmt = getDB()->prepare("
                SELECT id_complaint, subject, description, admin_response, status, created_at, resolved_at
                FROM complaint WHERE id_complaint IN ($place)
            ");
            $stmt->execute($ids);
            foreach ($stmt->fetchAll() as $c) {
                $detailKeluhan[$c['id_complaint']] = [
                    'subject' => $c['subject'],
                    'description' => $c['description'],
                    'response' => $c['admin_response'],
                    'status' => $c['status'],
                    'created' => formatTanggalIndo($c['created_at']),
                    'resolved' => $c['resolved_at'] ? formatTanggalIndo($c['resolved_at']) : null,
                ];
            }
        }
    } catch (Throwable $ex) {
        $errorMsg = $ex->getMessage();
    }
}

require_once __DIR__ . '/../includes/header.php';
?>

<style>
    /* main.js scroll-reveal never fires for panes hidden at load, so keep tab content always visible */
    .tab-content .reveal-item, .tab-content .reveal-item * { opacity:1 !important; transform:none !important; }
    .olap-tabs .nav-link { color:#64748b; font-weight:600; }
    .olap-tabs .nav-link.active { color:#0f172a; }
    .pivot-table th, .pivot-table td { text-align:center; font-size:.85rem; font-variant-numeric:tabular-nums; }
    .pivot-table th:first-child, .pivot-table td:first-child { text-align:left; }
    .pivot-table .zero { color:#cbd5e1; }
    .cube-table tr.subtotal td { background:#f1f5f9; font-weight:700; }
    .cube-table tfoot td { font-weight:600; }
    .heat-table th, .heat-table td { font-size:.78rem; text-align:center; vertical-align:middle; white-space:nowrap; }
    .heat-table th.job-col { white-space:normal; min-width:96px; }
    .heat-table td:first-child, .heat-table th:first-child { text-align:left; position:sticky; left:0; background:#fff; z-index:1; }
    .section-label { font-size:.8rem; font-weight:600; margin-bottom:.5rem; }
    .olap-intro { color:#64748b; font-size:.875rem; margin-bottom:1rem; max-width:70ch; }
    .olap-axes { display:flex; flex-wrap:wrap; gap:.5rem 2rem; margin:0 0 1.75rem; padding:.75rem 1rem; background:#f8fafc; border:1px solid #eef2f7; border-radius:8px; }
    .olap-axes dt { font-size:.68rem; font-weight:600; text-transform:uppercase; letter-spacing:.06em; color:#94a3b8; }
    .olap-axes dd { margin:0; font-size:.875rem; font-weight:600; color:#0f172a; }
</style>

<div class="dashboard-layout">
    <?php require_once __DIR__ . '/../includes/sidebar_admin.php'; ?>

    <main class="main-content">
        <header class="top-navbar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-3">
                <button class="btn btn-outline-secondary d-md-none" id="sidebarToggle">
                    <i class="bi bi-list"></i>
                </button>
                <div>
                    <h5 class="fw-bold mb-0">Analisis OLAP</h5>
                    <small class="text-muted">Ringkasan lamaran, talent pool, dan keluhan pelamar</small>
                </div>
            </div>
            <?php if ($dw && !$errorMsg): ?>
            <form method="GET" class="d-flex align-items-center gap-2">
                <input type="hidden" name="tab" id="tabInput" value="<?= $e($tab) ?>">
                <label class="small text-muted text-nowrap" for="periodeSelect">Periode</label>
                <select name="periode" id="periodeSelect" class="form-select form-select-sm" onchange="this.form.submit()">
                    <option value="">Semua kuartal</option>
                    <?php foreach ($periodeList as $val => $label): ?>
                        <option value="<?= $e($val) ?>" <?= $val === $periode ? 'selected' : '' ?>><?= $e($label) ?></option>
                    <?php endforeach; ?>
                </select>
            </form>
            <?php endif; ?>
        </header>

        <div class="p-4">
        <?php if (!$dw): ?>
            <div class="alert alert-warning">
                Database <code>sireka_dw</code> belum ditemukan. Jalankan ETL <code>SIREKA_DW_Main.kjb</code> atau import <code>sireka_dw_dump.sql</code>, lalu muat ulang halaman ini.
            </div>
        <?php elseif ($errorMsg): ?>
            <div class="alert alert-danger">Gagal membaca data warehouse: <?= $e($errorMsg) ?></div>
        <?php else: ?>

            <div class="row g-3 mb-4">
                <div class="col-md-4">
                    <div class="card-custom p-3 border-0 h-100">
                        <div class="text-muted small fw-semibold text-uppercase">Total Lamaran</div>
                        <div class="d-flex justify-content-between align-items-center mt-1">
                            <span class="fs-3 fw-bold text-dark"><?= $totalLamaran ?></span>
                            <div class="bg-primary-light text-primary rounded-3 p-2"><i class="bi bi-file-earmark-text fs-4"></i></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card-custom p-3 border-0 h-100">
                        <div class="text-muted small fw-semibold text-uppercase">Kandidat Talent Pool</div>
                        <div class="d-flex justify-content-between align-items-center mt-1">
                            <span class="fs-3 fw-bold text-dark"><?= count($kandidat) ?></span>
                            <div class="bg-primary-light text-primary rounded-3 p-2"><i class="bi bi-people fs-4"></i></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card-custom p-3 border-0 h-100">
                        <div class="text-muted small fw-semibold text-uppercase">Keluhan Belum Selesai</div>
                        <div class="d-flex justify-content-between align-items-center mt-1">
                            <span class="fs-3 fw-bold text-dark"><?= $totalNotSolved ?> <span class="fs-6 fw-normal text-muted">dari <?= $totalComplaint ?></span></span>
                            <div class="bg-primary-light text-primary rounded-3 p-2"><i class="bi bi-chat-left-text fs-4"></i></div>
                        </div>
                    </div>
                </div>
            </div>

            <ul class="nav nav-tabs olap-tabs mb-0" role="tablist">
                <li class="nav-item"><button class="nav-link <?= $tab === 'lamaran' ? 'active' : '' ?>" id="tab-lamaran" data-bs-toggle="tab" data-bs-target="#pane-lamaran" type="button">Tren Lamaran</button></li>
                <li class="nav-item"><button class="nav-link <?= $tab === 'talent' ? 'active' : '' ?>" id="tab-talent" data-bs-toggle="tab" data-bs-target="#pane-talent" type="button">Talent Pool</button></li>
                <li class="nav-item"><button class="nav-link <?= $tab === 'keluhan' ? 'active' : '' ?>" id="tab-keluhan" data-bs-toggle="tab" data-bs-target="#pane-keluhan" type="button">Keluhan Pelamar</button></li>
            </ul>

            <div class="tab-content card-custom border-0 shadow-sm p-4" style="border-top-left-radius:0;">

                <!-- Tren lamaran -->
                <div class="tab-pane <?= $tab === 'lamaran' ? 'show active' : '' ?>" id="pane-lamaran">
                    <h5 class="fw-bold mb-1">Tren Lamaran per Divisi</h5>
                    <p class="olap-intro">Lihat divisi mana yang paling banyak dilamar di setiap kuartal, dan program apa yang paling diminati pelamar.</p>
                    <?php renderSumbu(['Sumbu X' => 'Tipe program', 'Sumbu Y' => 'Kuartal', 'Sumbu Z' => 'Divisi', 'Yang dihitung' => 'Jumlah lamaran']); ?>

                    <div class="d-flex justify-content-between align-items-baseline flex-wrap gap-2 mb-2">
                        <div class="section-label mb-0">Jumlah lamaran tiap kuartal</div>
                        <?php if ($periode): ?><div class="small text-muted">Grafik ini selalu menampilkan semua kuartal supaya trennya kelihatan.</div><?php endif; ?>
                    </div>
                    <div style="position:relative;height:280px" class="mb-4"><canvas id="chartTrend"></canvas></div>

                    <div class="d-flex justify-content-between align-items-baseline flex-wrap gap-2 mb-2">
                        <div class="section-label mb-0">Rincian lamaran per divisi, tipe program, dan kuartal</div>
                        <div class="small text-muted">Angka di tabel adalah jumlah lamaran. Baris Jumlah menggabungkan semua tipe program di divisi itu.</div>
                    </div>
                    <div class="table-responsive mb-4">
                        <table class="table table-sm table-bordered pivot-table cube-table align-middle mb-0">
                            <thead class="table-light">
                                <tr><th>Divisi</th><th class="text-start">Tipe program</th><?php foreach ($trendPeriode as $p): ?><th><?= $e($p) ?></th><?php endforeach; ?><th>Total</th></tr>
                            </thead>
                            <tbody>
                            <?php foreach ($trend as $d => $vals): $rincian = $cube[$d] ?? []; ?>
                                <?php if (!$rincian): ?>
                                <tr>
                                    <td class="fw-semibold"><?= $e($d) ?></td>
                                    <td class="text-start text-muted fst-italic">Belum ada lamaran</td>
                                    <?php foreach ($trendPeriode as $p): ?><td class="zero">0</td><?php endforeach; ?>
                                    <td class="zero">0</td>
                                </tr>
                                <?php else: $first = true; ?>
                                <?php foreach ($rincian as $tipe => $perKuartal): ?>
                                <tr>
                                    <?php if ($first): ?><td class="fw-semibold" rowspan="<?= count($rincian) + 1 ?>"><?= $e($d) ?></td><?php $first = false; endif; ?>
                                    <td class="text-start"><?= $e($tipe) ?></td>
                                    <?php foreach ($perKuartal as $v): ?><td class="<?= $v ? '' : 'zero' ?>"><?= $v ?></td><?php endforeach; ?>
                                    <td><?= array_sum($perKuartal) ?></td>
                                </tr>
                                <?php endforeach; ?>
                                <tr class="subtotal">
                                    <td class="text-start">Jumlah</td>
                                    <?php foreach ($vals as $v): ?><td><?= $v ?></td><?php endforeach; ?>
                                    <td><?= array_sum($vals) ?></td>
                                </tr>
                                <?php endif; ?>
                            <?php endforeach; ?>
                            </tbody>
                            <tfoot class="table-light">
                                <?php $first = true; foreach ($tipePeriode as $tipe => $perKuartal): ?>
                                <tr>
                                    <?php if ($first): ?><td class="fw-semibold" rowspan="<?= count($tipePeriode) + 1 ?>">Semua divisi</td><?php $first = false; endif; ?>
                                    <td class="text-start"><?= $e($tipe) ?></td>
                                    <?php foreach ($perKuartal as $v): ?><td class="<?= $v ? '' : 'zero' ?>"><?= $v ?></td><?php endforeach; ?>
                                    <td><?= array_sum($perKuartal) ?></td>
                                </tr>
                                <?php endforeach; ?>
                                <tr class="fw-bold">
                                    <td class="text-start">Total</td>
                                    <?php foreach ($periodeTotal as $v): ?><td><?= $v ?></td><?php endforeach; ?>
                                    <td><?= array_sum($periodeTotal) ?></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>

                    <div class="section-label">Lamaran per divisi dan tipe program<?= $periode ? ', ' . $e($periodeList[$periode]) : '' ?></div>
                    <?php if ($totalLamaran === 0): ?><div class="alert alert-light border small">Belum ada lamaran di periode ini.</div><?php endif; ?>
                    <div class="row g-4">
                        <div class="col-lg-7">
                            <div style="position:relative;height:300px"><canvas id="chartTipe"></canvas></div>
                        </div>
                        <div class="col-lg-5">
                            <div class="table-responsive">
                                <table class="table table-sm table-bordered pivot-table mb-0">
                                    <thead class="table-light">
                                        <tr><th>Divisi</th><?php foreach ($tipeList as $t): ?><th><?= $e($t) ?></th><?php endforeach; ?><th>Total</th></tr>
                                    </thead>
                                    <tbody>
                                    <?php foreach ($divisiTotal as $d => $tot): ?>
                                        <tr>
                                            <td><?= $e($d) ?></td>
                                            <?php foreach ($tipeList as $t): $v = $pivot1[$d][$t] ?? 0; ?><td class="<?= $v ? '' : 'zero' ?>"><?= $v ?></td><?php endforeach; ?>
                                            <td class="fw-semibold"><?= $tot ?></td>
                                        </tr>
                                    <?php endforeach; ?>
                                    </tbody>
                                    <tfoot class="table-light fw-semibold">
                                        <tr><td>Total</td><?php foreach ($tipeList as $t): ?><td><?= $tipeTotal[$t] ?></td><?php endforeach; ?><td><?= $totalLamaran ?></td></tr>
                                    </tfoot>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Talent pool -->
                <div class="tab-pane <?= $tab === 'talent' ? 'show active' : '' ?>" id="pane-talent">
                    <h5 class="fw-bold mb-1">Kecocokan Skill Talent Pool</h5>
                    <p class="olap-intro">Cari kandidat di talent pool yang skill-nya paling sesuai dengan lowongan yang sedang dibuka, sebelum membuka rekrutmen baru.</p>
                    <?php renderSumbu(['Sumbu X' => 'Lowongan', 'Sumbu Y' => 'Kandidat', 'Sumbu Z' => 'Kuartal masuk talent pool', 'Yang dihitung' => 'Persen kecocokan skill']); ?>

                    <?php if ($best): ?>
                    <div class="section-label">Lowongan yang paling cocok untuk tiap kandidat</div>
                    <div class="table-responsive mb-4">
                        <table class="table table-sm table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr><th>Kandidat</th><th>Skill kandidat</th><th>Lowongan</th><th>Skill yang dibutuhkan</th><th class="text-end">Kecocokan</th></tr>
                            </thead>
                            <tbody>
                            <?php foreach ($best as $nama => $b): ?>
                                <tr>
                                    <td class="fw-semibold"><?= $e($nama) ?></td>
                                    <td class="small"><?= $e($kandidat[$nama] ?: '-') ?></td>
                                    <td><?= $e($b['nama_job']) ?><div class="small text-muted"><?= $e($b['nama_divisi']) ?></div></td>
                                    <td class="small"><?= $e($b['skill_job'] ?: '-') ?></td>
                                    <td class="text-end fw-semibold"><?= formatPersen($b['persen_kecocokan']) ?></td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>

                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-2">
                        <div class="section-label mb-0">Kecocokan setiap kandidat dengan semua lowongan</div>
                        <div class="small text-muted">Makin gelap warnanya, makin cocok</div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-bordered heat-table mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>Kandidat</th>
                                    <?php foreach ($jobs as $job => $info): ?>
                                        <th class="job-col" title="Skill wajib: <?= $e($info['skill']) ?>"><?= $e($job) ?></th>
                                    <?php endforeach; ?>
                                </tr>
                            </thead>
                            <tbody>
                            <?php foreach ($matrix as $nama => $row): ?>
                                <tr>
                                    <td class="fw-semibold"><?= $e($nama) ?></td>
                                    <?php foreach ($jobs as $job => $info): $p = isset($row[$job]) ? (float)$row[$job]['persen_kecocokan'] : 0; ?>
                                        <td style="<?= heatStyle($p) ?>" title="<?= isset($row[$job]) ? (int)$row[$job]['jumlah_skill_cocok'] . ' skill cocok' : '' ?>"><?= formatPersen($p) ?></td>
                                    <?php endforeach; ?>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <p class="small text-muted mt-2 mb-0">Arahkan kursor ke nama lowongan untuk melihat skill yang dibutuhkan.</p>
                    <?php else: ?>
                    <div class="alert alert-light border small">Belum ada kandidat yang masuk talent pool di periode ini.</div>
                    <?php endif; ?>
                </div>

                <!-- Keluhan -->
                <div class="tab-pane <?= $tab === 'keluhan' ? 'show active' : '' ?>" id="pane-keluhan">
                    <h5 class="fw-bold mb-1">Penyelesaian Keluhan Pelamar</h5>
                    <p class="olap-intro">Pantau keluhan dari pelamar: kategori apa yang paling sering muncul, dari divisi mana, dan mana yang belum ditangani.</p>
                    <?php renderSumbu(['Sumbu X' => 'Kategori keluhan', 'Sumbu Y' => 'Kuartal', 'Sumbu Z' => 'Divisi', 'Yang dihitung' => 'Keluhan selesai dan belum']); ?>

                    <?php if ($totalComplaint > 0): ?>
                    <div class="row g-4 mb-4">
                        <div class="col-lg-4">
                            <div class="section-label">Status keluhan</div>
                            <div style="position:relative;height:240px"><canvas id="chartStatus"></canvas></div>
                        </div>
                        <div class="col-lg-8">
                            <div class="section-label">Keluhan per kategori</div>
                            <div style="position:relative;height:240px"><canvas id="chartKategori"></canvas></div>
                        </div>
                    </div>

                    <div class="section-label">Keluhan per divisi dan kategori</div>
                    <div class="table-responsive mb-4">
                        <table class="table table-sm table-bordered pivot-table mb-0">
                            <thead class="table-light">
                                <tr><th>Divisi</th><?php foreach ($kategori as $k => $_): ?><th><?= $e($k) ?></th><?php endforeach; ?><th>Total</th></tr>
                            </thead>
                            <tbody>
                            <?php foreach ($pivot3 as $div => $cols): ?>
                                <tr>
                                    <td><?= $e($div) ?></td>
                                    <?php foreach ($kategori as $k => $_): $v = $cols[$k] ?? 0; ?><td class="<?= $v ? '' : 'zero' ?>"><?= $v ?></td><?php endforeach; ?>
                                    <td class="fw-semibold"><?= array_sum($cols) ?></td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                            <tfoot class="table-light fw-semibold">
                                <tr><td>Total</td><?php foreach ($kategori as $k): ?><td><?= $k['selesai'] + $k['belum'] ?></td><?php endforeach; ?><td><?= $totalComplaint ?></td></tr>
                            </tfoot>
                        </table>
                    </div>

                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-2">
                        <div class="section-label mb-0">Daftar keluhan</div>
                        <div class="btn-group btn-group-sm" role="group" aria-label="Filter status keluhan">
                            <button type="button" class="btn btn-outline-secondary active" data-filter="semua">Semua (<?= $totalComplaint ?>)</button>
                            <button type="button" class="btn btn-outline-secondary" data-filter="belum">Belum selesai (<?= $totalNotSolved ?>)</button>
                            <button type="button" class="btn btn-outline-secondary" data-filter="selesai">Selesai (<?= $totalSolved ?>)</button>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-sm table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr><th>Tanggal</th><th>Pelamar</th><th>Kategori</th><th>Subjek</th><th>Divisi</th><th>Status</th><th></th></tr>
                            </thead>
                            <tbody id="complaintRows">
                            <?php foreach ($dw3Rows as $r): $d = $detailKeluhan[$r['id_complaint']] ?? null; ?>
                                <tr data-status="<?= $r['not_solved'] ? 'belum' : 'selesai' ?>">
                                    <td class="text-nowrap small"><?= $e(formatTanggalIndo($r['tanggal'])) ?></td>
                                    <td><?= $e($r['nama_pelamar']) ?></td>
                                    <td class="small"><?= $e($r['kategori'] ?? '-') ?></td>
                                    <td class="small"><?= $e($d['subject'] ?? '-') ?></td>
                                    <td class="small"><?= $e($r['nama_divisi']) ?></td>
                                    <td><?= $r['solved'] ? '<span class="badge bg-success">Selesai</span>' : '<span class="badge bg-warning text-dark">Belum selesai</span>' ?></td>
                                    <td class="text-end">
                                        <?php if ($d): ?>
                                        <button type="button" class="btn btn-sm btn-outline-primary text-nowrap" data-complaint="<?= (int)$r['id_complaint'] ?>">Lihat</button>
                                        <?php endif; ?>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <?php else: ?>
                    <div class="alert alert-light border small">Belum ada keluhan di periode ini.</div>
                    <?php endif; ?>
                </div>

            </div>

        <?php endif; ?>
        </div>
    </main>
</div>

<?php if ($dw && !$errorMsg): ?>
<div class="modal fade" id="complaintModal" tabindex="-1" aria-labelledby="complaintModalTitle" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="complaintModalTitle">Isi Keluhan</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Tutup"></button>
            </div>
            <div class="modal-body">
                <div class="small text-muted mb-1">
                    <span id="cmPelamar"></span>, <span id="cmKategori"></span>, divisi <span id="cmDivisi"></span>
                </div>
                <h6 class="fw-bold mb-2" id="cmSubject"></h6>
                <p class="mb-3" id="cmDescription" style="white-space:pre-line"></p>
                <div class="small text-muted mb-3">Dikirim <span id="cmCreated"></span></div>

                <div class="border-top pt-3">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <div class="fw-semibold small">Tanggapan HR</div>
                        <div class="small">Status sekarang: <span class="fw-semibold" id="cmStatus"></span></div>
                    </div>
                    <p class="mb-1" id="cmResponse" style="white-space:pre-line"></p>
                    <div class="small text-muted" id="cmResolved"></div>
                </div>
            </div>
            <div class="modal-footer">
                <a href="<?= BASE_URL ?>/admin/complaints.php" class="btn btn-sm btn-primary">Tanggapi di Keluhan &amp; Tiket</a>
                <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">Tutup</button>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
    const palette = ['#1e40af', '#0891b2', '#16a34a', '#ca8a04', '#dc2626', '#7c3aed', '#db2777', '#64748b'];
    const built = {};
    const charts = {
        lamaran: function () {
            new Chart(document.getElementById('chartTrend'), {
                type: 'line',
                data: {
                    labels: <?= $js($trendPeriode) ?>,
                    datasets: <?= $js(array_map(fn($d) => ['label' => $d, 'data' => array_values($trend[$d])], array_keys($trend))) ?>
                        .map((d, i) => Object.assign(d, { borderColor: palette[i % palette.length], backgroundColor: palette[i % palette.length], tension: 0.25, pointRadius: 3 }))
                },
                options: {
                    maintainAspectRatio: false,
                    interaction: { mode: 'index', intersect: false },
                    plugins: { legend: { position: 'bottom', labels: { boxWidth: 12, font: { size: 11 } } } },
                    scales: { y: { beginAtZero: true, ticks: { stepSize: 1 } } }
                }
            });
            const tipeColors = ['#1e40af', '#60a5fa', '#bfdbfe'];
            new Chart(document.getElementById('chartTipe'), {
                type: 'bar',
                data: {
                    labels: <?= $js(array_keys($divisiTotal)) ?>,
                    datasets: <?= $js(array_map(fn($t) => ['label' => $t, 'data' => array_map(fn($d) => $pivot1[$d][$t] ?? 0, array_keys($divisiTotal))], $tipeList)) ?>
                        .map((d, i) => Object.assign(d, { backgroundColor: tipeColors[i % tipeColors.length] }))
                },
                options: {
                    indexAxis: 'y', maintainAspectRatio: false,
                    plugins: { legend: { position: 'bottom' } },
                    scales: { x: { stacked: true, beginAtZero: true, ticks: { stepSize: 1 } }, y: { stacked: true } }
                }
            });
        },
        talent: function () {},
        keluhan: function () {
            const s = document.getElementById('chartStatus');
            if (!s) return;
            new Chart(s, {
                type: 'doughnut',
                data: {
                    labels: ['Selesai', 'Belum selesai'],
                    datasets: [{ data: [<?= (int)$totalSolved ?>, <?= (int)$totalNotSolved ?>], backgroundColor: ['#1e40af', '#f59e0b'] }]
                },
                options: { maintainAspectRatio: false, cutout: '62%', plugins: { legend: { position: 'bottom' } } }
            });
            new Chart(document.getElementById('chartKategori'), {
                type: 'bar',
                data: {
                    labels: <?= $js(array_keys($kategori)) ?>,
                    datasets: [
                        { label: 'Selesai', data: <?= $js(array_values(array_column($kategori, 'selesai'))) ?>, backgroundColor: '#1e40af' },
                        { label: 'Belum selesai', data: <?= $js(array_values(array_column($kategori, 'belum'))) ?>, backgroundColor: '#f59e0b' }
                    ]
                },
                options: {
                    maintainAspectRatio: false,
                    plugins: { legend: { position: 'bottom' } },
                    scales: { x: { stacked: true }, y: { stacked: true, beginAtZero: true, ticks: { stepSize: 1 } } }
                }
            });
        }
    };

    function show(key) {
        if (!built[key]) { built[key] = true; charts[key](); }
        const input = document.getElementById('tabInput');
        if (input) input.value = key;
        const url = new URL(window.location);
        url.searchParams.set('tab', key);
        history.replaceState(null, '', url);
    }
    show(<?= $js($tab) ?>);
    document.querySelectorAll('.olap-tabs [data-bs-toggle="tab"]').forEach(btn => {
        btn.addEventListener('shown.bs.tab', () => show(btn.id.replace('tab-', '')));
    });

    document.querySelectorAll('[data-filter]').forEach(btn => {
        btn.addEventListener('click', () => {
            document.querySelectorAll('[data-filter]').forEach(b => b.classList.toggle('active', b === btn));
            const f = btn.dataset.filter;
            document.querySelectorAll('#complaintRows tr').forEach(tr => {
                tr.hidden = f !== 'semua' && tr.dataset.status !== f;
            });
        });
    });

    const detail = <?= $js((object)$detailKeluhan) ?>;
    const rows = <?= $js((object)array_column($dw3Rows, null, 'id_complaint')) ?>;
    const statusLabel = { 'Submitted': 'Dikirim', 'In Review': 'Sedang ditinjau', 'Resolved': 'Diselesaikan', 'Closed': 'Ditutup' };
    const modalEl = document.getElementById('complaintModal');
    document.querySelectorAll('[data-complaint]').forEach(btn => {
        btn.addEventListener('click', () => {
            const id = btn.dataset.complaint, d = detail[id], r = rows[id];
            const set = (elId, text) => { document.getElementById(elId).textContent = text; };
            set('cmPelamar', r.nama_pelamar);
            set('cmKategori', r.kategori || '-');
            set('cmDivisi', r.nama_divisi);
            set('cmSubject', d.subject);
            set('cmDescription', d.description);
            set('cmCreated', d.created);
            set('cmStatus', statusLabel[d.status] || d.status);
            set('cmResponse', d.response || 'HR belum menanggapi keluhan ini.');
            set('cmResolved', d.resolved ? 'Diselesaikan ' + d.resolved : '');
            bootstrap.Modal.getOrCreateInstance(modalEl).show();
        });
    });
});
</script>
<?php endif; ?>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
