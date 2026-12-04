<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\AdminController;

// Public Routes
Route::get('/', [HomeController::class, 'index'])->name('home');
Route::get('/about', [HomeController::class, 'about'])->name('about');
Route::get('/jobs', [HomeController::class, 'jobs'])->name('jobs');
Route::get('/jobs/{id}', [HomeController::class, 'jobDetail'])->name('jobs.detail');
Route::get('/helpdesk', [HomeController::class, 'helpdesk'])->name('helpdesk');
Route::post('/helpdesk/complaint', [HomeController::class, 'submitComplaint'])->name('helpdesk.complaint');

// Authentication Routes
Route::get('/login', [AuthController::class, 'showLogin'])->name('login');
Route::post('/login', [AuthController::class, 'login'])->name('login.process');
Route::get('/register', [AuthController::class, 'showRegister'])->name('register');
Route::post('/register', [AuthController::class, 'register'])->name('register.process');
Route::get('/logout', [AuthController::class, 'logout'])->name('logout');
Route::post('/logout', [AuthController::class, 'logout'])->name('logout.post');

// Candidate / User Routes
Route::middleware('sireka.auth:user')->prefix('user')->name('user.')->group(function () {
    Route::get('/dashboard', [UserController::class, 'dashboard'])->name('dashboard');
    Route::get('/profile', [UserController::class, 'profile'])->name('profile');
    Route::post('/profile/update', [UserController::class, 'updateProfile'])->name('profile.update');
    Route::post('/profile/skill', [UserController::class, 'addSkill'])->name('skill.add');
    Route::delete('/profile/skill/{id}', [UserController::class, 'deleteSkill'])->name('skill.delete');

    Route::get('/jobs', [UserController::class, 'jobs'])->name('jobs');
    Route::get('/apply/{id}', [UserController::class, 'apply'])->name('apply');
    Route::post('/apply/{id}/submit', [UserController::class, 'processApply'])->name('apply.submit');

    Route::get('/applications', [UserController::class, 'applications'])->name('applications');
    Route::get('/tracking/{id}', [UserController::class, 'tracking'])->name('tracking');
    Route::get('/interview', [UserController::class, 'interview'])->name('interview');
    Route::get('/loa', [UserController::class, 'loa'])->name('loa');

    Route::get('/complaint', [UserController::class, 'complaint'])->name('complaint');
    Route::post('/complaint', [UserController::class, 'submitComplaint'])->name('complaint.submit');
    Route::get('/feedback', [UserController::class, 'feedback'])->name('feedback');
    Route::post('/feedback', [UserController::class, 'submitFeedback'])->name('feedback.submit');
});

// Admin & HR Routes
Route::middleware('sireka.auth:admin')->prefix('admin')->name('admin.')->group(function () {
    Route::get('/dashboard', [AdminController::class, 'dashboard'])->name('dashboard');

    Route::get('/jobs', [AdminController::class, 'jobs'])->name('jobs');
    Route::post('/jobs', [AdminController::class, 'storeJob'])->name('jobs.store');
    Route::post('/jobs/{id}/update', [AdminController::class, 'updateJob'])->name('jobs.update');
    Route::delete('/jobs/{id}', [AdminController::class, 'deleteJob'])->name('jobs.delete');

    Route::get('/divisions', [AdminController::class, 'divisions'])->name('divisions');
    Route::post('/divisions', [AdminController::class, 'storeDivision'])->name('divisions.store');
    Route::post('/divisions/{id}/update', [AdminController::class, 'updateDivision'])->name('divisions.update');
    Route::delete('/divisions/{id}', [AdminController::class, 'deleteDivision'])->name('divisions.delete');

    Route::get('/skills', [AdminController::class, 'skills'])->name('skills');
    Route::post('/skills', [AdminController::class, 'storeSkill'])->name('skills.store');
    Route::post('/skills/{id}/update', [AdminController::class, 'updateSkill'])->name('skills.update');
    Route::delete('/skills/{id}', [AdminController::class, 'deleteSkill'])->name('skills.delete');

    Route::get('/applications', [AdminController::class, 'applications'])->name('applications');
    Route::get('/applications/{id}', [AdminController::class, 'applicationDetail'])->name('applications.detail');
    Route::post('/applications/{id}/stage', [AdminController::class, 'updateStage'])->name('applications.stage');
    Route::post('/applications/{id}/interview', [AdminController::class, 'scheduleInterview'])->name('applications.interview');
    Route::post('/applications/{id}/loa', [AdminController::class, 'generateLoa'])->name('applications.loa');
    Route::post('/applications/{id}/talent-pool', [AdminController::class, 'addToTalentPool'])->name('applications.talent_pool');

    Route::get('/candidates', [AdminController::class, 'candidates'])->name('candidates');
    Route::get('/interviews', [AdminController::class, 'interviews'])->name('interviews');

    Route::get('/talent-pool', [AdminController::class, 'talentPool'])->name('talent_pool');
    Route::delete('/talent-pool/{id}', [AdminController::class, 'deleteTalentPool'])->name('talent_pool.delete');

    Route::get('/loa-manage', [AdminController::class, 'loaManage'])->name('loa_manage');
    Route::get('/reports', [AdminController::class, 'reports'])->name('reports');

    Route::get('/complaints', [AdminController::class, 'complaints'])->name('complaints');
    Route::post('/complaints/{id}/status', [AdminController::class, 'updateComplaintStatus'])->name('complaints.status');

    Route::get('/feedback', [AdminController::class, 'feedback'])->name('feedback');
    Route::get('/companies', [AdminController::class, 'companies'])->name('companies');
    Route::post('/companies/update', [AdminController::class, 'updateCompany'])->name('companies.update');
    Route::get('/settings', [AdminController::class, 'settings'])->name('settings');
});
