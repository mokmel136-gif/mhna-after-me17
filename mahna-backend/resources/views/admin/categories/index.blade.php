@extends('admin.layouts.app')

@push('styles')
<link rel="stylesheet" href="{{ asset('css/admin/categories.css') }}">
@endpush

@section('content')
<div class="page-header">
    <div>
        <h1 class="page-title">إدارة هيكلية الخدمات</h1>
        <p class="text-muted">إدارة التصنيفات الرئيسية، الفرعية، وعروض الخدمات في مكان واحد</p>
    </div>
    <div class="d-flex gap-2">
        <a href="{{ route('admin.categories.create') }}" class="btn btn-primary">
            <i class='bx bx-plus-circle'></i> إضافة تصنيف رئيسي
        </a>
        <a href="{{ route('admin.sub_categories.create') }}" class="btn btn-outline-primary" style="border: 1px solid #4f46e5; color: #4f46e5;">
            <i class='bx bx-list-plus'></i> إضافة فرعي
        </a>
    </div>
</div>

@if(session('success'))
    <div class="alert alert-success mt-3">
        <i class='bx bx-check-circle mr-2'></i> {{ session('success') }}
    </div>
@endif

<div class="category-table-container mt-4">
    <table class="category-table">
        <thead>
            <tr>
                <th width="40%">التصنيف الرئيسي</th>
                <th width="20%">التصنيفات الفرعية</th>
                <th width="20%">إجمالي الخدمات</th>
                <th width="20%">الإجراءات</th>
            </tr>
        </thead>
        <tbody>
            @foreach($categories as $category)
            <tr class="category-row" onclick="window.location='{{ route('admin.categories.show', $category->id) }}'">
                <td>
                    <div class="category-info">
                        <div class="category-img">
                            @if($category->image)
                                <img src="{{ asset('storage/' . $category->image) }}" alt="" style="width: 100%; height: 100%; object-fit: cover; border-radius: 12px;">
                            @else
                                {{ substr($category->name, 0, 1) }}
                            @endif
                        </div>
                        <div>
                            <div class="category-name">{{ $category->name }}</div>
                            <small class="text-muted">ID: #{{ $category->id }}</small>
                        </div>
                    </div>
                </td>
                <td>
                    <span class="badge-count">{{ $category->sub_categories_count }} فرعي</span>
                </td>
                <td>
                    <span class="badge-count" style="background: #ecfdf5; color: #059669;">
                        إدارة الفروع والخدمات
                    </span>
                </td>
                <td>
                    <div class="d-flex gap-2">
                        <a href="{{ route('admin.categories.edit', $category->id) }}" class="btn-icon" title="تعديل" onclick="event.stopPropagation()">
                            <i class='bx bx-edit-alt'></i>
                        </a>
                        <i class='bx bx-chevron-left' style="font-size: 1.5rem; color: #64748b;"></i>
                    </div>
                </td>
            </tr>
            @endforeach
        </tbody>
    </table>
</div>

<div class="mt-4">
    {{ $categories->links() }}
</div>

@endsection
