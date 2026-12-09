@extends('layouts.app')

@section('content')
<div class="dashboard-layout">
    @include('partials.sidebar_admin')

    <main class="main-content">
        <header class="top-navbar d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center gap-3">
                <button class="btn btn-outline-secondary" id="sidebarToggle" title="Tampilkan menu">
                    <i class="bi bi-list"></i>
                </button>
                <div>
                    <h5 class="fw-bold mb-0">Pengaturan Sistem</h5>
                    <small class="text-muted">Profil perusahaan dan konfigurasi sistem SIREKA</small>
                </div>
            </div>
            <a href="{{ route('about') }}" target="_blank" class="btn btn-sm btn-outline-primary">
                <i class="bi bi-box-arrow-up-right me-1"></i> Pratinjau Publik
            </a>
        @include('partials.topbar_user')
        </header>

        <div class="p-4">
            {!! renderFlash() !!}

            <div class="alert alert-light border d-flex align-items-start gap-2 mb-4">
                <i class="bi bi-info-circle text-primary fs-5"></i>
                <div class="small">
                    Profil perusahaan dan pengaturan sistem sekarang disimpan di file <code>config/sireka.php</code>, bukan di database.
                    Untuk mengubahnya, edit file tersebut lalu muat ulang halaman.
                </div>
            </div>

            <!-- Ringkasan -->
            <div class="row g-3 mb-4">
                <div class="col-md-4">
                    <div class="card-custom p-3 border-0 shadow-sm d-flex align-items-center gap-3">
                        <div class="bg-primary-light text-primary rounded-3 d-flex align-items-center justify-content-center" style="width: 48px; height: 48px;">
                            <i class="bi bi-diagram-3 fs-4"></i>
                        </div>
                        <div>
                            <h4 class="fw-bold mb-0">{{ number_format($totalDivisi) }}</h4>
                            <small class="text-muted fw-semibold">Divisi IT</small>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card-custom p-3 border-0 shadow-sm d-flex align-items-center gap-3">
                        <div class="bg-success-subtle text-success rounded-3 d-flex align-items-center justify-content-center" style="width: 48px; height: 48px;">
                            <i class="bi bi-briefcase fs-4"></i>
                        </div>
                        <div>
                            <h4 class="fw-bold mb-0">{{ number_format($totalJobs) }}</h4>
                            <small class="text-muted fw-semibold">Total Lowongan</small>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card-custom p-3 border-0 shadow-sm d-flex align-items-center gap-3">
                        <div class="bg-warning-subtle text-warning rounded-3 d-flex align-items-center justify-content-center" style="width: 48px; height: 48px;">
                            <i class="bi bi-people fs-4"></i>
                        </div>
                        <div>
                            <h4 class="fw-bold mb-0">{{ number_format($totalAkun) }}</h4>
                            <small class="text-muted fw-semibold">Total Akun</small>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row g-4">
                <div class="col-lg-7">
                    <div class="card-custom p-4 border-0 shadow-sm h-100">
                        <h5 class="fw-bold mb-1"><i class="bi bi-building text-primary me-2"></i> Profil Perusahaan</h5>
                        <p class="text-muted small border-bottom pb-3 mb-3">Ditampilkan di halaman Tentang Kami, detail lowongan, dan kop surat LoA.</p>
                        <dl class="row mb-0 small">
                            @foreach ($profil as $label => $value)
                                <dt class="col-sm-4 text-muted fw-semibold">{{ $label }}</dt>
                                <dd class="col-sm-8">{{ $value }}</dd>
                            @endforeach
                        </dl>
                    </div>
                </div>

                <div class="col-lg-5">
                    <div class="card-custom p-4 border-0 shadow-sm h-100">
                        <h5 class="fw-bold mb-1"><i class="bi bi-gear text-primary me-2"></i> Konfigurasi Sistem</h5>
                        <p class="text-muted small border-bottom pb-3 mb-3">Nama platform, kontak bantuan, dan pejabat pengesah LoA.</p>
                        <dl class="row mb-0 small">
                            @foreach ($settings as $label => $value)
                                <dt class="col-sm-5 text-muted fw-semibold">{{ $label }}</dt>
                                <dd class="col-sm-7">{{ $value }}</dd>
                            @endforeach
                        </dl>
                    </div>
                </div>
            </div>
        </div>
    </main>
</div>
@endsection
