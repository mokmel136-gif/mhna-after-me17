@extends('admin.layouts.app')

@section('title', 'الشكاوي والاقتراحات')

@section('content')
<div class="page-header">
    <h1 class="page-title">الشكاوي والاقتراحات</h1>
</div>

<div class="content-card">
    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr>
                    <th>المستخدم</th>
                    <th>النوع</th>
                    <th>الموضوع</th>
                    <th>الحالة</th>
                    <th>التاريخ</th>
                    <th style="text-align: left;">الإجراءات</th>
                </tr>
            </thead>
            <tbody>
                @forelse($complaints as $complaint)
                <tr>
                    <td>
                        <strong>{{ $complaint->user->full_name ?? 'مستخدم غير معروف' }}</strong><br>
                        <small class="text-muted">{{ $complaint->user->phone ?? '-' }}</small>
                    </td>
                    <td>
                        <span class="badge {{ $complaint->type === 'suggestion' ? 'badge-info' : 'badge-danger' }}">
                            {{ $complaint->type === 'suggestion' ? 'اقتراح' : 'شكوى' }}
                        </span>
                    </td>
                    <td>
                        <strong>{{ $complaint->subject }}</strong>
                        <div style="font-size: 0.85rem; color: #64748b; margin-top: 4px;">{{ Str::limit($complaint->message, 50) }}</div>
                    </td>
                    <td>
                        <span class="status-badge status-{{ $complaint->status }}">
                            @if($complaint->status === 'pending') قيد الانتظار
                            @elseif($complaint->status === 'processing') جاري المعالجة
                            @elseif($complaint->status === 'resolved') تم الحل
                            @elseif($complaint->status === 'ignored') تم التجاهل
                            @else {{ $complaint->status }} @endif
                        </span>
                    </td>
                    <td>{{ $complaint->created_at->format('Y-m-d') }}</td>
                    <td style="text-align: left;">
                        <button type="button" class="link-edit" onclick="viewComplaint({{ $complaint }})">عرض</button>
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="6" style="text-align: center; padding: 40px;">لا توجد شكاوي أو اقتراحات حالياً.</td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>
    <div class="p-4">
        {{ $complaints->links() }}
    </div>
</div>

{{-- Complaint Detail Modal --}}
<div id="complaintModal" class="modal-overlay" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; align-items: center; justify-content: center;">
    <div class="glass-card" style="width: 600px; max-width: 95%; padding: 30px; border-radius: 20px; overflow-y: auto; max-height: 90vh;">
        <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 20px;">
            <h3>تفاصيل <span id="modalType"></span></h3>
            <button onclick="closeComplaintModal()" style="background: none; border: none; font-size: 1.5rem; cursor: pointer;">&times;</button>
        </div>
        
        <div style="margin-bottom: 20px;">
            <div style="font-weight: 700; color: #1e293b; margin-bottom: 5px;">الموضوع:</div>
            <div id="modalSubject" style="background: #f8fafc; padding: 12px; border-radius: 10px;"></div>
        </div>

        <div style="margin-bottom: 20px;">
            <div style="font-weight: 700; color: #1e293b; margin-bottom: 5px;">الرسالة:</div>
            <div id="modalMessage" style="background: #f8fafc; padding: 15px; border-radius: 10px; line-height: 1.6; white-space: pre-wrap;"></div>
        </div>

        <form id="updateStatusForm" method="POST" action="">
            @csrf
            <div style="margin-bottom: 25px;">
                <label style="display: block; margin-bottom: 8px; font-weight: 600;">تحديث الحالة:</label>
                <select name="status" class="form-input" style="width: 100%; padding: 10px; border-radius: 10px; border: 1px solid #ddd;">
                    <option value="pending">قيد الانتظار</option>
                    <option value="processing">جاري المعالجة</option>
                    <option value="resolved">تم الحل</option>
                    <option value="ignored">تجاهل</option>
                </select>
            </div>
            <div style="display: flex; gap: 10px; justify-content: flex-end;">
                <button type="button" onclick="closeComplaintModal()" class="btn-save" style="background-color: #94a3b8; color: white;">إغلاق</button>
                <button type="submit" class="btn-save" style="background-color: #4f46e5; color: white;">حفظ التغييرات</button>
            </div>
        </form>
    </div>
</div>

<script>
    function viewComplaint(complaint) {
        document.getElementById('modalType').innerText = complaint.type === 'suggestion' ? 'الاقتراح' : 'الشكوى';
        document.getElementById('modalSubject').innerText = complaint.subject;
        document.getElementById('modalMessage').innerText = complaint.message;
        
        const form = document.getElementById('updateStatusForm');
        form.action = '/admin/complaints/' + complaint.id + '/status';
        form.querySelector('select[name="status"]').value = complaint.status;
        
        document.getElementById('complaintModal').style.display = 'flex';
    }

    function closeComplaintModal() {
        document.getElementById('complaintModal').style.display = 'none';
    }
</script>

<style>
    .badge { padding: 4px 10px; border-radius: 8px; font-size: 0.8rem; font-weight: 600; }
    .badge-info { background-color: #e0f2fe; color: #0369a1; }
    .badge-danger { background-color: #fee2e2; color: #b91c1c; }
    .status-badge { padding: 4px 10px; border-radius: 20px; font-size: 0.8rem; font-weight: 600; }
    .status-pending { background-color: #fef3c7; color: #92400e; }
    .status-processing { background-color: #e0f2fe; color: #0369a1; }
    .status-resolved { background-color: #d1fae5; color: #065f46; }
    .status-ignored { background-color: #f1f5f9; color: #475569; }
</style>
@endsection
