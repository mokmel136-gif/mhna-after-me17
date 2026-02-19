@extends('admin.layouts.app')

@section('content')
<div class="page-header">
    <div>
        <h1 class="page-title">إضافة تصنيف فرعي</h1>
    </div>
</div>

<div class="card">
    <div class="card-body">
        <form action="{{ route('admin.sub_categories.store') }}" method="POST">
            @csrf
            <div class="form-group mb-3">
                <label class="form-label">التصنيف الرئيسي</label>
                <select name="main_category_id" class="form-control" required>
                    <option value="">اختر التصنيف الرئيسي...</option>
                    @foreach($mainCategories as $cat)
                        <option value="{{ $cat->id }}">{{ $cat->name }}</option>
                    @endforeach
                </select>
            </div>

            <div class="form-group mb-3">
                <label class="form-label">اسم التصنيف الفرعي</label>
                <input type="text" name="name" class="form-control" placeholder="مثلاً: سباكة" required>
            </div>
            
            <div class="form-footer">
                <button type="submit" class="btn btn-primary">حفظ</button>
                <a href="{{ route('admin.sub_categories.index') }}" class="btn btn-light">إلغاء</a>
            </div>
        </form>
    </div>
</div>
@endsection
