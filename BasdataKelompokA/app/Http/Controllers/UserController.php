<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Helpers\SirekaHelper;

class UserController extends Controller
{
    private function getUserNik()
    {
        return session('user_nik');
    }

    public function dashboard()
    {
        $nik = $this->getUserNik();
        $user = DB::table('user_all')->where('nik', $nik)->first();

        // Metrics
        $totalApplied = DB::table('application')->where('nik', $nik)->count();
        $totalInterviews = DB::table('interview as i')
            ->join('application as a', 'i.id_application', '=', 'a.id_application')
            ->where('a.nik', $nik)
            ->count();
        $totalAccepted = DB::table('application')
            ->where('nik', $nik)
            ->where('current_status', 'Accepted')
            ->count();

        // Average match score
        $avgScore = DB::table('application')
            ->where('nik', $nik)
            ->avg('match_score') ?? 0;
        $avgScore = round($avgScore, 1);

        // Recent applications
        $recentApplications = DB::table('application as a')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->where('a.nik', $nik)
            ->select('a.*', 'j.nama_job', 'j.job_type', 'd.nama_divisi')
            ->orderBy('a.applied_at', 'desc')
            ->limit(5)
            ->get();

        // Upcoming interview
        $upcomingInterview = DB::table('interview as i')
            ->join('application as a', 'i.id_application', '=', 'a.id_application')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->leftJoin('interviewer as iv', 'i.id_interviewer', '=', 'iv.id_interviewer')
            ->where('a.nik', $nik)
            ->where('i.status', 'Scheduled')
            ->select('i.*', 'j.nama_job', 'iv.nama_interviewer')
            ->orderBy('i.interview_date', 'asc')
            ->first();

        // Recommended jobs
        $recommendedJobs = DB::table('job as j')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->where('j.status', 'Open')
            ->select('j.*', 'd.nama_divisi')
            ->orderBy('j.created_at', 'desc')
            ->limit(4)
            ->get();

        return view('user.dashboard', compact(
            'user', 'totalApplied', 'totalInterviews', 'totalAccepted', 'avgScore',
            'recentApplications', 'upcomingInterview', 'recommendedJobs'
        ));
    }

    public function profile()
    {
        $nik = $this->getUserNik();
        $user = DB::table('user_all')->where('nik', $nik)->first();

        $userSkills = DB::table('user_skill as us')
            ->join('skill as s', 'us.id_skill', '=', 's.id_skill')
            ->where('us.nik', $nik)
            ->select('us.*', 's.nama_skill', 's.category')
            ->orderBy('s.nama_skill', 'asc')
            ->get();

        $allSkills = DB::table('skill')->orderBy('nama_skill', 'asc')->get();

        return view('user.profile', compact('user', 'userSkills', 'allSkills'));
    }

    public function updateProfile(Request $request)
    {
        $nik = $this->getUserNik();

        $request->validate([
            'nama' => 'required|string|max:150',
            'no_telepon' => 'required|string|max:30',
            'tanggal_lahir' => 'required|date',
            'pendidikan_terakhir' => 'required|string|max:50',
            'tahun_lulus' => 'required|integer',
            'alamat' => 'required|string',
            'profile_photo' => 'nullable|image|mimes:jpeg,png,jpg|max:2048',
        ]);

        $updateData = [
            'nama' => $request->nama,
            'no_telepon' => $request->no_telepon,
            'tanggal_lahir' => $request->tanggal_lahir,
            'pendidikan_terakhir' => $request->pendidikan_terakhir,
            'tahun_lulus' => $request->tahun_lulus,
            'alamat' => $request->alamat,
            'updated_at' => now(),
        ];

        // Handle profile photo
        if ($request->hasFile('profile_photo')) {
            $file = $request->file('profile_photo');
            $filename = 'photo_' . $nik . '_' . time() . '.' . $file->getClientOriginalExtension();
            $file->move(public_path('uploads/profiles'), $filename);
            $updateData['profile_photo'] = 'uploads/profiles/' . $filename;
        }

        // Handle password change if filled
        if (!empty($request->new_password)) {
            $request->validate([
                'new_password' => 'min:6|confirmed',
            ]);
            $updateData['password'] = password_hash($request->new_password, PASSWORD_BCRYPT);
        }

        DB::table('user_all')->where('nik', $nik)->update($updateData);

        // Refresh user in session
        $updatedUser = DB::table('user_all')->where('nik', $nik)->first();
        session([
            'user_name' => $updatedUser->nama,
            'user' => (array)$updatedUser
        ]);

        return back()->with('success', 'Profil Anda berhasil diperbarui!');
    }

    public function addSkill(Request $request)
    {
        $nik = $this->getUserNik();
        $request->validate([
            'id_skill' => 'required|integer',
            'level' => 'required|in:Beginner,Intermediate,Advanced,Expert',
        ]);

        $exists = DB::table('user_skill')
            ->where('nik', $nik)
            ->where('id_skill', $request->id_skill)
            ->exists();

        if ($exists) {
            DB::table('user_skill')
                ->where('nik', $nik)
                ->where('id_skill', $request->id_skill)
                ->update(['level' => $request->level]);
            return back()->with('success', 'Tingkat kemahiran keahlian berhasil diperbarui.');
        }

        DB::table('user_skill')->insert([
            'nik' => $nik,
            'id_skill' => $request->id_skill,
            'level' => $request->level,
        ]);

        return back()->with('success', 'Keahlian berhasil ditambahkan ke profil Anda.');
    }

    public function deleteSkill($id_skill)
    {
        $nik = $this->getUserNik();
        DB::table('user_skill')
            ->where('nik', $nik)
            ->where('id_skill', $id_skill)
            ->delete();

        return back()->with('success', 'Keahlian berhasil dihapus dari profil.');
    }

    public function jobs(Request $request)
    {
        $nik = $this->getUserNik();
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
                  ->orWhere('j.deskripsi', 'like', "%{$keyword}%");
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

        // Get applied job IDs
        $appliedJobIds = DB::table('application')
            ->where('nik', $nik)
            ->pluck('id_job')
            ->toArray();

        return view('user.jobs', compact('jobs', 'divisions', 'appliedJobIds', 'keyword', 'divisionId', 'jobType', 'nik'));
    }

    public function apply($id)
    {
        $nik = $this->getUserNik();
        $job = DB::table('job as j')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->where('j.id_job', $id)
            ->select('j.*', 'd.nama_divisi')
            ->first();

        if (!$job) {
            abort(404, 'Lowongan tidak ditemukan.');
        }

        $existing = DB::table('application')
            ->where('id_job', $id)
            ->where('nik', $nik)
            ->first();

        if ($existing) {
            return redirect()->route('user.tracking', $existing->id_application)
                ->with('info', 'Anda sudah pernah mendaftar pada lowongan ini.');
        }

        $user = DB::table('user_all')->where('nik', $nik)->first();
        $skillsDetail = SirekaHelper::getJobSkillsDetail($nik, $id);

        return view('user.apply', compact('job', 'user', 'skillsDetail'));
    }

    public function processApply(Request $request, $id)
    {
        $nik = $this->getUserNik();

        $request->validate([
            'cv_file' => 'required|file|mimes:pdf,doc,docx|max:5120',
            'cover_letter' => 'nullable|string',
        ], [
            'cv_file.required' => 'File CV / Resume wajib diunggah.',
            'cv_file.mimes' => 'Format file CV harus bertipe PDF, DOC, atau DOCX.',
            'cv_file.max' => 'Ukuran file CV maksimal 5MB.',
        ]);

        $existing = DB::table('application')
            ->where('id_job', $id)
            ->where('nik', $nik)
            ->first();

        if ($existing) {
            return redirect()->route('user.tracking', $existing->id_application)
                ->with('info', 'Anda sudah terdaftar pada lowongan ini.');
        }

        // Upload CV
        $file = $request->file('cv_file');
        $filename = 'cv_' . $nik . '_' . time() . '.' . $file->getClientOriginalExtension();
        $file->move(public_path('uploads/cv'), $filename);
        $cvPath = 'uploads/cv/' . $filename;

        // Calculate score
        $matchScore = SirekaHelper::calculateMatchScore($nik, $id);

        // Insert application
        $appId = DB::table('application')->insertGetId([
            'nik' => $nik,
            'id_job' => $id,
            'applied_at' => now(),
            'current_status' => 'Applied',
            'resume_file' => $cvPath,
            'cover_letter' => $request->cover_letter ?? '',
            'match_score' => $matchScore,
        ]);

        // Record history
        SirekaHelper::recordStageHistory(
            $appId,
            'Applied',
            'Submitted',
            'Berkas lamaran dan CV berhasil didaftarkan oleh kandidat.',
            $nik
        );

        return redirect()->route('user.tracking', $appId)
            ->with('success', 'Lamaran Anda berhasil dikirim! Silakan pantau tahapan seleksi secara berkala.');
    }

    public function applications()
    {
        $nik = $this->getUserNik();
        $applications = DB::table('application as a')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->where('a.nik', $nik)
            ->select('a.*', 'j.nama_job', 'j.job_type', 'j.location', 'd.nama_divisi')
            ->orderBy('a.applied_at', 'desc')
            ->get();

        return view('user.applications', compact('applications'));
    }

    public function tracking($id)
    {
        $nik = $this->getUserNik();
        $application = DB::table('application as a')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->join('company as c', 'd.id_company', '=', 'c.id_company')
            ->where('a.id_application', $id)
            ->where('a.nik', $nik)
            ->select('a.*', 'j.nama_job', 'j.job_type', 'j.location', 'd.nama_divisi', 'c.nama_company')
            ->first();

        if (!$application) {
            abort(404, 'Lamaran tidak ditemukan.');
        }

        $stages = DB::table('candidate_stage_history')
            ->where('id_application', $id)
            ->orderBy('changed_at', 'asc')
            ->get();

        $interview = DB::table('interview as i')
            ->leftJoin('interviewer as iv', 'i.id_interviewer', '=', 'iv.id_interviewer')
            ->where('i.id_application', $id)
            ->select('i.*', 'iv.nama_interviewer', 'iv.email as interviewer_email')
            ->first();

        $loa = DB::table('loa')->where('id_application', $id)->first();

        return view('user.tracking', compact('application', 'stages', 'interview', 'loa'));
    }

    public function interview()
    {
        $nik = $this->getUserNik();
        $interviews = DB::table('interview as i')
            ->join('application as a', 'i.id_application', '=', 'a.id_application')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->leftJoin('interviewer as iv', 'i.id_interviewer', '=', 'iv.id_interviewer')
            ->where('a.nik', $nik)
            ->select('i.*', 'j.nama_job', 'a.current_status', 'iv.nama_interviewer', 'iv.email as interviewer_email')
            ->orderBy('i.interview_date', 'desc')
            ->get();

        return view('user.interview', compact('interviews'));
    }

    public function loa(Request $request)
    {
        $nik = $this->getUserNik();
        $appId = $request->query('app_id', 0);

        $query = DB::table('loa as l')
            ->join('application as a', 'l.id_application', '=', 'a.id_application')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->join('company as c', 'd.id_company', '=', 'c.id_company')
            ->join('user_all as u', 'a.nik', '=', 'u.nik')
            ->where('a.nik', $nik)
            ->select(
                'l.*', 'a.applied_at', 'a.current_status',
                'j.nama_job', 'j.job_type', 'j.location',
                'c.nama_company', 'c.alamat as alamat_company', 'c.email_corporate', 'c.no_telepon as telp_company', 'c.industri',
                'u.nama as nama_kandidat', 'u.nik', 'u.email as email_kandidat', 'u.no_telepon as telp_kandidat', 'u.alamat as alamat_kandidat'
            );

        if ($appId > 0) {
            $query->where('l.id_application', $appId);
        } else {
            $query->orderBy('l.issue_date', 'desc');
        }

        $loa = $query->first();

        return view('user.loa', compact('loa'));
    }

    public function complaint()
    {
        $nik = $this->getUserNik();
        $complaints = DB::table('complaint')
            ->where('nik', $nik)
            ->orderBy('created_at', 'desc')
            ->get();

        return view('user.complaint', compact('complaints'));
    }

    public function submitComplaint(Request $request)
    {
        $nik = $this->getUserNik();
        $user = DB::table('user_all')->where('nik', $nik)->first();

        $request->validate([
            'pesan' => 'required|string',
            'kategori' => 'nullable|string',
        ]);

        DB::table('complaint')->insert([
            'nik' => $nik,
            'nama_pengirim' => $user->nama ?? 'User',
            'email_pengirim' => $user->email ?? '',
            'kategori' => $request->kategori ?? 'Umum',
            'pesan' => $request->pesan,
            'status' => 'Pending',
            'created_at' => now(),
        ]);

        return back()->with('success', 'Tiket keluhan berhasil dikirimkan. Tim HR akan meninjau secepatnya.');
    }

    public function feedback()
    {
        $nik = $this->getUserNik();
        $feedbacks = DB::table('feedback')
            ->where('nik', $nik)
            ->orderBy('submitted_at', 'desc')
            ->get();

        return view('user.feedback', compact('feedbacks'));
    }

    public function submitFeedback(Request $request)
    {
        $nik = $this->getUserNik();
        $request->validate([
            'rating' => 'required|integer|min:1|max:5',
            'komentar' => 'required|string',
        ]);

        DB::table('feedback')->insert([
            'nik' => $nik,
            'rating' => $request->rating,
            'komentar' => $request->komentar,
            'submitted_at' => now(),
        ]);

        return back()->with('success', 'Terima kasih! Ulasan dan feedback Anda sangat berharga bagi kami.');
    }
}
