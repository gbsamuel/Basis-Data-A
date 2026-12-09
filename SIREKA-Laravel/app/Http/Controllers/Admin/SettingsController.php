<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\DB;

/**
 * admin/settings.php (khusus admin)
 * Menampilkan profil perusahaan dan pengaturan sistem dari config/sireka.php.
 */
class SettingsController extends Controller
{
    public function index()
    {
        $company = getCompanyProfile();

        return view('admin.settings', [
            'pageTitle' => 'Pengaturan Sistem - SIREKA Admin',
            'activeSidebar' => 'settings',
            'profil' => [
                'Nama Perusahaan' => $company['nama_company'],
                'Sektor Industri' => $company['industri'],
                'Email Resmi Rekrutmen' => $company['email_corporate'],
                'Nomor Telepon Kantor' => $company['no_telepon'],
                'Alamat Kantor Pusat' => $company['alamat'],
                'Deskripsi Perusahaan' => $company['deskripsi'],
            ],
            'settings' => [
                'Nama Sistem / Platform' => getSetting('platform_name'),
                'Nomor WhatsApp Helpdesk' => getSetting('helpdesk_whatsapp'),
                'Email Dukungan' => getSetting('helpdesk_email'),
                'Pejabat Pengesah LoA' => getSetting('loa_authorized_signer'),
            ],
            'totalDivisi' => DB::scalar('SELECT COUNT(*) FROM division'),
            'totalJobs' => DB::scalar('SELECT COUNT(*) FROM job'),
            'totalAkun' => DB::scalar('SELECT COUNT(*) FROM user_all'),
        ]);
    }
}
