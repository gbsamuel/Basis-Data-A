<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Helpers\SirekaHelper;

class AdminController extends Controller
{
    private function getAdminNik()
    {
        return session('user_nik');
    }

    public function dashboard()
    {
        $totalJobs = DB::table('job')->where('status', 'Open')->count();
        $totalApplicants = DB::table('application')->count();
        $totalInterviews = DB::table('interview')->count();
        $totalAccepted = DB::table('application')->where('current_status', 'Accepted')->count();
        $totalTalentPool = DB::table('talent_pool')->count();

        // Application status breakdown
        $statusCounts = DB::table('application')
            ->select('current_status', DB::raw('count(*) as total'))
            ->groupBy('current_status')
            ->pluck('total', 'current_status')
            ->toArray();

        // Recent applications
        $recentApplications = DB::table('application as a')
            ->join('user_all as u', 'a.nik', '=', 'u.nik')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->select('a.*', 'u.nama as candidate_name', 'u.email as candidate_email', 'j.nama_job', 'd.nama_divisi')
            ->orderBy('a.applied_at', 'desc')
            ->limit(7)
            ->get();

        // Recent complaints
        $recentComplaints = DB::table('complaint')
            ->orderBy('created_at', 'desc')
            ->limit(5)
            ->get();

        return view('admin.dashboard', compact(
            'totalJobs', 'totalApplicants', 'totalInterviews', 'totalAccepted', 'totalTalentPool',
            'statusCounts', 'recentApplications', 'recentComplaints'
        ));
    }

    public function jobs(Request $request)
    {
        $keyword = $request->query('q', '');
        $divisionId = $request->query('division', '');
        $status = $request->query('status', '');

        $query = DB::table('job as j')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->select('j.*', 'd.nama_divisi', DB::raw('(SELECT COUNT(*) FROM application a WHERE a.id_job = j.id_job) as total_applicants'));

        if (!empty($keyword)) {
            $query->where('j.nama_job', 'like', "%{$keyword}%");
        }
        if (!empty($divisionId)) {
            $query->where('j.id_division', $divisionId);
        }
        if (!empty($status)) {
            $query->where('j.status', $status);
        }

        $jobs = $query->orderBy('j.created_at', 'desc')->get();
        $divisions = DB::table('division')->orderBy('nama_divisi', 'asc')->get();
        $skills = DB::table('skill')->orderBy('nama_skill', 'asc')->get();

        return view('admin.jobs', compact('jobs', 'divisions', 'skills', 'keyword', 'divisionId', 'status'));
    }

    public function storeJob(Request $request)
    {
        $request->validate([
            'nama_job' => 'required|string|max:150',
            'id_division' => 'required|integer',
            'job_type' => 'required|string',
            'location' => 'required|string|max:100',
            'deskripsi' => 'required|string',
            'persyaratan' => 'required|string',
            'status' => 'required|in:Open,Closed',
            'deadline' => 'required|date',
        ]);

        $jobId = DB::table('job')->insertGetId([
            'nama_job' => $request->nama_job,
            'id_division' => $request->id_division,
            'job_type' => $request->job_type,
            'location' => $request->location,
            'salary_min' => $request->salary_min ?: null,
            'salary_max' => $request->salary_max ?: null,
            'deskripsi' => $request->deskripsi,
            'persyaratan' => $request->persyaratan,
            'status' => $request->status,
            'deadline' => $request->deadline,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        // Save required skills
        if ($request->has('skills') && is_array($request->skills)) {
            foreach ($request->skills as $skillId) {
                DB::table('job_skill')->insert([
                    'id_job' => $jobId,
                    'id_skill' => (int)$skillId,
                    'is_required' => 1,
                ]);
            }
        }

        return back()->with('success', 'Lowongan pekerjaan baru berhasil ditambahkan.');
    }

    public function updateJob(Request $request, $id)
    {
        $request->validate([
            'nama_job' => 'required|string|max:150',
            'id_division' => 'required|integer',
            'job_type' => 'required|string',
            'location' => 'required|string|max:100',
            'deskripsi' => 'required|string',
            'persyaratan' => 'required|string',
            'status' => 'required|in:Open,Closed',
            'deadline' => 'required|date',
        ]);

        DB::table('job')->where('id_job', $id)->update([
            'nama_job' => $request->nama_job,
            'id_division' => $request->id_division,
            'job_type' => $request->job_type,
            'location' => $request->location,
            'salary_min' => $request->salary_min ?: null,
            'salary_max' => $request->salary_max ?: null,
            'deskripsi' => $request->deskripsi,
            'persyaratan' => $request->persyaratan,
            'status' => $request->status,
            'deadline' => $request->deadline,
            'updated_at' => now(),
        ]);

        // Update skills
        DB::table('job_skill')->where('id_job', $id)->delete();
        if ($request->has('skills') && is_array($request->skills)) {
            foreach ($request->skills as $skillId) {
                DB::table('job_skill')->insert([
                    'id_job' => $id,
                    'id_skill' => (int)$skillId,
                    'is_required' => 1,
                ]);
            }
        }

        return back()->with('success', 'Data lowongan berhasil diperbarui.');
    }

    public function deleteJob($id)
    {
        DB::table('job')->where('id_job', $id)->delete();
        return back()->with('success', 'Lowongan berhasil dihapus dari sistem.');
    }

    public function divisions()
    {
        $divisions = DB::table('division as d')
            ->join('company as c', 'd.id_company', '=', 'c.id_company')
            ->select('d.*', 'c.nama_company', DB::raw('(SELECT COUNT(*) FROM job j WHERE j.id_division = d.id_division) as total_jobs'))
            ->orderBy('d.nama_divisi', 'asc')
            ->get();

        $companies = DB::table('company')->get();

        return view('admin.divisions', compact('divisions', 'companies'));
    }

    public function storeDivision(Request $request)
    {
        $request->validate([
            'nama_divisi' => 'required|string|max:100',
            'id_company' => 'required|integer',
            'deskripsi' => 'nullable|string',
        ]);

        DB::table('division')->insert([
            'nama_divisi' => $request->nama_divisi,
            'id_company' => $request->id_company,
            'deskripsi' => $request->deskripsi,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        return back()->with('success', 'Divisi baru berhasil ditambahkan.');
    }

    public function updateDivision(Request $request, $id)
    {
        $request->validate([
            'nama_divisi' => 'required|string|max:100',
            'id_company' => 'required|integer',
            'deskripsi' => 'nullable|string',
        ]);

        DB::table('division')->where('id_division', $id)->update([
            'nama_divisi' => $request->nama_divisi,
            'id_company' => $request->id_company,
            'deskripsi' => $request->deskripsi,
            'updated_at' => now(),
        ]);

        return back()->with('success', 'Divisi berhasil diperbarui.');
    }

    public function deleteDivision($id)
    {
        $hasJobs = DB::table('job')->where('id_division', $id)->exists();
        if ($hasJobs) {
            return back()->with('danger', 'Divisi tidak dapat dihapus karena masih memiliki relasi ke lowongan pekerjaan.');
        }

        DB::table('division')->where('id_division', $id)->delete();
        return back()->with('success', 'Divisi berhasil dihapus.');
    }

    public function skills()
    {
        $skills = DB::table('skill')
            ->select('skill.*', DB::raw('(SELECT COUNT(*) FROM user_skill us WHERE us.id_skill = skill.id_skill) as user_count'), DB::raw('(SELECT COUNT(*) FROM job_skill js WHERE js.id_skill = skill.id_skill) as job_count'))
            ->orderBy('category', 'asc')
            ->orderBy('nama_skill', 'asc')
            ->get();

        return view('admin.skills', compact('skills'));
    }

    public function storeSkill(Request $request)
    {
        $request->validate([
            'nama_skill' => 'required|string|max:100|unique:skill,nama_skill',
            'category' => 'required|string|max:50',
            'deskripsi' => 'nullable|string',
        ]);

        DB::table('skill')->insert([
            'nama_skill' => $request->nama_skill,
            'category' => $request->category,
            'deskripsi' => $request->deskripsi,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        return back()->with('success', 'Master keahlian berhasil ditambahkan.');
    }

    public function updateSkill(Request $request, $id)
    {
        $request->validate([
            'nama_skill' => 'required|string|max:100|unique:skill,nama_skill,' . $id . ',id_skill',
            'category' => 'required|string|max:50',
            'deskripsi' => 'nullable|string',
        ]);

        DB::table('skill')->where('id_skill', $id)->update([
            'nama_skill' => $request->nama_skill,
            'category' => $request->category,
            'deskripsi' => $request->deskripsi,
            'updated_at' => now(),
        ]);

        return back()->with('success', 'Keahlian berhasil diperbarui.');
    }

    public function deleteSkill($id)
    {
        DB::table('skill')->where('id_skill', $id)->delete();
        return back()->with('success', 'Keahlian berhasil dihapus.');
    }

    public function applications(Request $request)
    {
        $jobId = $request->query('job', '');
        $status = $request->query('status', '');
        $keyword = $request->query('q', '');

        $query = DB::table('application as a')
            ->join('user_all as u', 'a.nik', '=', 'u.nik')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->select('a.*', 'u.nama as candidate_name', 'u.email as candidate_email', 'u.no_telepon', 'j.nama_job', 'd.nama_divisi');

        if (!empty($jobId)) {
            $query->where('a.id_job', $jobId);
        }
        if (!empty($status)) {
            $query->where('a.current_status', $status);
        }
        if (!empty($keyword)) {
            $query->where(function ($q) use ($keyword) {
                $q->where('u.nama', 'like', "%{$keyword}%")
                  ->orWhere('u.email', 'like', "%{$keyword}%")
                  ->orWhere('u.nik', 'like', "%{$keyword}%");
            });
        }

        $applications = $query->orderBy('a.applied_at', 'desc')->get();
        $jobs = DB::table('job')->orderBy('nama_job', 'asc')->get();

        return view('admin.applications', compact('applications', 'jobs', 'jobId', 'status', 'keyword'));
    }

    public function applicationDetail($id)
    {
        $application = DB::table('application as a')
            ->join('user_all as u', 'a.nik', '=', 'u.nik')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->join('company as c', 'd.id_company', '=', 'c.id_company')
            ->where('a.id_application', $id)
            ->select(
                'a.*',
                'u.nama as candidate_name', 'u.email as candidate_email', 'u.no_telepon', 'u.tanggal_lahir', 'u.pendidikan_terakhir', 'u.tahun_lulus', 'u.alamat as candidate_address', 'u.profile_photo',
                'j.nama_job', 'j.job_type', 'j.location', 'j.salary_min', 'j.salary_max', 'j.deskripsi as job_desc',
                'd.nama_divisi', 'c.nama_company', 'c.id_company'
            )
            ->first();

        if (!$application) {
            abort(404, 'Data lamaran tidak ditemukan.');
        }

        $skillsDetail = SirekaHelper::getJobSkillsDetail($application->nik, $application->id_job);

        $stages = DB::table('candidate_stage_history')
            ->where('id_application', $id)
            ->orderBy('changed_at', 'asc')
            ->get();

        $interviewers = DB::table('interviewer')->orderBy('nama_interviewer', 'asc')->get();
        $interview = DB::table('interview')->where('id_application', $id)->first();
        $loa = DB::table('loa')->where('id_application', $id)->first();
        $inTalentPool = DB::table('talent_pool')->where('id_application', $id)->exists();

        return view('admin.application_detail', compact(
            'application', 'skillsDetail', 'stages', 'interviewers', 'interview', 'loa', 'inTalentPool'
        ));
    }

    public function updateStage(Request $request, $id)
    {
        $request->validate([
            'stage' => 'required|string',
            'notes' => 'nullable|string',
        ]);

        $stage = $request->stage;
        $notes = $request->notes ?? "Status diperbarui menjadi {$stage}.";
        $adminNik = $this->getAdminNik();

        DB::table('application')->where('id_application', $id)->update([
            'current_status' => $stage,
        ]);

        SirekaHelper::recordStageHistory($id, $stage, 'Updated', $notes, $adminNik);

        return back()->with('success', "Tahapan lamaran berhasil diubah ke: {$stage}.");
    }

    public function scheduleInterview(Request $request, $id)
    {
        $request->validate([
            'id_interviewer' => 'required|integer',
            'interview_date' => 'required|date',
            'location_or_link' => 'required|string',
            'notes' => 'nullable|string',
        ]);

        $adminNik = $this->getAdminNik();

        $existing = DB::table('interview')->where('id_application', $id)->first();
        if ($existing) {
            DB::table('interview')->where('id_application', $id)->update([
                'id_interviewer' => $request->id_interviewer,
                'interview_date' => $request->interview_date,
                'location_or_link' => $request->location_or_link,
                'notes' => $request->notes,
                'status' => 'Scheduled',
            ]);
        } else {
            DB::table('interview')->insert([
                'id_application' => $id,
                'id_interviewer' => $request->id_interviewer,
                'interview_date' => $request->interview_date,
                'location_or_link' => $request->location_or_link,
                'notes' => $request->notes,
                'status' => 'Scheduled',
            ]);
        }

        // Update application stage to Interview
        DB::table('application')->where('id_application', $id)->update(['current_status' => 'Interview']);
        SirekaHelper::recordStageHistory($id, 'Interview', 'Scheduled', "Jadwal interview ditetapkan pada {$request->interview_date}.", $adminNik);

        return back()->with('success', 'Jadwal interview berhasil disimpan dan diinformasikan ke pelamar.');
    }

    public function generateLoa(Request $request, $id)
    {
        $request->validate([
            'offered_salary' => 'required|numeric',
            'start_date' => 'required|date',
            'terms' => 'nullable|string',
        ]);

        $letterNo = 'LOA/STN/' . date('Ym') . '/' . sprintf('%04d', $id);

        DB::table('loa')->updateOrInsert(
            ['id_application' => $id],
            [
                'letter_number' => $letterNo,
                'issue_date' => now(),
                'offered_salary' => $request->offered_salary,
                'start_date' => $request->start_date,
                'terms' => $request->terms ?? 'Surat penerimaan ini sah secara hukum sesuai dengan ketentuan ketenagakerjaan.',
            ]
        );

        // Update application status to Accepted
        DB::table('application')->where('id_application', $id)->update(['current_status' => 'Accepted']);
        SirekaHelper::recordStageHistory($id, 'Accepted', 'Approved', "Letter of Acceptance resmi diterbitkan ({$letterNo}).", $this->getAdminNik());

        return back()->with('success', "Letter of Acceptance ({$letterNo}) berhasil diterbitkan.");
    }

    public function addToTalentPool(Request $request, $id)
    {
        $request->validate([
            'reason' => 'required|string',
        ]);

        $app = DB::table('application as a')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->join('division as d', 'j.id_division', '=', 'd.id_division')
            ->where('a.id_application', $id)
            ->select('a.nik', 'd.id_company')
            ->first();

        if ($app) {
            DB::table('talent_pool')->updateOrInsert(
                ['id_application' => $id],
                [
                    'nik' => $app->nik,
                    'id_company' => $app->id_company,
                    'id_application' => $id,
                    'notes' => $request->reason,
                    'created_at' => now(),
                ]
            );

            DB::table('application')->where('id_application', $id)->update(['current_status' => 'Talent Pool']);
            SirekaHelper::recordStageHistory($id, 'Talent Pool', 'Archived', $request->reason, $this->getAdminNik());
        }

        return back()->with('success', 'Kandidat berhasil dimasukkan ke dalam Talent Pool.');
    }

    public function candidates()
    {
        $candidates = DB::table('user_all')
            ->where('role', 'user')
            ->select('user_all.*', DB::raw('(SELECT COUNT(*) FROM application a WHERE a.nik = user_all.nik) as total_applications'))
            ->orderBy('created_at', 'desc')
            ->get();

        return view('admin.candidates', compact('candidates'));
    }

    public function interviews()
    {
        $interviews = DB::table('interview as i')
            ->join('application as a', 'i.id_application', '=', 'a.id_application')
            ->join('user_all as u', 'a.nik', '=', 'u.nik')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->leftJoin('interviewer as iv', 'i.id_interviewer', '=', 'iv.id_interviewer')
            ->select('i.*', 'u.nama as candidate_name', 'u.email as candidate_email', 'j.nama_job', 'iv.nama_interviewer')
            ->orderBy('i.interview_date', 'desc')
            ->get();

        return view('admin.interviews', compact('interviews'));
    }

    public function talentPool()
    {
        $talentPool = DB::table('talent_pool as tp')
            ->join('user_all as u', 'tp.nik', '=', 'u.nik')
            ->leftJoin('application as a', 'tp.id_application', '=', 'a.id_application')
            ->leftJoin('job as j', 'a.id_job', '=', 'j.id_job')
            ->select('tp.*', 'u.nama as candidate_name', 'u.email as candidate_email', 'u.no_telepon', 'u.pendidikan_terakhir', 'j.nama_job')
            ->orderBy('tp.created_at', 'desc')
            ->get();

        return view('admin.talent_pool', compact('talentPool'));
    }

    public function deleteTalentPool($id)
    {
        DB::table('talent_pool')->where('id_talent_pool', $id)->delete();
        return back()->with('success', 'Kandidat dihapus dari talent pool.');
    }

    public function loaManage()
    {
        $loas = DB::table('loa as l')
            ->join('application as a', 'l.id_application', '=', 'a.id_application')
            ->join('user_all as u', 'a.nik', '=', 'u.nik')
            ->join('job as j', 'a.id_job', '=', 'j.id_job')
            ->select('l.*', 'u.nama as candidate_name', 'u.email as candidate_email', 'j.nama_job')
            ->orderBy('l.issue_date', 'desc')
            ->get();

        return view('admin.loa_manage', compact('loas'));
    }

    public function reports()
    {
        $stageFunnel = DB::table('application')
            ->select('current_status', DB::raw('count(*) as count'))
            ->groupBy('current_status')
            ->get();

        $divisionStats = DB::table('division as d')
            ->leftJoin('job as j', 'd.id_division', '=', 'j.id_division')
            ->leftJoin('application as a', 'j.id_job', '=', 'a.id_job')
            ->select('d.nama_divisi', DB::raw('COUNT(DISTINCT j.id_job) as total_jobs'), DB::raw('COUNT(a.id_application) as total_applicants'))
            ->groupBy('d.id_division', 'd.nama_divisi')
            ->get();

        $topSkills = DB::table('skill as s')
            ->join('job_skill as js', 's.id_skill', '=', 'js.id_skill')
            ->select('s.nama_skill', DB::raw('count(js.id_job) as demand_count'))
            ->groupBy('s.id_skill', 's.nama_skill')
            ->orderBy('demand_count', 'desc')
            ->limit(10)
            ->get();

        return view('admin.reports', compact('stageFunnel', 'divisionStats', 'topSkills'));
    }

    public function complaints()
    {
        $complaints = DB::table('complaint')
            ->orderBy('created_at', 'desc')
            ->get();

        return view('admin.complaints', compact('complaints'));
    }

    public function updateComplaintStatus(Request $request, $id)
    {
        $request->validate(['status' => 'required|in:Pending,In Progress,Resolved']);
        DB::table('complaint')->where('id_complaint', $id)->update(['status' => $request->status]);
        return back()->with('success', 'Status tiket pengaduan berhasil diperbarui.');
    }

    public function feedback()
    {
        $feedbacks = DB::table('feedback as f')
            ->leftJoin('user_all as u', 'f.nik', '=', 'u.nik')
            ->select('f.*', 'u.nama as candidate_name', 'u.email as candidate_email')
            ->orderBy('f.submitted_at', 'desc')
            ->get();

        return view('admin.feedback', compact('feedbacks'));
    }

    public function companies()
    {
        $company = DB::table('company')->where('id_company', 1)->first();
        return view('admin.companies', compact('company'));
    }

    public function updateCompany(Request $request)
    {
        $request->validate([
            'nama_company' => 'required|string|max:150',
            'alamat' => 'required|string',
            'industri' => 'required|string|max:100',
            'email_corporate' => 'required|email|max:100',
            'no_telepon' => 'required|string|max:30',
            'deskripsi' => 'nullable|string',
        ]);

        DB::table('company')->where('id_company', 1)->update([
            'nama_company' => $request->nama_company,
            'alamat' => $request->alamat,
            'industri' => $request->industri,
            'email_corporate' => $request->email_corporate,
            'no_telepon' => $request->no_telepon,
            'deskripsi' => $request->deskripsi,
            'updated_at' => now(),
        ]);

        return back()->with('success', 'Profil perusahaan berhasil diperbarui.');
    }

    public function settings()
    {
        return view('admin.settings');
    }
}
