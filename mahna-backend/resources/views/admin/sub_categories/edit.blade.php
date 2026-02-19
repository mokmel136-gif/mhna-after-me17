@extends('admin.layouts.app')

@section('content')
<div class="page-header">
    <div>
        <h1 class="page-title">تعديل التصنيف الفرعي</h1>
    </div>
</div>

<div class="card">
    <div class="card-body">
        <form action="{{ route('admin.sub_categories.update', $subCategory->id) }}" method="POST">
            @csrf
            @method('PUT')
            <div class="form-group mb-3">
                <label class="form-label">التصنيف الرئيسي</label>
                <select name="main_category_id" class="form-control" required>
                    @foreach($mainCategories as $cat)
                        <option value="{{ $cat->id }}" {{ $subCategory->main_category_id == $cat->id ? 'selected' : '' }}>
                            {{ $cat->name }}
                        </option>
                    @endforeach
                </select>
            </div>

            <div class="form-group mb-3">
                <label class="form-label">اسم التصنيف الفرعي</label>
                <input type="text" name="name" class="form-control" value="{{ $subCategory->name }}" required>
            </div>
            
            <div class="form-footer">
                <button type="submit" class="btn btn-primary">تحديث</button>
            </div>
        </form>
    </div>
</div>
@endsection
