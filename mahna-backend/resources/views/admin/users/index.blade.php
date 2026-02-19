@extends('admin.layouts.app')

@section('content')
<div class="page-header">
    <div>
        <h1 class="page-title">إدارة المستخدمين</h1>
        <p class="page-subtitle">إدارة جميع مستخدمي النظام</p>
    </div>
    <a href="{{ route('admin.users.create') }}" class="btn-add-user">
        <i class='bx bx-plus'></i> إضافة مستخدم
    </a>
</div>

{{-- Statistics Overview - Only on All Users page --}}
@if(!request()->filled('type'))
<div class="stats-overview">
    <div class="stat-card">
        <div class="stat-label">إجمالي المستخدمين</div>
        <div class="stat-value">{{ $users->total() }}</div>
    </div>
    <div class="stat-card customer">
        <div class="stat-label">العملاء</div>
        <div class="stat-value">{{ \App\Models\User::where('user_type', 0)->count() }}</div>
    </div>
    <div class="stat-card provider">
        <div class="stat-label">مقدمو الخدمات</div>
        <div class="stat-value">{{ \App\Models\User::where('user_type', 1)->count() }}</div>
    </div>
    <div class="stat-card vendor">
        <div class="stat-label">التجار</div>
        <div class="stat-value">{{ \App\Models\User::where('user_type', 2)->count() }}</div>
    </div>
</div>
@endif

{{-- Filter Section --}}
<div class="filter-section">
    <form action="{{ route('admin.users.index') }}" method="GET" class="filter-form">
        <div class="search-wrapper">
            <i class='bx bx-search search-icon'></i>
            <input type="text" 
                   name="search" 
                   placeholder="ابحث بالاسم، البريد، أو الهاتف..." 
                   value="{{ request('search') }}" 
                   class="search-input">
        </div>
        
        @if(!request()->filled('type'))
        <select name="type" class="type-select">
            <option value="">كل الأنواع</option>
            <option value="0" {{ request('type') === '0' ? 'selected' : '' }}>عميل</option>
            <option value="1" {{ request('type') === '1' ? 'selected' : '' }}>مقدم خدمة</option>
            <option value="2" {{ request('type') === '2' ? 'selected' : '' }}>تاجر</option>
        </select>
        @else
            {{-- Keep the type hidden to maintain the filter when searching --}}
            <input type="hidden" name="type" value="{{ request('type') }}">
        @endif
        
        <button type="submit" class="btn-search">
            <i class='bx bx-search'></i>
            <span>بحث</span>
        </button>
        
        @if(request('search') || (request()->filled('type') && !request()->routeIs('admin.users.index')))
            <a href="{{ route('admin.users.index') }}" class="btn-reset">
                <i class='bx bx-x'></i>
                <span>إعادة تعيين</span>
            </a>
        @endif
    </form>
</div>

{{-- Users Table --}}
@if($users->count() > 0)
    <div class="users-table-container">
        <table class="users-table">
            <thead>
                <tr>
                    <th>المستخدم</th>
                    <th>رقم الهاتف</th>
                    <th>النوع</th>
                    <th>الموقع</th>
                    <th>الحالة</th>
                    <th>العمليات</th>
                </tr>
            </thead>
            <tbody>
                @foreach($users as $user)
                <tr onclick="window.location='{{ route('admin.users.show', $user->user_id) }}'">
                    <td>
                        <div class="user-info-cell">
                            <div class="user-avatar-sm">
                                {{ substr($user->full_name, 0, 1) }}
                            </div>
                            <div>
                                <div style="font-weight: 700; color: #1e293b;">{{ $user->full_name }}</div>
                                <div style="font-size: 0.75rem; color: #64748b;">{{ $user->email }}</div>
                            </div>
                        </div>
                    </td>
                    <td>{{ $user->phone ?? 'غير محدد' }}</td>
                    <td>
                        <span class="badge badge-{{ $user->user_type }}">
                            {{ $user->user_type_label }}
                        </span>
                    </td>
                    <td>
                        @if($user->location)
                            <span style="font-size: 0.85rem;">{{ $user->location->governorate }}</span>
                        @else
                            <span class="text-muted">نقص البيانات</span>
                        @endif
                    </td>
                    <td onclick="event.stopPropagation()">
                        <label class="switch-status">
                            <input type="checkbox" 
                                   class="status-toggle-ajax" 
                                   data-id="{{ $user->user_id }}" 
                                   {{ $user->is_active ? 'checked' : '' }}>
                            <span class="slider-status round"></span>
                        </label>
                    </td>
                    <td onclick="event.stopPropagation()">
                        <div style="display: flex; gap: 8px;">
                            <a href="{{ route('admin.users.edit', $user->user_id) }}" class="btn-edit-link" title="تعديل">
                                <i class='bx bx-edit'></i>
                            </a>
                            <form action="{{ route('admin.users.destroy', $user->user_id) }}" method="POST" onsubmit="return confirm('هل أنت متأكد من الحذف؟')">
                                @csrf @method('DELETE')
                                <button type="submit" class="btn-delete-link" title="حذف">
                                    <i class='bx bx-trash'></i>
                                </button>
                            </form>
                        </div>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
@else
    <div class="empty-users">
        <div class="empty-icon"><i class='bx bx-user'></i></div>
        <h3>لا يوجد مستخدمين بهذا النوع</h3>
        <p>قم بإضافة مستخدمين جدد للنظام</p>
    </div>
@endif

<script>
    document.querySelectorAll('.status-toggle-ajax').forEach(toggle => {
        toggle.addEventListener('change', function() {
            const userId = this.dataset.id;
            const status = this.checked ? 1 : 0;
            
            fetch(`/admin/users/${userId}/toggle-status`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'X-CSRF-TOKEN': '{{ csrf_token() }}'
                },
                body: JSON.stringify({ status: status })
            })
            .then(response => response.json())
            .then(data => {
                if(!data.success) {
                    this.checked = !this.checked;
                    alert('حدث خطأ أثناء تحديث الحالة');
                }
            });
        });
    });
</script>

<style>
    .btn-edit-link { color: #4f46e5; font-size: 1.25rem; }
    .btn-delete-link { color: #ef4444; font-size: 1.25rem; background: none; border: none; cursor: pointer; }
</style>

{{-- Pagination --}}
@if($users->hasPages())
<div class="mt-4">
    {{ $users->links() }}
</div>
@endif
@endsection
