@extends('admin.layouts.app')

@section('content')
<div class="page-header">
    <div>
        <h1 class="page-title">إضافة تصنيف جديد</h1>
        <p class="text-muted">أضف تصنيفاً رئيسياً جديداً للخدمات</p>
    </div>
</div>

<div class="card">
    <div class="card-body">
        <form action="{{ route('admin.categories.store') }}" method="POST" enctype="multipart/form-data">
            @csrf
            <div class="form-group mb-3">
                <label class="form-label">اسم التصنيف</label>
                <input type="text" name="name" class="form-control" placeholder="مثلاً: صيانة منزلية" required>
            </div>
            
            <div class="form-group mb-4">
                <label class="form-label">أيقونة/صورة التصنيف</label>
                <input type="file" name="image" class="form-control">
            </div>
            
            <div class="form-footer">
                <button type="submit" class="btn btn-primary">حفظ التصنيف</button>
                <a href="{{ route('admin.categories.index') }}" class="btn btn-light">إلغاء</a>
            </div>
        </form>
    </div>
</div>
@endsection
