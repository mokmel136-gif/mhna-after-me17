@extends('admin.layouts.app')

@section('content')
<div class="page-header">
    <div>
        <h1 class="page-title">التصنيفات الفرعية</h1>
        <p class="text-muted">إدارة الأنواع المختلفة تحت كل تصنيف رئيسي</p>
    </div>
    <a href="{{ route('admin.sub_categories.create') }}" class="btn btn-primary">
        <i class='bx bx-plus mr-2'></i> إضافة تصنيف فرعي جديد
    </a>
</div>

@if(session('success'))
    <div class="alert alert-success">
        <i class='bx bx-check-circle mr-2'></i> {{ session('success') }}
    </div>
@endif

<div class="users-table-container">
    <table class="users-table">
        <thead>
            <tr>
                <th>اسم التصنيف الفرعي</th>
                <th>التصنيف الرئيسي</th>
                <th>عدد العروض</th>
                <th>العمليات</th>
            </tr>
        </thead>
        <tbody>
            @foreach($subCategories as $sub)
            <tr>
                <td><strong>{{ $sub->name }}</strong></td>
                <td>
                    <span class="badge bg-light text-dark">{{ $sub->mainCategory->name ?? 'غير محدد' }}</span>
                </td>
                <td>{{ $sub->services->count() }} عرض</td>
                <td>
                    <div style="display: flex; gap: 10px;">
                        <a href="{{ route('admin.sub_categories.edit', $sub->id) }}" class="btn-icon" title="تعديل">
                            <i class='bx bx-edit'></i>
                        </a>
                        <form action="{{ route('admin.sub_categories.destroy', $sub->id) }}" method="POST" onsubmit="return confirm('هل أنت متأكد؟')">
                            @csrf @method('DELETE')
                            <button type="submit" class="btn-icon text-danger"><i class='bx bx-trash'></i></button>
                        </form>
                    </div>
                </td>
            </tr>
            @endforeach
        </tbody>
    </table>
</div>

@if($subCategories->isEmpty())
    <div class="empty-state">
        <div class="empty-icon"><i class='bx bx-list-check'></i></div>
        <h3>لا توجد تصنيفات فرعية</h3>
    </div>
@endif

<div class="mt-4">
    {{ $subCategories->links() }}
</div>
@endsection
