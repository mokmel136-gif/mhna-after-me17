@extends('admin.layouts.app')

@section('title', 'طلبات الانضمام')

@section('content')
<div class="page-header">
    <h1 class="page-title">طلبات الانضمام (مقدمو الخدمات والتجار)</h1>
</div>

<div class="content-card">
    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr>
                    <th>المستخدم</th>
                    <th>النوع</th>
                    <th>التفاصيل</th>
                    <th>رقم الهاتف</th>
                    <th>التاريخ</th>
                    <th style="text-align: left;">الإجراءات</th>
                </tr>
            </thead>
            <tbody>
                @forelse($requests as $user)
                <tr>
                    <td>
                        <strong>{{ $user->full_name }}</strong><br>
                        <small class="text-muted">{{ $user->email }}</small>
                    </td>
                    <td>
                        <span class="badge {{ $user->user_type == 1 ? 'badge-info' : 'badge-warning' }}">
                            {{ $user->user_type_label }}
                        </span>
                    </td>
                    <td>
                        @if($user->user_type == 1 && $user->serviceProvider)
                            <div style="font-size: 0.85rem;">
                                <strong>المهنة:</strong> {{ $user->serviceProvider->mainCategory->name ?? 'غير محدد' }}<br>
                                <strong>الخبرة:</strong> {{ $user->serviceProvider->experience_years }} سنة
                            </div>
                        @elseif($user->user_type == 2 && $user->seller)
                            <div style="font-size: 0.85rem;">
                                <strong>المتجر:</strong> {{ $user->seller->shop_name }}<br>
                                <strong>السجل:</strong> {{ $user->seller->commercial_register ?? 'لا يوجد' }}
                            </div>
                        @endif
                    </td>
                    <td>{{ $user->phone }}</td>
                    <td>{{ $user->created_at ? $user->created_at->format('Y-m-d') : '-' }}</td>
                    <td style="text-align: left;">
                        <div style="display: flex; gap: 8px; justify-content: flex-end;">
                            <form action="{{ route('admin.join-requests.approve', $user->user_id) }}" method="POST">
                                @csrf
                                <button type="submit" class="btn-save" style="background-color: #10b981; padding: 6px 14px;">قبول</button>
                            </form>
                            
                            <button type="button" class="btn-save" 
                                    style="background-color: #ef4444; padding: 6px 14px;"
                                    onclick="openRejectModal({{ $user->user_id }}, '{{ $user->full_name }}')">
                                رفض
                            </button>
                        </div>
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="6" style="text-align: center; padding: 40px;">لا توجد طلبات انضمام حالياً.</td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>
    <div class="p-4">
        {{ $requests->links() }}
    </div>
</div>

{{-- Reject Modal --}}
<div id="rejectModal" class="modal-overlay" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; align-items: center; justify-content: center;">
    <div class="glass-card" style="width: 400px; padding: 30px; border-radius: 20px;">
        <h3 style="margin-bottom: 20px;">رفض طلب <span id="rejectUserName"></span></h3>
        <form id="rejectForm" method="POST">
            @csrf
            <div style="margin-bottom: 20px;">
                <label style="display: block; margin-bottom: 8px;">سبب الرفض (اختياري)</label>
                <textarea name="reason" rows="3" style="width: 100%; padding: 10px; border-radius: 10px; border: 1px solid #ddd;"></textarea>
            </div>
            <div style="display: flex; gap: 10px; justify-content: flex-end;">
                <button type="button" onclick="closeRejectModal()" class="btn-save" style="background-color: #94a3b8; color: white;">إلغاء</button>
                <button type="submit" class="btn-save" style="background-color: #ef4444; color: white;">تأكيد الرفض</button>
            </div>
        </form>
    </div>
</div>

<script>
    function openRejectModal(userId, userName) {
        document.getElementById('rejectUserName').innerText = userName;
        document.getElementById('rejectForm').action = '/admin/join-requests/' + userId + '/reject';
        document.getElementById('rejectModal').style.display = 'flex';
    }
    function closeRejectModal() {
        document.getElementById('rejectModal').style.display = 'none';
    }
</script>

<style>
    .badge { padding: 4px 10px; border-radius: 8px; font-size: 0.8rem; font-weight: 600; }
    .badge-info { background-color: #e0f2fe; color: #0369a1; }
    .badge-warning { background-color: #fef3c7; color: #92400e; }
    .text-muted { color: #64748b; }
</style>
@endsection
