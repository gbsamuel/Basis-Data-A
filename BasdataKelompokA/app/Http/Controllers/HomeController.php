<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Helpers\SirekaHelper;

class HomeController extends Controller
{
    public function index()
    {
        $company = DB::table('company')->where('id_company', 1)->first();
        $companyName = $company->nama_company ?? 'PT Solusi Teknologi Nusantara';

        $featuredJobs = DB::table('job as j')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->join('company as c', 'd.id_company', '=', 'c.id_company')
            ->where('j.status', 'Open')
            ->select('j.*', 'd.nama_divisi', 'c.nama_company', DB::raw('(SELECT COUNT(*) FROM application a WHERE a.id_job = j.id_job) as total_applicants'))
            ->orderBy('j.created_at', 'desc')
            ->limit(6)
            ->get();

        $userNik = session('user_nik');

        return view('home', compact('company', 'companyName', 'featuredJobs', 'userNik'));
    }

    public function about()
    {
        $company = DB::table('company')->where('id_company', 1)->first();
        $totalJobs = DB::table('job')->where('status', 'Open')->count();
        $totalApplicants = DB::table('application')->count();
        $totalDivisions = DB::table('division')->count();

        return view('about', compact('company', 'totalJobs', 'totalApplicants', 'totalDivisions'));
    }

    public function jobs(Request $request)
    {
        $keyword = $request->query('q', '');
        $divisionId = $request->query('division', '');
        $jobType = $request->query('type', '');

        $query = DB::table('job as j')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->where('j.status', 'Open')
            ->select('j.*', 'd.nama_divisi', DB::raw('(SELECT COUNT(*) FROM application a WHERE a.id_job = j.id_job) as total_applicants'));

        if (!empty($keyword)) {
            $query->where(function ($q) use ($keyword) {
                $q->where('j.nama_job', 'like', "%{$keyword}%")
                  ->orWhere('j.deskripsi', 'like', "%{$keyword}%")
                  ->orWhere('j.persyaratan', 'like', "%{$keyword}%");
            });
        }

        if (!empty($divisionId)) {
            $query->where('j.id_division', $divisionId);
        }

        if (!empty($jobType)) {
            $query->where('j.job_type', $jobType);
        }

        $jobs = $query->orderBy('j.created_at', 'desc')->get();
        $divisions = DB::table('division')->orderBy('nama_divisi', 'asc')->get();
        $userNik = session('user_nik');

        return view('jobs', compact('jobs', 'divisions', 'keyword', 'divisionId', 'jobType', 'userNik'));
    }

    public function jobDetail($id)
    {
        $job = DB::table('job as j')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->join('company as c', 'd.id_company', '=', 'c.id_company')
            ->where('j.id_job', $id)
            ->select('j.*', 'd.nama_divisi', 'c.nama_company', 'c.alamat as company_alamat', 'c.email_corporate', 'c.no_telepon as company_phone')
            ->first();

        if (!$job) {
            abort(404, 'Lowongan pekerjaan tidak ditemukan.');
        }

        $userNik = session('user_nik');
        $skillsDetail = SirekaHelper::getJobSkillsDetail($userNik, $id);

        $hasApplied = false;
        $existingApplication = null;
        if ($userNik) {
            $existingApplication = DB::table('application')
                ->where('id_job', $id)
                ->where('nik', $userNik)
                ->first();
            $hasApplied = !empty($existingApplication);
        }

        return view('job_detail', compact('job', 'skillsDetail', 'hasApplied', 'existingApplication'));
    }

    public function helpdesk()
    {
        $company = DB::table('company')->where('id_company', 1)->first();
        return view('helpdesk', compact('company'));
    }

    public function submitComplaint(Request $request)
    {
        $request->validate([
            'nama' => 'required|string|max:150',
            'email' => 'required|email|max:100',
            'pesan' => 'required|string',
        ]);

        $userNik = session('user_nik') ?: null;

        DB::table('complaint')->insert([
            'nik' => $userNik,
            'nama_pengirim' => $request->nama,
            'email_pengirim' => $request->email,
            'kategori' => $request->kategori ?? 'Umum',
            'pesan' => $request->pesan,
            'status' => 'Pending',
            'created_at' => now(),
        ]);

        return back()->with('success', 'Pesan / pengaduan Anda berhasil dikirim ke Helpdesk HR. Tim kami akan segera menindaklanjuti.');
    }
}
