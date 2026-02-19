@extends('admin.layouts.app')

@section('content')
<div class="page-header">
    <div>
        <h1 class="page-title">تعديل التصنيف</h1>
    </div>
</div>

<div class="card">
    <div class="card-body">
        <form action="{{ route('admin.categories.update', $category->id) }}" method="POST" enctype="multipart/form-data">
            @csrf
            @method('PUT')
            <div class="form-group mb-3">
                <label class="form-label">اسم التصنيف</label>
                <input type="text" name="name" class="form-control" value="{{ $category->name }}" required>
            </div>
            
            <div class="form-group mb-4">
                <label class="form-label">صورة التصنيف (اتركها فارغة للتغيير)</label>
                @if($category->image)
                    <div class="mb-2">
                        <img src="{{ asset('storage/' . $category->image) }}" width="100" class="img-thumbnail">
                    </div>
                @endif
                <input type="file" name="image" class="form-control">
            </div>
            
            <div class="form-footer">
                <button type="submit" class="btn btn-primary">تحديث</button>
                <a href="{{ route('admin.categories.index') }}" class="btn btn-light">إلغاء</a>
            </div>
        </form>
    </div>
</div>
@endsection
