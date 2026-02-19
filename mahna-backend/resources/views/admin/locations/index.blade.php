@extends('admin.layouts.app')

@section('content')
<link rel="stylesheet" href="{{ asset('css/admin/locations.css') }}">

<div class="page-header">
    <div>
        <h1 class="page-title">إدارة الفروع والمحافظات</h1>
        <p class="text-muted">إدارة المواقع الجغرافية للنظام</p>
    </div>
    <a href="{{ route('admin.locations.create') }}" class="btn btn-primary">
        <i class='bx bx-plus mr-2'></i> إضافة موقع جديد
    </a>
</div>

@if(session('success'))
    <div class="alert alert-success">
        <i class='bx bx-check-circle'></i>
        <span>{{ session('success') }}</span>
    </div>
@endif

@if(session('error'))
    <div class="alert alert-danger">
        <i class='bx bx-error'></i>
        <span>{{ session('error') }}</span>
    </div>
@endif

@if($locations->count() > 0)
    <div class="locations-elite-grid">
        @foreach($locations as $governorate => $districts)
        <div class="gov-elite-card animate-reveal">
            <div class="gov-elite-header">
                <div class="gov-elite-meta">
                    <span class="elite-dot"></span>
                    <h2 class="elite-gov-name">{{ $governorate }}</h2>
                </div>
                <div class="elite-stats-pill">
                    {{ $districts->count() }} تفرع
                </div>
            </div>

            <div class="elite-districts-list">
                @foreach($districts as $location)
                <div class="elite-district-row">
                    <div class="elite-district-info">
                        <span class="district-primary">{{ $location->district }}</span>
                        <div class="district-secondary">
                            <i class='bx bx-user-circle'></i>
                            <span>{{ $location->users_count ?? 0 }} مستخدم مـؤكد</span>
                        </div>
                    </div>
                    <div class="elite-district-ops">
                        <a href="{{ route('admin.locations.edit', $location->id) }}" class="elite-op-btn edit" aria-label="Edit">
                            <i class='bx bx-edit-alt'></i>
                        </a>
                        <form action="{{ route('admin.locations.destroy', $location->id) }}" method="POST" class="d-inline" onsubmit="return confirm('هل أنت متأكد من الحذف؟')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="elite-op-btn delete" aria-label="Delete">
                                <i class='bx bx-trash-alt'></i>
                            </button>
                        </form>
                    </div>
                </div>
                @endforeach
            </div>
        </div>
        @endforeach
    </div>
@else
    <div class="elite-empty-space">
        <div class="empty-vector-aura">
            <i class='bx bx-map-pin'></i>
        </div>
        <h3>لا توجد بيانات جغرافية</h3>
        <p>ابدأ بتهيئة المحافظات والمديريات لتمكين الفرز التلقائي</p>
        <a href="{{ route('admin.locations.create') }}" class="elite-prime-btn">
            <i class='bx bx-plus-circle'></i> إضافة أول موقع
        </a>
    </div>
@endif

@push('styles')
<style>
    :root {
        --elite-indigo: #4338ca;
        --elite-slate: #1e293b;
        --elite-border: #f1f5f9;
        --elite-bg-soft: #fcfdfe;
        --elite-shadow: 0 1px 3px rgba(0,0,0,0.02), 0 8px 12px rgba(0,0,0,0.03);
    }

    .locations-elite-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
        gap: 30px;
        padding-top: 20px;
    }

    .gov-elite-card {
        background: white;
        border-radius: 16px;
        border: 1px solid var(--elite-border);
        box-shadow: var(--elite-shadow);
        transition: all 0.3s ease;
        overflow: hidden;
        display: flex;
        flex-direction: column;
    }

    .gov-elite-card:hover {
        border-color: #cbd5e1;
        transform: translateY(-4px);
        box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.05);
    }

    .gov-elite-header {
        padding: 20px 24px;
        border-bottom: 1px solid var(--elite-border);
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: #fafbfc;
    }

    .gov-elite-meta {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .elite-dot {
        width: 8px;
        height: 8px;
        background: var(--elite-indigo);
        border-radius: 50%;
        box-shadow: 0 0 10px rgba(67, 56, 202, 0.4);
    }

    .elite-gov-name {
        font-size: 1.25rem;
        font-weight: 700;
        color: var(--elite-slate);
        margin: 0;
    }

    .elite-stats-pill {
        font-size: 0.75rem;
        font-weight: 700;
        color: #64748b;
        background: #f1f5f9;
        padding: 4px 10px;
        border-radius: 6px;
        text-transform: uppercase;
    }

    .elite-districts-list {
        padding: 8px 0;
    }

    .elite-district-row {
        padding: 16px 24px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-bottom: 1px solid #f8fafc;
        transition: background 0.2s ease;
    }

    .elite-district-row:last-child {
        border-bottom: none;
    }

    .elite-district-row:hover {
        background: #fafbfc;
    }

    .district-primary {
        display: block;
        font-weight: 600;
        color: var(--elite-slate);
        font-size: 1rem;
        margin-bottom: 4px;
    }

    .district-secondary {
        display: flex;
        align-items: center;
        gap: 6px;
        font-size: 0.8rem;
        color: #94a3b8;
    }

    .district-secondary i {
        color: var(--elite-indigo);
    }

    .elite-district-ops {
        display: flex;
        gap: 8px;
        opacity: 0.6;
        transition: opacity 0.2s;
    }

    .elite-district-row:hover .elite-district-ops {
        opacity: 1;
    }

    .elite-op-btn {
        width: 34px;
        height: 34px;
        border-radius: 8px;
        display: flex;
        align-items: center;
        justify-content: center;
        background: white;
        border: 1px solid #e2e8f0;
        color: #64748b;
        transition: all 0.2s;
        text-decoration: none;
        cursor: pointer;
    }

    .elite-op-btn:hover {
        border-color: var(--elite-indigo);
        color: var(--elite-indigo);
        background: #f5f3ff;
    }

    .elite-op-btn.delete:hover {
        border-color: #f43f5e;
        color: #f43f5e;
        background: #fff1f2;
    }

    .animate-reveal {
        animation: revealIn 0.5s ease-out backwards;
    }

    @keyframes revealIn {
        from { opacity: 0; transform: translateY(15px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .elite-empty-space {
        padding: 100px 40px;
        text-align: center;
        background: white;
        border-radius: 20px;
        border: 1px solid var(--elite-border);
    }

    .empty-vector-aura {
        width: 100px;
        height: 100px;
        background: #f8fafc;
        border-radius: 50%;
        margin: 0 auto 30px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 40px;
        color: #cbd5e1;
    }

    .elite-prime-btn {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        background: var(--elite-slate);
        color: white;
        padding: 14px 28px;
        border-radius: 10px;
        font-weight: 600;
        text-decoration: none;
        margin-top: 20px;
        transition: all 0.2s;
    }

    .elite-prime-btn:hover {
        background: #000;
        transform: translateY(-2px);
        color: white;
    }
</style>
@endpush
@endsection




