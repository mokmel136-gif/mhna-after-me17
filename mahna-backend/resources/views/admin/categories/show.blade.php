@extends('admin.layouts.app')

@push('styles')
<link rel="stylesheet" href="{{ asset('css/admin/services-formal.css') }}">
@endpush

@section('content')
<div class="formal-breadcrumb">
    <a href="{{ route('admin.categories.index') }}">إدارة الأقسام</a>
    <span>/</span>
    <span>{{ $category->name }}</span>
</div>

<div class="formal-page-header">
    <div class="d-flex align-items-center gap-4">
        <div style="width: 80px; height: 80px; background: #e2e8f0; border-radius: 8px; overflow: hidden; display: flex; align-items: center; justify-content: center; font-size: 2rem; border: 1px solid var(--formal-border);">
            @if($category->image)
                <img src="{{ asset('storage/' . $category->image) }}" alt="" style="width: 100%; height: 100%; object-fit: cover;">
            @else
                <i class='bx bx-category' style="color: var(--formal-text-muted);"></i>
            @endif
        </div>
        <div>
            <h1 class="formal-title">{{ $category->name }}</h1>
            <p class="formal-subtitle">استعراض التصنيفات الفرعية والخدمات المندرجة تحت هذا القسم الرئيسي</p>
        </div>
    </div>
    <div class="d-flex gap-2">
        <a href="{{ route('admin.categories.edit', $category->id) }}" class="btn-formal-outline">
            <i class='bx bx-edit'></i> تعديل القسم
        </a>
        <a href="{{ route('admin.sub_categories.create', ['main_category_id' => $category->id]) }}" class="btn-formal-primary">
            <i class='bx bx-plus-circle'></i> إضافة تخصص فرعي
        </a>
    </div>
</div>

<div class="mt-4">
    @forelse($category->subCategories as $sub)
        <div class="formal-card mb-4" style="padding: 0;">
            <div class="formal-section-header" style="background: #f8fafc; padding: 1rem 1.5rem; margin-bottom: 0; border-radius: 8px 8px 0 0; border-bottom: 2px solid var(--formal-border);">
                <div class="d-flex justify-content-between align-items-center w-100">
                    <div class="d-flex align-items-center gap-2">
                        <i class='bx bx-subdirectory-right' style="transform: rotate(180deg); color: var(--formal-primary);"></i>
                        <span class="fw-800" style="font-size: 1.1rem;">{{ $sub->name }}</span>
                        <span class="formal-badge badge-formal-gray ms-2">
                            {{ $sub->services->count() }} خدمة مسجلة
                        </span>
                    </div>
                    <div class="d-flex gap-2">
                        <a href="{{ route('admin.sub_categories.edit', $sub->id) }}" class="btn btn-sm btn-outline-secondary" title="تعديل التخصص">
                            <i class='bx bx-edit-alt'></i>
                        </a>
                        <a href="{{ route('admin.services.create', ['sub_category_id' => $sub->id]) }}" class="btn btn-sm btn-formal-primary" style="padding: 0.25rem 1rem; font-size: 0.8rem;">
                            <i class='bx bx-plus'></i> إضافة خدمة
                        </a>
                    </div>
                </div>
            </div>
            
            <div class="table-responsive">
                <table class="formal-table" style="box-shadow: none; border: none;">
                    <thead>
                        <tr>
                            <th width="40%">اسم الخدمة</th>
                            <th width="20%">المزود</th>
                            <th width="20%">السعر</th>
                            <th width="20%" class="text-left">خيارات</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($sub->services as $service)
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <i class='bx bx-check-circle text-success'></i>
                                        <span class="fw-600">{{ $service->title }}</span>
                                    </div>
                                </td>
                                <td class="text-muted small">
                                    {{ optional(optional($service->provider)->user)->full_name ?? '---' }}
                                </td>
                                <td>
                                    <span class="fw-bold">{{ number_format($service->price) }}</span>
                                    <small class="text-muted">ج.س</small>
                                </td>
                                <td class="text-left">
                                    <div class="d-flex gap-2 justify-content-end">
                                        <a href="{{ route('admin.services.edit', $service->id) }}" class="btn btn-sm btn-outline-primary" title="تعديل">
                                            <i class='bx bx-edit-alt'></i>
                                        </a>
                                        <form action="{{ route('admin.services.destroy', $service->id) }}" method="POST" class="d-inline" onsubmit="return confirm('هل أنت متأكد من حذف هذه الخدمة؟')">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" class="btn btn-sm btn-outline-danger" title="حذف">
                                                <i class='bx bx-trash'></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="4" class="text-center py-4 text-muted">
                                    <i class='bx bx-info-circle mb-1 d-block' style="opacity: 0.3;"></i>
                                    لا توجد خدمات مضافة في هذا التخصص حالياً.
                                </td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    @empty
        <div class="formal-card text-center py-5">
            <i class='bx bx-folder-open' style="font-size: 3rem; color: var(--formal-border); display: block; margin-bottom: 1rem;"></i>
            <h3 class="fw-bold">لا توجد تصنيفات فرعية</h3>
            <p class="text-muted">ابدأ بإضافة تصنيفات فرعية (Sub Categories) لتنظيم العروض تحت هذا القسم الرئيسي.</p>
            <a href="{{ route('admin.sub_categories.create', ['main_category_id' => $category->id]) }}" class="btn-formal-primary mt-3">
                <i class='bx bx-plus-circle'></i> إضافة أول تخصص فرعي
            </a>
        </div>
    @endforelse
</div>
@endsection
