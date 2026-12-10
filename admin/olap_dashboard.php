<?php
require_once __DIR__ . '/../config/database.php';
requireRole(['admin', 'hr']);

$pageTitle = 'Analisis OLAP - SIREKA';
$activeSidebar = 'olap';

$dw = getDWDB();
$errorMsg = null;

$tabs = ['lamaran', 'talent', 'keluhan', 'rekomendasi'];
$tab = $_GET['tab'] ?? 'lamaran';
if (!in_array($tab, $tabs, true)) $tab = 'lamaran';

function dwQuery($dw, $sql, $params = []) {
    $stmt = $dw->prepare($sql);
    $stmt->execute($params);
    return $stmt->fetchAll();
}

// Filter aktif -> potongan WHERE + parameter, hanya untuk kolom yang dipetakan
function buildWhere(array $filters, array $columns) {
    $sql = '';
    $params = [];
    foreach ($columns as $key => $col) {
        if (($filters[$key] ?? '') !== '') {
            $sql .= " AND $col = ?";
            $params[] = $filters[$key];
        }
    }
    return [$sql, $params];
}

function heatStyle($p) {
    if ($p >= 100) return 'background:#1e40af;color:#fff;';
    if ($p >= 50)  return 'background:#60a5fa;color:#fff;';
    if ($p > 0)    return 'background:#dbeafe;color:#1e3a8a;';
    return '';
}

function formatPersen($p) {
    return rtrim(rtrim(number_format((float)$p, 1, ',', '.'), '0'), ',') . '%';
}

function persen($bagian, $total) {
    return $total > 0 ? $bagian / $total * 100 : 0;
}

// Pie chart (donut) dengan keterangan: $parts = [[label, jumlah, warna potongan, warna teks persen], ...]
// Konfigurasinya dikumpulkan per tab di $pieCharts, lalu digambar oleh Chart.js saat tab dibuka.
$pieCharts = [];

// Cakupan data sebuah visualisasi, mengikuti filter di atas halaman.
// $semuaTahun: visualisasi ini selalu memakai semua tahun. $tipe: filter tipe program berlaku.
function scopeChips($semuaTahun = false, $tipe = true) {
    global $filters;
    $h = fn($s) => htmlspecialchars((string)$s);
    $tahun = $filters['tahun'];
    $kuartal = $filters['kuartal'];
    if ($semuaTahun || ($tahun === '' && $kuartal === '')) $waktu = 'Semua tahun';
    elseif ($tahun !== '' && $kuartal !== '') $waktu = "$kuartal $tahun";
    elseif ($tahun !== '') $waktu = "Tahun $tahun";
    else $waktu = "$kuartal, semua tahun";
    $chips = [[$waktu, true], [$filters['divisi'] !== '' ? $filters['divisi'] : 'Semua divisi', $filters['divisi'] !== '']];
    if (is_string($tipe)) $chips[] = [$tipe, true]; // cakupan tetap, tidak mengikuti filter
    elseif ($tipe) $chips[] = [$filters['tipe'] !== '' ? $filters['tipe'] : 'Semua tipe program', $filters['tipe'] !== ''];
    echo '<div class="scope-row">';
    foreach ($chips as $i => [$text, $aktif]) {
        echo '<span class="scope-chip' . ($i === 0 ? ' time' : '') . ($aktif && $i > 0 ? ' on' : '') . '">' . $h($text) . '</span>';
    }
    echo '</div>';
}

// Judul visualisasi beserta cakupan datanya
function olapHead($judul, $semuaTahun = false, $tipe = true, $flush = false) {
    echo '<div class="olap-head' . ($flush ? ' flush' : '') . '"><div class="olap-label mb-0">' . htmlspecialchars($judul) . '</div>';
    scopeChips($semuaTahun, $tipe);
    echo '</div>';
}

function renderPie($tab, $id, $judul, $satuan, array $parts, $tipe = true, array $catatan = []) {
    global $pieCharts;
    $h = fn($s) => htmlspecialchars((string)$s);
    $total = array_sum(array_column($parts, 1));
    $pieCharts[$tab][] = [
        'id' => $id, 'satuan' => $satuan,
        'labels' => array_column($parts, 0), 'data' => array_map('intval', array_column($parts, 1)),
        'colors' => array_column($parts, 2), 'text' => array_column($parts, 3),
    ];
    echo '<div class="pie-card">';
    echo '<div class="pie-title">' . $h($judul) . '</div>';
    scopeChips(false, $tipe);
    echo '<div class="pie-body">';
    echo '<div class="pie-box"><canvas id="' . $h($id) . '" aria-label="' . $h($judul) . '" role="img"></canvas></div>';
    echo '<ul class="pie-legend' . ($catatan ? ' wide' : '') . '" data-for="' . $h($id) . '">';
    foreach ($parts as $i => [$label, $n, $bg]) {
        $note = isset($catatan[$label]) ? '<small>' . $h('Contoh: ' . $catatan[$label]) . '</small>' : '';
        echo '<li data-index="' . $i . '"><i style="background:' . $bg . '"></i><span class="lbl">' . $h($label) . $note . '</span>'
            . '<span class="val"><b>' . $n . '</b> <em>' . formatPersen(persen($n, $total)) . '</em></span></li>';
    }
    echo '</ul></div></div>';
}

$e = fn($s) => htmlspecialchars((string)$s);
$js = fn($v) => json_encode($v, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE);

$filters = ['tahun' => '', 'kuartal' => '', 'divisi' => '', 'tipe' => ''];
$tahunList = $kuartalList = $divisiList = $tipeList = [];

if ($dw) {
    try {
        // ---------- pilihan filter (dari tabel dimensi) ----------
        $tahunList = array_map('strval', $dw->query("SELECT DISTINCT tahun FROM DIM_TIME ORDER BY tahun")->fetchAll(PDO::FETCH_COLUMN));
        $kuartalList = ['Q1', 'Q2', 'Q3', 'Q4'];
        $divisiList = $dw->query("SELECT nama_divisi FROM DIM_DIVISI WHERE id_division IS NOT NULL ORDER BY nama_divisi")->fetchAll(PDO::FETCH_COLUMN);
        $tipeList = $dw->query("SELECT DISTINCT tipe_program FROM DIM_JOB ORDER BY tipe_program")->fetchAll(PDO::FETCH_COLUMN);
        $allowed = ['tahun' => $tahunList, 'kuartal' => $kuartalList, 'divisi' => $divisiList, 'tipe' => $tipeList];
        foreach ($allowed as $key => $list) {
            $val = $_GET[$key] ?? '';
            $filters[$key] = in_array($val, $list, true) ? $val : '';
        }
        $adaFilter = implode('', $filters) !== '';
        $tahunTampil = $filters['tahun'] !== '' ? [$filters['tahun']] : $tahunList;

        // =================== TREN LAMARAN (FACT_LAMARAN) ===================
        $lamaranJoin = "FROM FACT_LAMARAN f
            JOIN DIM_TIME t   ON t.sk_time   = f.sk_time
            JOIN DIM_JOB j    ON j.sk_job    = f.sk_job
            JOIN DIM_DIVISI d ON d.sk_divisi = f.sk_divisi";
        [$wL, $pL] = buildWhere($filters, ['tahun' => 't.tahun', 'kuartal' => 't.kuartal', 'divisi' => 'd.nama_divisi', 'tipe' => 'j.tipe_program']);
        [$wLnoTime, $pLnoTime] = buildWhere($filters, ['divisi' => 'd.nama_divisi', 'tipe' => 'j.tipe_program']);

        $tot = dwQuery($dw, "SELECT COALESCE(SUM(f.jumlah_lamaran),0) l, COALESCE(SUM(f.jumlah_diterima),0) d $lamaranJoin WHERE 1=1 $wL", $pL)[0];
        $totalLamaran = (int)$tot['l'];
        $totalDiterima = (int)$tot['d'];

        // per periode (mengikuti semua filter)
        $perPeriode = [];
        foreach (dwQuery($dw, "SELECT t.tahun, t.kuartal, SUM(f.jumlah_lamaran) l, SUM(f.jumlah_diterima) d $lamaranJoin WHERE 1=1 $wL GROUP BY t.tahun, t.kuartal ORDER BY t.tahun, t.kuartal", $pL) as $r) {
            $perPeriode[$r['kuartal'] . ' ' . $r['tahun']] = ['l' => (int)$r['l'], 'd' => (int)$r['d']];
        }

        // per divisi per tahun per kuartal (filter divisi & tipe saja) -> perbandingan tahunan dan tren
        $trendRows = dwQuery($dw, "SELECT d.nama_divisi, t.tahun, t.kuartal, SUM(f.jumlah_lamaran) l, SUM(f.jumlah_diterima) d $lamaranJoin WHERE 1=1 $wLnoTime GROUP BY d.nama_divisi, t.tahun, t.kuartal", $pLnoTime);
        $tahunan = [];   // [tahun][kuartal] = lamaran
        foreach ($tahunList as $y) $tahunan[$y] = array_fill_keys($kuartalList, 0);
        $divTahun = [];  // [divisi][tahun] = ['l','d']
        foreach ($divisiList as $dv) foreach ($tahunList as $y) $divTahun[$dv][$y] = ['l' => 0, 'd' => 0];
        foreach ($trendRows as $r) {
            $tahunan[$r['tahun']][$r['kuartal']] += (int)$r['l'];
            $divTahun[$r['nama_divisi']][$r['tahun']]['l'] += (int)$r['l'];
            $divTahun[$r['nama_divisi']][$r['tahun']]['d'] += (int)$r['d'];
        }

        // per divisi (mengikuti semua filter)
        $perDivisi = array_fill_keys($divisiList, ['l' => 0, 'd' => 0]);
        foreach (dwQuery($dw, "SELECT d.nama_divisi, SUM(f.jumlah_lamaran) l, SUM(f.jumlah_diterima) d $lamaranJoin WHERE 1=1 $wL GROUP BY d.nama_divisi", $pL) as $r) {
            $perDivisi[$r['nama_divisi']] = ['l' => (int)$r['l'], 'd' => (int)$r['d']];
        }
        if ($filters['divisi'] !== '') $perDivisi = [$filters['divisi'] => $perDivisi[$filters['divisi']]];
        uasort($perDivisi, fn($a, $b) => $b['l'] <=> $a['l']);
        $divTahunFilter = [];
        foreach (dwQuery($dw, "SELECT d.nama_divisi, t.tahun, SUM(f.jumlah_lamaran) l $lamaranJoin WHERE 1=1 $wL GROUP BY d.nama_divisi, t.tahun", $pL) as $r) {
            $divTahunFilter[$r['nama_divisi']][$r['tahun']] = (int)$r['l'];
        }

        // rincian kubus divisi x tipe x periode
        $periodeLabels = array_keys($perPeriode);
        $cube = [];
        foreach (dwQuery($dw, "SELECT d.nama_divisi, j.tipe_program, t.tahun, t.kuartal, SUM(f.jumlah_lamaran) l $lamaranJoin WHERE 1=1 $wL GROUP BY d.nama_divisi, j.tipe_program, t.tahun, t.kuartal", $pL) as $r) {
            $cube[$r['nama_divisi']][$r['tipe_program']] ??= array_fill_keys($periodeLabels, 0);
            $cube[$r['nama_divisi']][$r['tipe_program']][$r['kuartal'] . ' ' . $r['tahun']] = (int)$r['l'];
        }
        foreach ($cube as &$perTipe) {
            uksort($perTipe, fn($a, $b) => array_search($a, $tipeList) <=> array_search($b, $tipeList));
        }
        unset($perTipe);
        ksort($cube);

        // =================== TALENT POOL (FACT_TALENT_POOL) ===================
        // Talent pool khusus lowongan tipe Kerja, jadi filter tipe program tidak dipakai di sini
        [$wT, $pT] = buildWhere($filters, ['tahun' => 't.tahun', 'kuartal' => 't.kuartal', 'divisi' => 'j.nama_divisi']);
        $dw2Rows = dwQuery($dw, "
            SELECT p.nik, p.nama AS kandidat, p.skill_dimiliki, j.nama_job, j.nama_divisi, j.skill AS skill_job,
                   f.jumlah_skill_cocok, f.persen_kecocokan
            FROM FACT_TALENT_POOL f
            JOIN DIM_TIME t    ON t.sk_time    = f.sk_time
            JOIN DIM_PELAMAR p ON p.sk_pelamar = f.sk_pelamar
            JOIN DIM_JOB j     ON j.sk_job     = f.sk_job
            WHERE j.tipe_program = 'Kerja' $wT
            ORDER BY p.nama, j.nama_divisi, j.nama_job
        ", $pT);
        $jobs = $matrix = $kandidat = $best = [];
        $talentPerDivisi = [];
        foreach ($dw2Rows as $r) {
            $jobs[$r['nama_job']] = ['divisi' => $r['nama_divisi'], 'skill' => $r['skill_job']];
            $kandidat[$r['kandidat']] = $r['skill_dimiliki'];
            $matrix[$r['kandidat']][$r['nama_job']] = $r;
            if (!isset($best[$r['kandidat']]) || $r['persen_kecocokan'] > $best[$r['kandidat']]['persen_kecocokan']) {
                $best[$r['kandidat']] = $r;
            }
            if ($r['persen_kecocokan'] >= 50) {
                $talentPerDivisi[$r['nama_divisi']][$r['kandidat']] = true;
            }
        }
        uasort($jobs, fn($a, $b) => strcmp($a['divisi'], $b['divisi']));
        uasort($best, fn($a, $b) => $b['persen_kecocokan'] <=> $a['persen_kecocokan']);

        // Asal kandidat diambil dari sireka_db: pelamar yang ditolak, dan lamaran yang membawanya ke talent pool
        [$wR, $pR] = buildWhere($filters, ['tahun' => 'YEAR(a.applied_at)', 'kuartal' => "CONCAT('Q', QUARTER(a.applied_at))", 'divisi' => 'd.nama_divisi']);
        $stmt = getDB()->prepare("
            SELECT COUNT(DISTINCT a.nik) AS ditolak, COUNT(DISTINCT t.nik) AS masuk
            FROM application a
            JOIN job j      ON j.id_job = a.id_job
            JOIN division d ON d.id_division = j.id_division
            LEFT JOIN talent_pool t ON t.nik = a.nik
            WHERE a.current_status = 'Rejected' $wR
        ");
        $stmt->execute($pR);
        $ditolak = $stmt->fetch();
        $asalTalent = [];
        foreach (getDB()->query("
            SELECT t.nik, j.nama_job
            FROM talent_pool t
            JOIN application a ON a.id_application = t.source_application AND a.current_status = 'Rejected'
            JOIN job j ON j.id_job = a.id_job
        ")->fetchAll() as $r) {
            $asalTalent[$r['nik']] = $r['nama_job'];
        }

        // =================== KELUHAN (FACT_COMPLAINT) ===================
        [$wC, $pC] = buildWhere($filters, ['tahun' => 't.tahun', 'kuartal' => 't.kuartal', 'divisi' => 'd.nama_divisi']);
        $dw3Rows = dwQuery($dw, "
            SELECT c.id_complaint, t.tanggal, d.nama_divisi, c.kategori, c.nama_pelamar,
                   f.total_solved AS solved, f.total_not_solved AS not_solved
            FROM FACT_COMPLAINT f
            JOIN DIM_TIME t      ON t.sk_time      = f.sk_time
            JOIN DIM_DIVISI d    ON d.sk_divisi    = f.sk_divisi
            JOIN DIM_COMPLAINT c ON c.sk_complaint = f.sk_complaint
            WHERE 1=1 $wC
            ORDER BY f.total_not_solved DESC, t.tanggal DESC
        ", $pC);
        $totalComplaint = count($dw3Rows);
        $totalSolved = array_sum(array_column($dw3Rows, 'solved'));
        $totalNotSolved = array_sum(array_column($dw3Rows, 'not_solved'));
        $kategori = $pivot3 = $belumPerDivisi = [];
        foreach ($dw3Rows as $r) {
            $kat = $r['kategori'] ?? 'Lainnya';
            $kategori[$kat] = ($kategori[$kat] ?? 0) + 1;
            $pivot3[$r['nama_divisi']][$kat] = ($pivot3[$r['nama_divisi']][$kat] ?? 0) + 1;
            if ($r['not_solved']) $belumPerDivisi[$r['nama_divisi']] = ($belumPerDivisi[$r['nama_divisi']] ?? 0) + 1;
        }
        arsort($kategori);
        ksort($pivot3);

        // Isi keluhan diambil dari tabel complaint di sireka_db (drill-through)
        $detailKeluhan = [];
        $ids = array_map('intval', array_column($dw3Rows, 'id_complaint'));
        if ($ids) {
            $place = implode(',', array_fill(0, count($ids), '?'));
            $stmt = getDB()->prepare("SELECT id_complaint, subject, description, admin_response, status, created_at, resolved_at FROM complaint WHERE id_complaint IN ($place)");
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

        // Ringkasan isi keluhan: topik ditentukan dari kata kunci di subjek dan isi keluhan
        $topikKataKunci = [
            'Jadwal interview' => ['jadwal', 'interview', 'reschedule', 'meet', 'wawancara'],
            'Status dan hasil seleksi' => ['status', 'hasil', 'seleksi', 'penolakan', 'feedback', 'kabar', 'review'],
            'Upload berkas dan dokumen' => ['upload', 'berkas', 'cv', 'sertifikat', 'dokumen', 'format', 'pdf'],
            'Akun dan login' => ['akun', 'password', 'login', 'terkunci', 'reset'],
            'Email notifikasi' => ['email', 'notifikasi', 'spam'],
            'Letter of Acceptance' => ['loa', 'acceptance', 'kontrak', 'onboarding', 'lolos'],
            'Halaman website' => ['halaman', 'website', 'lambat', 'tombol', 'error', 'browser'],
            'Talent pool dan program' => ['talent', 'magang', 'program'],
        ];
        $topik = [];
        foreach ($detailKeluhan as $d) {
            $words = preg_split('/[^a-z0-9]+/', strtolower($d['subject'] . ' ' . $d['description']), -1, PREG_SPLIT_NO_EMPTY);
            $skor = [];
            foreach ($topikKataKunci as $nama => $kunci) {
                $skor[$nama] = count(array_intersect($words, $kunci));
            }
            arsort($skor);
            $topNama = array_key_first($skor);
            $namaTopik = $skor[$topNama] > 0 ? $topNama : 'Lainnya';
            $topik[$namaTopik]['jumlah'] = ($topik[$namaTopik]['jumlah'] ?? 0) + 1;
            $topik[$namaTopik]['contoh'][$d['subject']] = true;
        }
        uasort($topik, fn($a, $b) => $b['jumlah'] <=> $a['jumlah']);
        $topik5 = array_slice($topik, 0, 5, true);

        // =================== REKOMENDASI BUKAAN ===================
        $tahunAkhir = end($tahunList);
        $tahunSebelum = count($tahunList) > 1 ? $tahunList[count($tahunList) - 2] : null;
        $rekomendasi = [];
        foreach ($perDivisi as $dv => $nilai) {
            $l = $nilai['l'];
            $dt = $nilai['d'];
            $rate = persen($dt, $l);
            $now = $divTahun[$dv][$tahunAkhir]['l'] ?? 0;
            $prev = $tahunSebelum ? ($divTahun[$dv][$tahunSebelum]['l'] ?? 0) : 0;
            $growth = $prev > 0 ? ($now - $prev) / $prev * 100 : null;
            $nTalent = count($talentPerDivisi[$dv] ?? []);
            $nOpen = $belumPerDivisi[$dv] ?? 0;
            $saran = [];
            if ($growth !== null && $growth >= 50 && $now >= 5) {
                $saran[] = "Peminat naik " . formatPersen($growth) . " dibanding $tahunSebelum. Pertimbangkan menambah kuota atau membuka posisi baru.";
            } elseif ($growth !== null && $growth <= -20) {
                $saran[] = "Peminat turun " . formatPersen(abs($growth)) . " dibanding $tahunSebelum. Perluas promosi lowongan.";
            } elseif ($prev === 0 && $now > 0 && $tahunSebelum) {
                $saran[] = "Mulai ada peminat di $tahunAkhir ($now lamaran). Pantau apakah perlu bukaan rutin.";
            }
            if ($l < 4) {
                $saran[] = "Peminat masih sedikit. Promosikan lowongan ke kampus dan komunitas yang sesuai.";
            }
            if ($l >= 6 && $rate < 15) {
                $saran[] = "Banyak pelamar tapi hanya " . formatPersen($rate) . " yang diterima. Perjelas syarat skill di iklan lowongan.";
            } elseif ($l >= 4 && $rate >= 30) {
                $saran[] = "Tingkat diterima " . formatPersen($rate) . ". Proses seleksi sudah efektif, bukaan serupa bisa diulang.";
            }
            if ($nTalent > 0) {
                $saran[] = "Ada $nTalent kandidat talent pool dengan kecocokan minimal 50% untuk lowongan kerja. Hubungi mereka dulu sebelum membuka rekrutmen baru.";
            }
            if ($nOpen > 0) {
                $saran[] = "Masih ada $nOpen keluhan pelamar yang belum selesai. Selesaikan sebelum bukaan berikutnya.";
            }
            if (!$saran) {
                $saran[] = "Pertahankan pola bukaan seperti sekarang.";
            }
            $rekomendasi[$dv] = compact('l', 'dt', 'rate', 'now', 'prev', 'growth', 'nTalent', 'nOpen', 'saran');
        }
    } catch (Throwable $ex) {
        $errorMsg = $ex->getMessage();
    }
}

$labelFilter = array_filter([
    $filters['kuartal'] !== '' && $filters['tahun'] !== '' ? $filters['kuartal'] . ' ' . $filters['tahun'] : ($filters['tahun'] ?: ($filters['kuartal'] !== '' ? 'Setiap ' . $filters['kuartal'] : '')),
    $filters['divisi'],
    $filters['tipe'],
]);

require_once __DIR__ . '/../includes/header.php';
?>

<style>
    /* main.js scroll-reveal never fires for panes hidden at load, so keep tab content always visible */
    .tab-content .reveal-item, .tab-content .reveal-item * { opacity:1 !important; transform:none !important; }
    .olap-tabs .nav-link { color:#64748b; font-weight:600; }
    .olap-tabs .nav-link.active { color:#0f172a; }
    .pivot-table th, .pivot-table td { text-align:center; font-size:.85rem; font-variant-numeric:tabular-nums; }
    .pivot-table td, .heat-table td { color:#0f172a; }
    .pivot-table th:first-child, .pivot-table td:first-child { text-align:left; }
    .cube-table tr.subtotal td { background:#f1f5f9; font-weight:700; }
    .heat-table th, .heat-table td { font-size:.78rem; text-align:center; vertical-align:middle; white-space:nowrap; }
    .heat-table th.job-col { white-space:normal; min-width:96px; }
    .heat-table td:first-child, .heat-table th:first-child { text-align:left; position:sticky; left:0; z-index:1; }
    .heat-table td:first-child { background:#fff; }
    .heat-table th:first-child { background:var(--primary-color); }
    .olap-label { font-size:.85rem; font-weight:600; margin-bottom:.5rem; }
    .olap-intro { color:#64748b; font-size:.875rem; margin-bottom:1rem; max-width:75ch; }
    .olap-axes { display:flex; flex-wrap:wrap; gap:.5rem 2rem; margin:0 0 1.5rem; padding:.75rem 1rem; background:#f8fafc; border:1px solid #eef2f7; border-radius:8px; }
    .olap-axes dt { font-size:.68rem; font-weight:600; text-transform:uppercase; letter-spacing:.06em; color:#94a3b8; }
    .olap-axes dd { margin:0; font-size:.875rem; font-weight:600; color:#0f172a; }
    .filter-bar label { font-size:.72rem; font-weight:600; color:#64748b; margin-bottom:.15rem; }
    .saran-list { margin:0; padding-left:1.1rem; }
    .pie-card { border:1px solid #e2e8f0; border-radius:12px; padding:1rem 1.1rem; height:100%; }
    .pie-title { font-weight:600; font-size:.9rem; color:#0f172a; margin-bottom:.35rem; }
    .pie-body { display:flex; align-items:center; justify-content:center; gap:1.75rem; flex-wrap:wrap; margin-top:.5rem; }
    .pie-box { position:relative; width:200px; height:200px; flex:none; }
    .pie-legend { list-style:none; margin:0; padding:0; flex:0 1 290px; min-width:170px; display:grid; gap:.45rem; font-size:.84rem; }
    .olap-head { display:flex; flex-wrap:wrap; align-items:center; gap:.35rem .75rem; margin-bottom:.6rem; }
    .olap-head.flush { margin-bottom:0; }
    .scope-row { display:flex; flex-wrap:wrap; gap:.3rem; margin-bottom:.15rem; }
    .scope-chip { font-size:.7rem; line-height:1; padding:.28rem .55rem; border-radius:999px; background:#f1f5f9; color:#475569; border:1px solid #e2e8f0; white-space:nowrap; }
    .scope-chip.time { background:#eff6ff; color:#1e40af; border-color:#bfdbfe; font-weight:600; }
    .scope-chip.on { background:#fef3c7; color:#78350f; border-color:#fde68a; }
    .pie-legend li { display:flex; align-items:center; gap:.5rem; }
    .pie-legend.wide { flex-basis:620px; gap:.7rem; }
    .pie-legend small { display:block; color:#64748b; font-size:.74rem; }
    .pie-legend[data-for="pieStatus"] li { cursor:pointer; border-radius:6px; padding:.2rem .35rem; }
    .pie-legend[data-for="pieStatus"] li:hover { background:#f1f5f9; }
    .drill-box { border:1px solid #bfdbfe; border-radius:12px; padding:1rem 1.1rem; background:#f8fbff; scroll-margin-top:90px; }
    .table-responsive:has(+ .table-pager) { margin-bottom:0 !important; }
    .table-pager { margin-bottom:1.5rem; display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:.5rem; margin-top:.5rem; font-size:.8rem; color:#64748b; }
    .pie-legend i { width:12px; height:12px; border-radius:4px; flex:none; }
    .pie-legend .lbl { color:#334155; }
    .pie-legend .val { margin-left:auto; white-space:nowrap; }
    .pie-legend b { color:#0f172a; }
    .pie-legend em { font-style:normal; color:#64748b; margin-left:.25rem; }
    .saran-list li { margin-bottom:.25rem; }
</style>

<div class="dashboard-layout">
    <?php require_once __DIR__ . '/../includes/sidebar_admin.php'; ?>

    <main class="main-content">
        <header class="top-navbar d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center gap-3">
                <button class="btn btn-outline-secondary" id="sidebarToggle" title="Tampilkan menu">
                    <i class="bi bi-list"></i>
                </button>
                <div>
                    <h5 class="fw-bold mb-0">Analisis OLAP</h5>
                    <small class="text-muted">Lamaran, talent pool, keluhan pelamar, dan masukan untuk bukaan berikutnya</small>
                </div>
            </div>
        <?php require __DIR__ . '/../includes/topbar_user.php'; ?>
        </header>

        <div class="p-4">
        <?php if (!$dw): ?>
            <div class="alert alert-warning">
                Database <code>sireka_dw</code> belum ditemukan. Jalankan ETL <code>SIREKA_DW_Main.kjb</code> atau import <code>sireka_dw_dump.sql</code>, lalu muat ulang halaman ini.
            </div>
        <?php elseif ($errorMsg): ?>
            <div class="alert alert-danger">Gagal membaca data warehouse: <?= $e($errorMsg) ?></div>
        <?php else: ?>

            <!-- Filter (slice dan dice) -->
            <form method="GET" class="card-custom border-0 shadow-sm p-3 mb-4 filter-bar">
                <input type="hidden" name="tab" id="tabInput" value="<?= $e($tab) ?>">
                <div class="row g-2 align-items-end">
                    <div class="col-6 col-md-2">
                        <label for="fTahun" class="form-label">Tahun</label>
                        <select name="tahun" id="fTahun" class="form-select form-select-sm" onchange="this.form.submit()">
                            <option value="">Semua tahun</option>
                            <?php foreach ($tahunList as $v): ?><option value="<?= $e($v) ?>" <?= $filters['tahun'] === $v ? 'selected' : '' ?>><?= $e($v) ?></option><?php endforeach; ?>
                        </select>
                    </div>
                    <div class="col-6 col-md-2">
                        <label for="fKuartal" class="form-label">Kuartal</label>
                        <select name="kuartal" id="fKuartal" class="form-select form-select-sm" onchange="this.form.submit()">
                            <option value="">Semua kuartal</option>
                            <?php foreach ($kuartalList as $v): ?><option value="<?= $e($v) ?>" <?= $filters['kuartal'] === $v ? 'selected' : '' ?>><?= $e($v) ?></option><?php endforeach; ?>
                        </select>
                    </div>
                    <div class="col-12 col-md-3">
                        <label for="fDivisi" class="form-label">Divisi</label>
                        <select name="divisi" id="fDivisi" class="form-select form-select-sm" onchange="this.form.submit()">
                            <option value="">Semua divisi</option>
                            <?php foreach ($divisiList as $v): ?><option value="<?= $e($v) ?>" <?= $filters['divisi'] === $v ? 'selected' : '' ?>><?= $e($v) ?></option><?php endforeach; ?>
                        </select>
                    </div>
                    <div class="col-12 col-md-3">
                        <label for="fTipe" class="form-label">Tipe program</label>
                        <select name="tipe" id="fTipe" class="form-select form-select-sm" onchange="this.form.submit()">
                            <option value="">Semua tipe program</option>
                            <?php foreach ($tipeList as $v): ?><option value="<?= $e($v) ?>" <?= $filters['tipe'] === $v ? 'selected' : '' ?>><?= $e($v) ?></option><?php endforeach; ?>
                        </select>
                    </div>
                    <div class="col-12 col-md-2 text-md-end">
                        <?php if ($adaFilter): ?>
                            <a href="?tab=<?= $e($tab) ?>" class="btn btn-sm btn-outline-secondary w-100">Hapus filter</a>
                        <?php endif; ?>
                    </div>
                </div>
                <?php if ($labelFilter): ?>
                    <div class="small text-muted mt-2">Menampilkan data: <strong class="text-dark"><?= $e(implode(', ', $labelFilter)) ?></strong></div>
                <?php endif; ?>
            </form>

            <?php
            // Data bar proporsi untuk tiap tab
            $warnaTipe = ['Kerja' => ['#1e40af', '#fff'], 'Magang' => ['#3b82f6', '#fff'], 'Management Trainee' => ['#93c5fd', '#1e3a8a'], 'PKL' => ['#dbeafe', '#1e3a8a']];
            $tipeCount = array_fill_keys($tipeList, 0);
            foreach ($cube as $perTipe) foreach ($perTipe as $tp => $vals) $tipeCount[$tp] += array_sum($vals);
            $propTipe = [];
            foreach ($tipeCount as $tp => $n) $propTipe[] = [$tp, $n, $warnaTipe[$tp][0] ?? '#64748b', $warnaTipe[$tp][1] ?? '#fff'];

            $tier = ['100' => 0, '50' => 0, 'kurang' => 0];
            foreach ($best as $b) $tier[$b['persen_kecocokan'] >= 100 ? '100' : ($b['persen_kecocokan'] >= 50 ? '50' : 'kurang')]++;

            $warnaKategori = [['#1e40af', '#fff'], ['#0891b2', '#fff'], ['#16a34a', '#fff'], ['#ca8a04', '#fff'], ['#dc2626', '#fff'], ['#7c3aed', '#fff'], ['#db2777', '#fff'], ['#64748b', '#fff']];
            $propKategori = [];
            $i = 0;
            foreach ($kategori as $k => $n) { $propKategori[] = [$k, $n, $warnaKategori[$i % 8][0], $warnaKategori[$i % 8][1]]; $i++; }
            ?>

            <ul class="nav nav-tabs olap-tabs mb-0" role="tablist">
                <li class="nav-item"><button class="nav-link <?= $tab === 'lamaran' ? 'active' : '' ?>" id="tab-lamaran" data-bs-toggle="tab" data-bs-target="#pane-lamaran" type="button">Tren Lamaran</button></li>
                <li class="nav-item"><button class="nav-link <?= $tab === 'talent' ? 'active' : '' ?>" id="tab-talent" data-bs-toggle="tab" data-bs-target="#pane-talent" type="button">Talent Pool</button></li>
                <li class="nav-item"><button class="nav-link <?= $tab === 'keluhan' ? 'active' : '' ?>" id="tab-keluhan" data-bs-toggle="tab" data-bs-target="#pane-keluhan" type="button">Keluhan Pelamar</button></li>
                <li class="nav-item"><button class="nav-link <?= $tab === 'rekomendasi' ? 'active' : '' ?>" id="tab-rekomendasi" data-bs-toggle="tab" data-bs-target="#pane-rekomendasi" type="button">Rekomendasi Bukaan</button></li>
            </ul>

            <div class="tab-content card-custom border-0 shadow-sm p-4" style="border-top-left-radius:0;">

                <!-- ===================== TREN LAMARAN ===================== -->
                <div class="tab-pane <?= $tab === 'lamaran' ? 'show active' : '' ?>" id="pane-lamaran">
                    <h5 class="fw-bold mb-1">Tren Lamaran per Divisi</h5>
                    <p class="olap-intro">Lihat berapa lamaran yang masuk, berapa yang diterima, dan bagaimana perkembangannya dari kuartal ke kuartal serta dari tahun ke tahun.</p>
                    <dl class="olap-axes">
                        <div><dt>Sumbu X</dt><dd>Tipe program</dd></div>
                        <div><dt>Sumbu Y</dt><dd>Kuartal</dd></div>
                        <div><dt>Sumbu Z</dt><dd>Divisi</dd></div>
                        <div><dt>Yang dihitung</dt><dd>Jumlah lamaran dan jumlah diterima</dd></div>
                    </dl>

                    <div class="row g-3 mb-4">
                        <div class="col-lg-6"><?php renderPie('lamaran', 'pieDiterima', 'Lamaran yang diterima', 'lamaran', [['Diterima', $totalDiterima, '#1e40af', '#fff'], ['Tidak diterima', $totalLamaran - $totalDiterima, '#bfdbfe', '#1e3a8a']]); ?></div>
                        <div class="col-lg-6"><?php renderPie('lamaran', 'pieTipe', 'Lamaran menurut tipe program', 'lamaran', $propTipe); ?></div>
                    </div>

                    <div class="row g-4 mb-4">
                        <div class="col-12">
                            <?php olapHead('Jumlah lamaran tiap kuartal per divisi'); ?>
                            <div style="position:relative;height:340px"><canvas id="chartPeriode"></canvas></div>
                        </div>
                        <div class="col-12">
                            <?php olapHead('Perbandingan tahunan (jumlah lamaran)', true); ?>
                            <div style="position:relative;height:280px"><canvas id="chartTahunan"></canvas></div>
                            <div class="small text-muted mt-1">Grafik ini membandingkan semua tahun, jadi filter tahun dan kuartal tidak berlaku di sini.</div>
                        </div>
                    </div>

                    <?php olapHead('Lamaran dan penerimaan per divisi'); ?>
                    <div class="row g-4 mb-4">
                        <div class="col-lg-6">
                            <div style="position:relative;height:300px"><canvas id="chartDivisi"></canvas></div>
                        </div>
                        <div class="col-lg-6">
                            <div class="table-responsive">
                                <table class="table table-sm table-bordered pivot-table mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Divisi</th>
                                            <?php foreach ($tahunTampil as $y): ?><th>Lamaran <?= $e($y) ?></th><?php endforeach; ?>
                                            <th>Diterima</th>
                                            <th>Tingkat diterima</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    <?php foreach ($perDivisi as $dv => $v): ?>
                                        <tr>
                                            <td><?= $e($dv) ?></td>
                                            <?php foreach ($tahunTampil as $y): ?><td><?= $divTahunFilter[$dv][$y] ?? 0 ?></td><?php endforeach; ?>
                                            <td><?= $v['d'] ?></td>
                                            <td><?= formatPersen(persen($v['d'], $v['l'])) ?></td>
                                        </tr>
                                    <?php endforeach; ?>
                                    </tbody>
                                    <tfoot class="table-light fw-semibold">
                                        <tr>
                                            <td>Total</td>
                                            <?php foreach ($tahunTampil as $y): ?><td><?= array_sum(array_map(fn($k) => $perPeriode[$k]['l'], array_filter(array_keys($perPeriode), fn($k) => str_ends_with($k, " $y")))) ?></td><?php endforeach; ?>
                                            <td><?= $totalDiterima ?></td>
                                            <td><?= formatPersen(persen($totalDiterima, $totalLamaran)) ?></td>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                        </div>
                    </div>

                    <div class="d-flex justify-content-between align-items-baseline flex-wrap gap-2 mb-2">
                        <?php olapHead('Rincian lamaran per divisi, tipe program, dan kuartal', false, true, true); ?>
                        <div class="small text-muted">Baris Jumlah menggabungkan semua tipe program di divisi itu.</div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-sm table-bordered pivot-table cube-table align-middle mb-0">
                            <thead class="table-light">
                                <tr><th>Divisi</th><th class="text-start">Tipe program</th><?php foreach ($periodeLabels as $p): ?><th><?= $e($p) ?></th><?php endforeach; ?><th>Total</th></tr>
                            </thead>
                            <tbody>
                            <?php if (!$cube): ?>
                                <tr><td colspan="<?= count($periodeLabels) + 3 ?>" class="text-center text-muted">Tidak ada lamaran untuk filter ini.</td></tr>
                            <?php endif; ?>
                            <?php foreach ($cube as $dv => $perTipe): $first = true; $jumlah = array_fill_keys($periodeLabels, 0); ?>
                                <?php foreach ($perTipe as $tipe => $perKuartal): foreach ($perKuartal as $k => $v) $jumlah[$k] += $v; ?>
                                <tr>
                                    <?php if ($first): ?><td class="fw-semibold" rowspan="<?= count($perTipe) + 1 ?>"><?= $e($dv) ?></td><?php $first = false; endif; ?>
                                    <td class="text-start"><?= $e($tipe) ?></td>
                                    <?php foreach ($perKuartal as $v): ?><td><?= $v ?></td><?php endforeach; ?>
                                    <td><?= array_sum($perKuartal) ?></td>
                                </tr>
                                <?php endforeach; ?>
                                <tr class="subtotal">
                                    <td class="text-start">Jumlah</td>
                                    <?php foreach ($jumlah as $v): ?><td><?= $v ?></td><?php endforeach; ?>
                                    <td><?= array_sum($jumlah) ?></td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                            <?php if ($cube): ?>
                            <tfoot class="table-light fw-bold">
                                <tr>
                                    <td colspan="2">Total</td>
                                    <?php foreach ($perPeriode as $v): ?><td><?= $v['l'] ?></td><?php endforeach; ?>
                                    <td><?= $totalLamaran ?></td>
                                </tr>
                            </tfoot>
                            <?php endif; ?>
                        </table>
                    </div>
                </div>

                <!-- ===================== TALENT POOL ===================== -->
                <div class="tab-pane <?= $tab === 'talent' ? 'show active' : '' ?>" id="pane-talent">
                    <h5 class="fw-bold mb-1">Kecocokan Skill Talent Pool</h5>
                    <p class="olap-intro">Pelamar yang ditolak tetapi masih potensial disimpan di talent pool. Di sini terlihat siapa saja mereka dan lowongan kerja mana yang cocok untuk mereka, sebelum membuka rekrutmen baru.</p>
                    <dl class="olap-axes">
                        <div><dt>Sumbu X</dt><dd>Lowongan</dd></div>
                        <div><dt>Sumbu Y</dt><dd>Kandidat</dd></div>
                        <div><dt>Sumbu Z</dt><dd>Kuartal masuk talent pool</dd></div>
                        <div><dt>Yang dihitung</dt><dd>Persen kecocokan skill</dd></div>
                    </dl>

                    <div class="row g-3 mb-4">
                        <div class="col-lg-6"><?php renderPie('talent', 'pieDitolak', 'Pelamar yang ditolak', 'orang', [
                            ['Masuk talent pool', (int)$ditolak['masuk'], '#1e40af', '#fff'],
                            ['Tidak masuk talent pool', (int)$ditolak['ditolak'] - (int)$ditolak['masuk'], '#e2e8f0', '#334155'],
                        ], false); ?></div>
                        <div class="col-lg-6"><?php renderPie('talent', 'pieKandidat', 'Kandidat menurut kecocokan terbaiknya', 'kandidat', [
                            ['Cocok penuh (100%)', $tier['100'], '#15803d', '#fff'],
                            ['Cukup cocok (50 sampai 99%)', $tier['50'], '#4ade80', '#14532d'],
                            ['Kurang cocok (di bawah 50%)', $tier['kurang'], '#e2e8f0', '#334155'],
                        ], 'Lowongan kerja'); ?></div>
                    </div>

                    <?php if ($best): ?>
                    <?php olapHead('Kandidat talent pool dan potensinya', false, 'Lowongan kerja'); ?>
                    <div class="small text-muted mb-2">Sampai 3 lowongan kerja yang paling cocok untuk tiap kandidat, dengan kecocokan minimal 50%.</div>
                    <div class="table-responsive mb-4">
                        <table class="table table-sm table-hover align-middle mb-0" data-paginate="10">
                            <thead class="table-light">
                                <tr><th>Kandidat</th><th>Dulu ditolak di</th><th>Berpotensi ke</th><th class="text-end">Kecocokan</th></tr>
                            </thead>
                            <tbody>
                            <?php foreach ($best as $nama => $b):
                                $potensi = array_filter($matrix[$nama], fn($r) => $r['persen_kecocokan'] >= 50);
                                usort($potensi, fn($x, $y) => $y['persen_kecocokan'] <=> $x['persen_kecocokan']);
                                $potensi = array_slice($potensi, 0, 3); ?>
                                <tr>
                                    <td class="fw-semibold"><?= $e($nama) ?></td>
                                    <td class="small"><?= $e($asalTalent[$b['nik']] ?? '-') ?></td>
                                    <td class="small">
                                        <?php foreach ($potensi as $r): ?><div><?= $e($r['nama_job']) ?> <span class="text-muted">(<?= $e($r['nama_divisi']) ?>)</span></div><?php endforeach; ?>
                                        <?php if (!$potensi): ?><span class="text-muted">Belum ada lowongan yang cocok</span><?php endif; ?>
                                    </td>
                                    <td class="text-end small fw-semibold">
                                        <?php foreach ($potensi as $r): ?><div><?= formatPersen($r['persen_kecocokan']) ?></div><?php endforeach; ?>
                                        <?php if (!$potensi): ?>-<?php endif; ?>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>

                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-2">
                        <?php olapHead('Kecocokan setiap kandidat dengan semua lowongan', false, 'Lowongan kerja', true); ?>
                        <div class="small text-muted">Makin gelap warnanya, makin cocok</div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-bordered heat-table mb-0" data-paginate="10">
                            <thead class="table-light">
                                <tr>
                                    <th>Kandidat</th>
                                    <?php foreach ($jobs as $job => $info): ?><th class="job-col" title="Skill wajib: <?= $e($info['skill']) ?>"><?= $e($job) ?></th><?php endforeach; ?>
                                </tr>
                            </thead>
                            <tbody>
                            <?php foreach ($matrix as $nama => $row): ?>
                                <tr>
                                    <td class="fw-semibold"><?= $e($nama) ?></td>
                                    <?php foreach ($jobs as $job => $info): $p = isset($row[$job]) ? (float)$row[$job]['persen_kecocokan'] : 0; ?>
                                        <td style="<?= heatStyle($p) ?>"><?= formatPersen($p) ?></td>
                                    <?php endforeach; ?>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <p class="small text-muted mt-2 mb-0">Arahkan kursor ke nama lowongan untuk melihat skill yang dibutuhkan.</p>
                    <?php else: ?>
                    <div class="alert alert-light border small">Tidak ada kandidat talent pool untuk filter ini.</div>
                    <?php endif; ?>
                </div>

                <!-- ===================== KELUHAN ===================== -->
                <div class="tab-pane <?= $tab === 'keluhan' ? 'show active' : '' ?>" id="pane-keluhan">
                    <h5 class="fw-bold mb-1">Penyelesaian Keluhan Pelamar</h5>
                    <p class="olap-intro">Pantau keluhan dari pelamar: kategori apa yang paling sering muncul, topik apa yang dibahas, dan mana yang belum ditangani.</p>
                    <dl class="olap-axes">
                        <div><dt>Sumbu X</dt><dd>Kategori keluhan</dd></div>
                        <div><dt>Sumbu Y</dt><dd>Kuartal</dd></div>
                        <div><dt>Sumbu Z</dt><dd>Divisi</dd></div>
                        <div><dt>Yang dihitung</dt><dd>Keluhan selesai dan belum</dd></div>
                    </dl>
                    <?php if ($filters['tipe'] !== ''): ?>
                        <div class="small text-muted mb-3">Filter tipe program tidak berlaku untuk keluhan, karena keluhan tidak terikat ke satu lowongan.</div>
                    <?php endif; ?>

                    <?php if ($totalComplaint > 0): ?>
                    <div class="row g-3 mb-4">
                        <div class="col-lg-6"><?php renderPie('keluhan', 'pieStatus', 'Status keluhan', 'keluhan', [['Selesai', $totalSolved, '#1e40af', '#fff'], ['Belum selesai', $totalNotSolved, '#f59e0b', '#422006']], false); ?></div>
                        <div class="col-lg-6"><?php renderPie('keluhan', 'pieKategori', 'Keluhan menurut kategori', 'keluhan', $propKategori, false); ?></div>
                    </div>
                    <div class="small text-muted mb-3"><i class="bi bi-hand-index"></i> Klik bagian "Selesai" atau "Belum selesai" di pie Status keluhan untuk melihat daftarnya.</div>

                    <div class="drill-box mb-4" id="drillKeluhan" hidden>
                        <div class="d-flex justify-content-between align-items-center gap-2 mb-2">
                            <div class="fw-semibold" id="drillTitle"></div>
                            <button type="button" class="btn btn-sm btn-outline-secondary" id="drillClose">Tutup</button>
                        </div>
                        <div class="scope-row mb-2" id="drillKategori"></div>
                        <div class="table-responsive">
                            <table class="table table-sm table-hover align-middle mb-0">
                                <thead class="table-light"><tr><th>Tanggal</th><th>Pelamar</th><th>Kategori</th><th>Subjek</th><th>Divisi</th><th></th></tr></thead>
                                <tbody id="drillRows"></tbody>
                            </table>
                        </div>
                    </div>

                    <?php olapHead('Keluhan per divisi dan kategori', false, false); ?>
                    <div class="table-responsive mb-4">
                        <table class="table table-sm table-bordered pivot-table mb-0">
                            <thead class="table-light">
                                <tr><th>Divisi</th><?php foreach ($kategori as $k => $_): ?><th><?= $e($k) ?></th><?php endforeach; ?><th>Total</th></tr>
                            </thead>
                            <tbody>
                            <?php foreach ($pivot3 as $div => $cols): ?>
                                <tr>
                                    <td><?= $e($div) ?></td>
                                    <?php foreach ($kategori as $k => $_): ?><td><?= $cols[$k] ?? 0 ?></td><?php endforeach; ?>
                                    <td class="fw-semibold"><?= array_sum($cols) ?></td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                            <tfoot class="table-light fw-semibold">
                                <tr><td>Total</td><?php foreach ($kategori as $n): ?><td><?= $n ?></td><?php endforeach; ?><td><?= $totalComplaint ?></td></tr>
                            </tfoot>
                        </table>
                    </div>

                    <?php
                    $warnaTopik = [['#1e40af', '#fff'], ['#0891b2', '#fff'], ['#16a34a', '#fff'], ['#ca8a04', '#fff'], ['#dc2626', '#fff']];
                    $propTopik = $contohTopik = [];
                    $i = 0;
                    foreach ($topik5 as $nama => $t) {
                        $propTopik[] = [$nama, $t['jumlah'], $warnaTopik[$i][0], $warnaTopik[$i][1]];
                        $contohTopik[$nama] = implode('; ', array_slice(array_keys($t['contoh']), 0, 2));
                        $i++;
                    }
                    $sisaTopik = $totalComplaint - array_sum(array_column($topik5, 'jumlah'));
                    if ($sisaTopik > 0) $propTopik[] = ['Topik lainnya', $sisaTopik, '#cbd5e1', '#334155'];
                    ?>
                    <div class="mb-4"><?php renderPie('keluhan', 'pieTopik', 'Rangkuman isi keluhan: 5 topik teratas', 'keluhan', $propTopik, false, $contohTopik); ?></div>

                    <?php olapHead('Daftar keluhan (yang belum selesai di atas)', false, false); ?>
                    <div class="btn-group btn-group-sm mb-2" role="group" aria-label="Filter status keluhan" id="filterKeluhan">
                        <button type="button" class="btn btn-outline-primary active" data-status="">Semua (<?= $totalComplaint ?>)</button>
                        <button type="button" class="btn btn-outline-primary" data-status="belum">Belum selesai (<?= $totalNotSolved ?>)</button>
                        <button type="button" class="btn btn-outline-primary" data-status="selesai">Selesai (<?= $totalSolved ?>)</button>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-sm table-hover align-middle mb-0" id="daftarKeluhan" data-paginate="10">
                            <thead class="table-light">
                                <tr><th>Tanggal</th><th>Pelamar</th><th>Kategori</th><th>Subjek</th><th>Divisi</th><th>Status</th><th></th></tr>
                            </thead>
                            <tbody>
                            <?php foreach ($dw3Rows as $r): $d = $detailKeluhan[$r['id_complaint']] ?? null; ?>
                                <tr data-status="<?= $r['solved'] ? 'selesai' : 'belum' ?>">
                                    <td class="text-nowrap small"><?= $e(formatTanggalIndo($r['tanggal'])) ?></td>
                                    <td><?= $e($r['nama_pelamar']) ?></td>
                                    <td class="small"><?= $e($r['kategori'] ?? '-') ?></td>
                                    <td class="small"><?= $e($d['subject'] ?? '-') ?></td>
                                    <td class="small"><?= $e($r['nama_divisi']) ?></td>
                                    <td><?= $r['solved'] ? '<span class="badge bg-success">Selesai</span>' : '<span class="badge bg-warning text-dark">Belum selesai</span>' ?></td>
                                    <td class="text-end">
                                        <?php if ($d): ?><button type="button" class="btn btn-sm btn-outline-primary" data-complaint="<?= (int)$r['id_complaint'] ?>">Lihat</button><?php endif; ?>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <?php else: ?>
                    <div class="alert alert-light border small">Tidak ada keluhan untuk filter ini.</div>
                    <?php endif; ?>
                </div>

                <!-- ===================== REKOMENDASI BUKAAN ===================== -->
                <div class="tab-pane <?= $tab === 'rekomendasi' ? 'show active' : '' ?>" id="pane-rekomendasi">
                    <h5 class="fw-bold mb-1">Masukan untuk Bukaan Berikutnya</h5>
                    <p class="olap-intro">Saran per divisi berdasarkan evaluasi saat ini: jumlah peminat dan perubahannya dari tahun lalu, tingkat penerimaan, kandidat talent pool yang siap, dan keluhan yang belum selesai.</p>
                    <?php olapHead('Saran per divisi'); ?>

                    <div class="table-responsive mb-4">
                        <table class="table table-sm table-bordered align-middle mb-0 pivot-table">
                            <thead class="table-light">
                                <tr>
                                    <th>Divisi</th>
                                    <th>Lamaran</th>
                                    <th>Diterima</th>
                                    <th>Tingkat diterima</th>
                                    <?php if ($tahunSebelum): ?><th><?= $e($tahunSebelum) ?> ke <?= $e($tahunAkhir) ?></th><?php endif; ?>
                                    <th>Talent pool cocok</th>
                                    <th>Keluhan terbuka</th>
                                    <th class="text-start" style="min-width:320px">Saran</th>
                                </tr>
                            </thead>
                            <tbody>
                            <?php foreach ($rekomendasi as $dv => $r): ?>
                                <tr>
                                    <td class="fw-semibold"><?= $e($dv) ?></td>
                                    <td><?= $r['l'] ?></td>
                                    <td><?= $r['dt'] ?></td>
                                    <td><?= formatPersen($r['rate']) ?></td>
                                    <?php if ($tahunSebelum): ?><td class="text-nowrap"><?= $r['prev'] ?> &rarr; <?= $r['now'] ?><?php if ($r['growth'] !== null): ?> <span class="small <?= $r['growth'] >= 0 ? 'text-success' : 'text-danger' ?>">(<?= $r['growth'] >= 0 ? '+' : '-' ?><?= formatPersen(abs($r['growth'])) ?>)</span><?php endif; ?></td><?php endif; ?>
                                    <td><?= $r['nTalent'] ?></td>
                                    <td><?= $r['nOpen'] ?></td>
                                    <td class="text-start small"><ul class="saran-list"><?php foreach ($r['saran'] as $s): ?><li><?= $e($s) ?></li><?php endforeach; ?></ul></td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <div class="small text-muted mb-4">Kolom <?= $e($tahunSebelum ? "$tahunSebelum ke $tahunAkhir" : '') ?> membandingkan jumlah lamaran setahun penuh per divisi dan tidak terpengaruh filter tahun dan kuartal.</div>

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
                <div class="small text-muted mb-1"><span id="cmPelamar"></span>, <span id="cmKategori"></span>, divisi <span id="cmDivisi"></span></div>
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
                <?php if (hasRole('admin')): ?><a href="<?= BASE_URL ?>/admin/complaints.php" class="btn btn-sm btn-primary">Tanggapi di Keluhan Pelamar</a><?php endif; ?>
                <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">Tutup</button>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
    const yearColors = ['#93c5fd', '#1e40af', '#0f766e', '#f59e0b'];
    const fmtPct = v => v.toLocaleString('id-ID', { maximumFractionDigits: 1 }) + '%';

    // Persen di tiap potongan pie dan total di tengah donut
    const pieLabels = {
        id: 'pieLabels',
        afterDatasetsDraw(chart) {
            const { ctx } = chart;
            const ds = chart.data.datasets[0];
            const total = ds.data.reduce((a, b) => a + b, 0);
            if (!total) return;
            chart.getDatasetMeta(0).data.forEach((arc, i) => {
                const share = ds.data[i] / total * 100;
                if (share < 6) return;
                const pos = arc.tooltipPosition();
                ctx.save();
                ctx.fillStyle = ds.textColors[i];
                ctx.font = '700 12px "Plus Jakarta Sans", system-ui, sans-serif';
                ctx.textAlign = 'center';
                ctx.textBaseline = 'middle';
                ctx.fillText(fmtPct(share), pos.x, pos.y);
                ctx.restore();
            });
            const { left, right, top, bottom } = chart.chartArea;
            const cx = (left + right) / 2, cy = (top + bottom) / 2;
            ctx.save();
            ctx.textAlign = 'center';
            ctx.textBaseline = 'middle';
            ctx.fillStyle = '#0f172a';
            ctx.font = '700 22px "Plus Jakarta Sans", system-ui, sans-serif';
            ctx.fillText(String(total), cx, cy - 8);
            ctx.fillStyle = '#64748b';
            ctx.font = '500 11px "Plus Jakarta Sans", system-ui, sans-serif';
            ctx.fillText(chart.config.options.satuan, cx, cy + 12);
            ctx.restore();
        }
    };
    const pies = <?= $js((object)$pieCharts) ?>;
    function drawPies(tab) {
        (pies[tab] || []).forEach(p => {
            const total = p.data.reduce((a, b) => a + b, 0);
            const drill = p.id === 'pieStatus' && total > 0;
            new Chart(document.getElementById(p.id), {
                type: 'doughnut',
                data: {
                    labels: p.labels,
                    datasets: [{
                        data: total ? p.data : [1],
                        backgroundColor: total ? p.colors : ['#e2e8f0'],
                        textColors: p.text,
                        borderColor: '#ffffff', borderWidth: 3, hoverOffset: 8, borderRadius: 4
                    }]
                },
                options: {
                    satuan: p.satuan,
                    onClick: drill ? (ev, els) => { if (els.length) showDrill(els[0].index === 0); } : undefined,
                    onHover: drill ? (ev, els) => { ev.native.target.style.cursor = els.length ? 'pointer' : 'default'; } : undefined,
                    maintainAspectRatio: false, cutout: '52%', layout: { padding: 6 },
                    plugins: {
                        legend: { display: false },
                        tooltip: { enabled: total > 0, callbacks: { label: ctx => ' ' + ctx.label + ': ' + ctx.parsed + ' (' + fmtPct(ctx.parsed / total * 100) + ')' } }
                    }
                },
                plugins: [pieLabels]
            });
        });
    }

    const built = {};
    const charts = {
        lamaran: function () {
            const lineColors = ['#1e40af', '#0891b2', '#16a34a', '#ca8a04', '#dc2626', '#7c3aed', '#db2777'];
            new Chart(document.getElementById('chartPeriode'), {
                type: 'line',
                data: {
                    labels: <?= $js(array_keys($perPeriode)) ?>,
                    datasets: <?= $js(array_map(fn($dv) => ['label' => $dv, 'data' => array_map(fn($p) => array_sum(array_column($cube[$dv], $p)), array_keys($perPeriode))], array_keys($cube))) ?>
                        .map((d, i) => Object.assign(d, { borderColor: lineColors[i % lineColors.length], backgroundColor: lineColors[i % lineColors.length], tension: 0.25, pointRadius: 3 }))
                },
                options: { maintainAspectRatio: false, interaction: { mode: 'index', intersect: false }, plugins: { legend: { position: 'bottom', labels: { boxWidth: 12 } } }, scales: { y: { beginAtZero: true, ticks: { precision: 0 } } } }
            });
            new Chart(document.getElementById('chartTahunan'), {
                type: 'bar',
                data: {
                    labels: <?= $js($kuartalList) ?>,
                    datasets: <?= $js(array_map(fn($y) => ['label' => (string)$y, 'data' => array_values($tahunan[$y])], array_keys($tahunan))) ?>
                        .map((d, i) => Object.assign(d, { backgroundColor: yearColors[i % yearColors.length] }))
                },
                options: { maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } }, scales: { y: { beginAtZero: true, ticks: { stepSize: 2 } } } }
            });
            new Chart(document.getElementById('chartDivisi'), {
                type: 'bar',
                data: {
                    labels: <?= $js(array_keys($perDivisi)) ?>,
                    datasets: [
                        { label: 'Lamaran masuk', data: <?= $js(array_column(array_values($perDivisi), 'l')) ?>, backgroundColor: '#93c5fd' },
                        { label: 'Diterima', data: <?= $js(array_column(array_values($perDivisi), 'd')) ?>, backgroundColor: '#1e40af' }
                    ]
                },
                options: { indexAxis: 'y', maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } }, scales: { x: { beginAtZero: true, ticks: { stepSize: 2 } } } }
            });
        },
        talent: function () {},
        keluhan: function () {},
        rekomendasi: function () {}
    };

    function show(key) {
        if (!built[key]) { built[key] = true; drawPies(key); charts[key](); }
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

    const detail = <?= $js((object)$detailKeluhan) ?>;
    const rows = <?= $js((object)array_column($dw3Rows, null, 'id_complaint')) ?>;
    const statusLabel = { 'Submitted': 'Dikirim', 'In Review': 'Sedang ditinjau', 'Resolved': 'Diselesaikan', 'Closed': 'Ditutup' };
    const modalEl = document.getElementById('complaintModal');
    document.addEventListener('click', ev => {
            const btn = ev.target.closest('[data-complaint]');
            if (!btn) return;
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

    document.querySelectorAll('.pie-legend[data-for="pieStatus"] li').forEach(li => {
        li.addEventListener('click', () => showDrill(li.dataset.index === '0'));
    });
    const drillClose = document.getElementById('drillClose');
    if (drillClose) drillClose.addEventListener('click', () => { document.getElementById('drillKeluhan').hidden = true; });

    // Drill-down: daftar keluhan dari potongan pie status yang diklik
    function showDrill(selesai) {
        const list = Object.values(rows)
            .filter(r => (Number(r.solved) === 1) === selesai)
            .sort((a, b) => String(b.tanggal).localeCompare(String(a.tanggal)));
        const cell = (tr, text, cls) => { const td = tr.insertCell(); td.textContent = text; if (cls) td.className = cls; return td; };
        document.getElementById('drillTitle').textContent = 'Keluhan ' + (selesai ? 'yang sudah selesai' : 'yang belum selesai') + ' (' + list.length + ')';

        const perKategori = {};
        list.forEach(r => { perKategori[r.kategori] = (perKategori[r.kategori] || 0) + 1; });
        const chips = document.getElementById('drillKategori');
        chips.replaceChildren(...Object.entries(perKategori).sort((a, b) => b[1] - a[1]).map(([k, n]) => {
            const s = document.createElement('span');
            s.className = 'scope-chip';
            s.textContent = k + ': ' + n;
            return s;
        }));

        const body = document.getElementById('drillRows');
        body.replaceChildren();
        list.forEach(r => {
            const d = detail[r.id_complaint];
            const tr = body.insertRow();
            cell(tr, d ? d.created : r.tanggal, 'text-nowrap small');
            cell(tr, r.nama_pelamar);
            cell(tr, r.kategori || '-', 'small');
            cell(tr, d ? d.subject : '-', 'small');
            cell(tr, r.nama_divisi, 'small');
            const aksi = tr.insertCell();
            aksi.className = 'text-end';
            if (d) {
                const b = document.createElement('button');
                b.type = 'button';
                b.className = 'btn btn-sm btn-outline-primary';
                b.dataset.complaint = r.id_complaint;
                b.textContent = 'Lihat';
                aksi.appendChild(b);
            }
        });
        const table = body.closest('table');
        paginate(table, 10);
        const box = document.getElementById('drillKeluhan');
        box.hidden = false;
        box.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }

    // Tabel panjang ditampilkan per halaman
    function paginate(table, size, match = () => true) {
        const wrap = table.closest('.table-responsive');
        if (wrap.nextElementSibling && wrap.nextElementSibling.classList.contains('table-pager')) wrap.nextElementSibling.remove();
        const all = [...table.tBodies[0].rows];
        const trs = all.filter(match);
        const pages = Math.ceil(trs.length / size);
        all.forEach(tr => { tr.hidden = true; });
        trs.slice(0, size).forEach(tr => { tr.hidden = false; });
        if (pages <= 1) return;
        let page = 0;
        const bar = document.createElement('div');
        bar.className = 'table-pager';
        const info = document.createElement('span');
        const nav = document.createElement('div');
        nav.className = 'btn-group btn-group-sm';
        const button = (text, step) => {
            const b = document.createElement('button');
            b.type = 'button';
            b.className = 'btn btn-outline-primary';
            b.textContent = text;
            b.addEventListener('click', () => { page += step; draw(); });
            return b;
        };
        const prev = button('Sebelumnya', -1), next = button('Berikutnya', 1);
        function draw() {
            trs.forEach((tr, i) => { tr.hidden = i < page * size || i >= (page + 1) * size; });
            info.textContent = 'Halaman ' + (page + 1) + ' dari ' + pages + ' (' + (page * size + 1) + ' sampai ' + Math.min((page + 1) * size, trs.length) + ' dari ' + trs.length + ')';
            prev.disabled = page === 0;
            next.disabled = page === pages - 1;
        }
        nav.append(prev, next);
        bar.append(info, nav);
        wrap.after(bar);
        draw();
    }
    document.querySelectorAll('table[data-paginate]').forEach(t => paginate(t, Number(t.dataset.paginate)));

    document.querySelectorAll('#filterKeluhan button').forEach(btn => {
        btn.addEventListener('click', () => {
            btn.parentElement.querySelectorAll('button').forEach(b => b.classList.toggle('active', b === btn));
            const status = btn.dataset.status;
            paginate(document.getElementById('daftarKeluhan'), 10, tr => !status || tr.dataset.status === status);
        });
    });
});
</script>
<?php endif; ?>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
