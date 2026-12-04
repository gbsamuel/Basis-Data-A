<?php

namespace App\Helpers;

use Illuminate\Support\Facades\DB;

class SirekaHelper
{
    /**
     * Match Score Calculation System
     * Formula: Match Score = (Jumlah skill kandidat yang cocok / Jumlah skill yang dibutuhkan posisi) * 100%
     */
    public static function calculateMatchScore($nik, $id_job)
    {
        if (empty($nik) || empty($id_job)) {
            return 0;
        }

        try {
            $jobSkills = DB::table('job_skill')
                ->where('id_job', $id_job)
                ->where('is_required', 1)
                ->pluck('id_skill')
                ->toArray();

            $totalRequired = count($jobSkills);
            if ($totalRequired === 0) {
                return 100.00;
            }

            $userSkills = DB::table('user_skill')
                ->where('nik', $nik)
                ->pluck('id_skill')
                ->toArray();

            $matched = array_intersect($jobSkills, $userSkills);
            $score = (count($matched) / $totalRequired) * 100;

            return round($score, 2);
        } catch (\Throwable $e) {
            return 0;
        }
    }

    /**
     * Get detailed skill match breakdown for UI chips
     */
    public static function getJobSkillsDetail($nik, $id_job)
    {
        try {
            $jobSkills = DB::table('job_skill as js')
                ->join('skill as s', 'js.id_skill', '=', 's.id_skill')
                ->where('js.id_job', $id_job)
                ->select('s.id_skill', 's.nama_skill', 's.category', 'js.is_required')
                ->orderBy('s.nama_skill', 'asc')
                ->get()
                ->map(fn($item) => (array)$item)
                ->toArray();

            $userSkillIds = [];
            if (!empty($nik)) {
                $userSkillIds = DB::table('user_skill')
                    ->where('nik', $nik)
                    ->pluck('id_skill')
                    ->toArray();
            }

            $matchedCount = 0;
            $totalRequired = 0;

            foreach ($jobSkills as &$item) {
                $isMatched = in_array($item['id_skill'], $userSkillIds);
                $item['matched'] = $isMatched;
                if ($item['is_required']) {
                    $totalRequired++;
                    if ($isMatched) {
                        $matchedCount++;
                    }
                }
            }

            $score = $totalRequired > 0 ? round(($matchedCount / $totalRequired) * 100, 2) : 100.00;

            return [
                'skills' => $jobSkills,
                'matched_count' => $matchedCount,
                'total_required' => $totalRequired,
                'score' => $score
            ];
        } catch (\Throwable $e) {
            return [
                'skills' => [],
                'matched_count' => 0,
                'total_required' => 0,
                'score' => 0
            ];
        }
    }

    /**
     * Record recruitment stage progression in database history
     */
    public static function recordStageHistory($id_application, $stage, $status, $notes, $changed_by = null)
    {
        try {
            return DB::table('candidate_stage_history')->insert([
                'id_application' => $id_application,
                'stage' => $stage,
                'status' => $status,
                'notes' => $notes,
                'changed_by' => $changed_by,
                'changed_at' => now(),
            ]);
        } catch (\Throwable $e) {
            return false;
        }
    }

    /**
     * Format date in Indonesian
     */
    public static function formatTanggalIndo($datetime)
    {
        if (empty($datetime)) return '-';
        $timestamp = strtotime($datetime);
        $bulan = [
            1 => 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
            'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
        ];
        $tgl = date('d', $timestamp);
        $bln = $bulan[(int)date('m', $timestamp)] ?? '';
        $thn = date('Y', $timestamp);
        return "{$tgl} {$bln} {$thn}";
    }

    /**
     * Format currency to IDR
     */
    public static function formatRupiah($nominal)
    {
        if ($nominal === null || $nominal === '') return 'Negosiasi';
        return 'Rp ' . number_format($nominal, 0, ',', '.');
    }

    /**
     * Get system setting
     */
    public static function getSystemSetting($key, $default = '')
    {
        try {
            $val = DB::table('system_settings')->where('setting_key', $key)->value('setting_value');
            return $val !== null ? $val : $default;
        } catch (\Throwable $e) {
            return $default;
        }
    }

    /**
     * Get Status Badge HTML
     */
    public static function getStatusBadge($status)
    {
        $map = [
            'Applied' => ['bg' => 'primary', 'icon' => 'bi-file-earmark-arrow-up', 'text' => 'Applied'],
            'HR Review' => ['bg' => 'info text-dark', 'icon' => 'bi-person-check', 'text' => 'HR Review'],
            'Document Screening' => ['bg' => 'secondary', 'icon' => 'bi-files', 'text' => 'Document Screening'],
            'Interview Scheduling' => ['bg' => 'warning text-dark', 'icon' => 'bi-calendar-event', 'text' => 'Interview Scheduling'],
            'Interview' => ['bg' => 'warning text-dark', 'icon' => 'bi-camera-video', 'text' => 'Interview'],
            'Final Decision' => ['bg' => 'info text-dark', 'icon' => 'bi-hourglass-split', 'text' => 'Final Decision'],
            'Accepted' => ['bg' => 'success', 'icon' => 'bi-check-circle-fill', 'text' => 'Accepted'],
            'Rejected' => ['bg' => 'danger', 'icon' => 'bi-x-circle-fill', 'text' => 'Rejected'],
            'Talent Pool' => ['bg' => 'purple text-white', 'icon' => 'bi-star-fill', 'text' => 'Talent Pool']
        ];

        $info = $map[$status] ?? ['bg' => 'secondary', 'icon' => 'bi-circle', 'text' => $status];
        return "<span class='badge bg-{$info['bg']} d-inline-flex align-items-center gap-1 px-2.5 py-1.5 shadow-sm rounded-pill font-semibold'>
                    <i class='bi {$info['icon']}'></i> {$info['text']}
                </span>";
    }
}
