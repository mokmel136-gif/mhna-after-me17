@extends('admin.layouts.app')

@section('title', 'إدارة المساعد الذكي')

@section('content')
<link rel="stylesheet" href="{{ asset('css/admin/ai_dashboard.css') }}">

<div class="ai-dashboard-container">
    {{-- Header Section --}}
    <div class="ai-header-card">
        <div class="ai-title-section">
            <h1>إدارة المساعد الذكي</h1>
            <p>تحكم في سلوك الذكاء الاصطناعي، قاعدة المعرفة، وراقب المحادثات من مكان واحد.</p>
        </div>
        
        <div class="ai-status-toggle-card">
            <span class="status-label">حالة المساعد: <span id="status-text">{{ $settings->ai_assistant_enabled ? 'نشط' : 'متوقف' }}</span></span>
            <label class="switch">
                <input type="checkbox" id="unified-ai-toggle" {{ $settings->ai_assistant_enabled ? 'checked' : '' }}>
                <span class="slider round"></span>
            </label>
        </div>
    </div>

    @if(session('success'))
        <div class="alert alert-success mt-3">{{ session('success') }}</div>
    @endif
    @if(session('error'))
        <div class="alert alert-danger mt-3">{{ session('error') }}</div>
    @endif
    @if ($errors->any())
        <div class="alert alert-danger mt-3">
            <ul style="margin:0; padding-right: 20px;">
                @foreach ($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <div class="ai-content-grid">
        {{-- Knowledge Base Section --}}
        <div class="glass-card">
            <div class="card-header">
                <h2><i class="bx bxs-brain"></i> قاعدة المعرفة (Q&A)</h2>
                <button class="btn-premium btn-sm" onclick="openAddModal()">
                    <i class="bx bx-plus"></i> إضافة رد جديد
                </button>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="knowledge-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>السؤال / الكلمة المفتاحية</th>
                                <th>الإجابة</th>
                                <th>العمليات</th>
                            </tr>
                        </thead>
                        <tbody>
                            @forelse($knowledge as $item)
                            <tr>
                                <td>{{ $loop->iteration }}</td>
                                <td style="font-weight: 500;">{{ $item->question }}</td>
                                <td title="{{ $item->answer }}">{{ Str::limit($item->answer, 80) }}</td>
                                <td>
                                    <div style="display: flex; gap: 5px;">
                                        <button class="btn-edit-link" onclick="openEditModal({{ json_encode($item) }})" title="تعديل">
                                            <i class="bx bx-edit"></i>
                                        </button>
                                        <form action="{{ route('admin.ai.knowledge.destroy', $item->id) }}" method="POST" onsubmit="return confirm('هل أنت متأكد من حذف هذا الرد؟')">
                                            @csrf @method('DELETE')
                                            <button type="submit" class="btn-delete-link" title="حذف">
                                                <i class="bx bx-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                            @empty
                            <tr><td colspan="4" class="text-center" style="padding: 20px; color: #94a3b8;">لا توجد سجلات حالياً. أضف أول رد!</td></tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
                <div style="margin-top: 15px;">
                    {{ $knowledge->links() }}
                </div>
            </div>
        </div>

        {{-- Sessions Section --}}
        <div class="glass-card">
            <div class="card-header">
                <h2><i class="bx bxs-chat"></i> آخر جلسات الدردشة</h2>
                <a href="{{ route('admin.ai.sessions.index') }}" class="text-primary" style="font-size: 0.9rem;">مشاهدة الكل</a>
            </div>
            <div class="card-body">
                @forelse($sessions as $session)
                <div class="session-item">
                    <div class="session-info">
                        <div class="session-avatar">
                            <i class="bx bx-user"></i>
                        </div>
                        <div>
                            <span class="session-user-name">{{ $session->user->full_name ?? 'مستخدم' }}</span>
                            <span class="session-time">{{ $session->created_at ? $session->created_at->diffForHumans() : 'غير معروف' }}</span>
                        </div>
                    </div>
                    <a href="{{ route('admin.ai.sessions.show', $session->id) }}" class="btn-view-circle">
                        <i class="bx bx-chevron-left"></i>
                    </a>
                </div>
                @empty
                <p class="text-center text-muted">لا توجد محادثات مسجلة.</p>
                @endforelse
            </div>
        </div>
    </div>
</div>

{{-- ===== Modal: إضافة رد جديد ===== --}}
<div id="addModal" class="ai-modal-overlay" style="display:none;">
    <div class="ai-modal-box">
        <div class="ai-modal-header">
            <h3><i class="bx bx-plus-circle"></i> إضافة رد جديد</h3>
            <button class="ai-modal-close" onclick="closeAddModal()">&times;</button>
        </div>
        <form action="{{ route('admin.ai.knowledge.store') }}" method="POST">
            @csrf
            <div class="ai-modal-body">
                <div class="form-group" style="margin-bottom: 15px;">
                    <label class="form-label" style="font-weight: 600; display: block; margin-bottom: 6px;">
                        السؤال / الكلمة المفتاحية <span style="color:red">*</span>
                    </label>
                    <input type="text" name="question" class="form-input" 
                           placeholder="مثال: ما هي خدمات التطبيق؟" 
                           value="{{ old('question') }}" required
                           style="width:100%; padding: 10px 14px; border: 2px solid #e2e8f0; border-radius: 8px; font-size: 0.95rem;">
                    <small style="color: #718096; font-size: 0.82rem; margin-top: 4px; display: block;">
                        أدخل الكلمة أو الجملة التي سيبحث عنها المستخدم.
                    </small>
                </div>
                <div class="form-group">
                    <label class="form-label" style="font-weight: 600; display: block; margin-bottom: 6px;">
                        الإجابة / الرد <span style="color:red">*</span>
                    </label>
                    <textarea name="answer" class="form-input" rows="5" 
                              placeholder="اكتب الرد الذي سيظهر للمستخدم..." required
                              style="width:100%; padding: 10px 14px; border: 2px solid #e2e8f0; border-radius: 8px; font-size: 0.95rem; resize: vertical;">{{ old('answer') }}</textarea>
                </div>
            </div>
            <div class="ai-modal-footer">
                <button type="button" class="btn-cancel-modal" onclick="closeAddModal()">إلغاء</button>
                <button type="submit" class="btn-save-modal">
                    <i class="bx bx-save"></i> حفظ الرد
                </button>
            </div>
        </form>
    </div>
</div>

{{-- ===== Modal: تعديل رد ===== --}}
<div id="editModal" class="ai-modal-overlay" style="display:none;">
    <div class="ai-modal-box">
        <div class="ai-modal-header">
            <h3><i class="bx bx-edit"></i> تعديل الرد</h3>
            <button class="ai-modal-close" onclick="closeEditModal()">&times;</button>
        </div>
        <form id="editForm" action="" method="POST">
            @csrf
            @method('PUT')
            <div class="ai-modal-body">
                <div class="form-group" style="margin-bottom: 15px;">
                    <label class="form-label" style="font-weight: 600; display: block; margin-bottom: 6px;">
                        السؤال / الكلمة المفتاحية <span style="color:red">*</span>
                    </label>
                    <input type="text" id="editQuestion" name="question" class="form-input" required
                           style="width:100%; padding: 10px 14px; border: 2px solid #e2e8f0; border-radius: 8px; font-size: 0.95rem;">
                </div>
                <div class="form-group">
                    <label class="form-label" style="font-weight: 600; display: block; margin-bottom: 6px;">
                        الإجابة / الرد <span style="color:red">*</span>
                    </label>
                    <textarea id="editAnswer" name="answer" class="form-input" rows="5" required
                              style="width:100%; padding: 10px 14px; border: 2px solid #e2e8f0; border-radius: 8px; font-size: 0.95rem; resize: vertical;"></textarea>
                </div>
            </div>
            <div class="ai-modal-footer">
                <button type="button" class="btn-cancel-modal" onclick="closeEditModal()">إلغاء</button>
                <button type="submit" class="btn-save-modal">
                    <i class="bx bx-save"></i> حفظ التغييرات
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    // ─── Toggle AI ────────────────────────────────────────────────────────────
    document.getElementById('unified-ai-toggle').addEventListener('change', function() {
        const isEnabled = this.checked;
        const statusText = document.getElementById('status-text');
        
        fetch('{{ route("admin.ai.toggle") }}', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'X-CSRF-TOKEN': '{{ csrf_token() }}'
            },
            body: JSON.stringify({ enabled: isEnabled })
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                statusText.innerText = data.status ? 'نشط' : 'متوقف';
                statusText.style.color = data.status ? '#10b981' : '#ef4444';
            }
        });
    });

    // ─── Add Modal ────────────────────────────────────────────────────────────
    function openAddModal() {
        document.getElementById('addModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }
    function closeAddModal() {
        document.getElementById('addModal').style.display = 'none';
        document.body.style.overflow = '';
    }

    // ─── Edit Modal ───────────────────────────────────────────────────────────
    function openEditModal(item) {
        document.getElementById('editQuestion').value = item.question;
        document.getElementById('editAnswer').value   = item.answer;
        document.getElementById('editForm').action    = '/admin/ai/knowledge/' + item.id;
        document.getElementById('editModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }
    function closeEditModal() {
        document.getElementById('editModal').style.display = 'none';
        document.body.style.overflow = '';
    }

    // Close modals on overlay click
    document.getElementById('addModal').addEventListener('click', function(e) {
        if (e.target === this) closeAddModal();
    });
    document.getElementById('editModal').addEventListener('click', function(e) {
        if (e.target === this) closeEditModal();
    });

    // Auto-open add modal if there were validation errors (for add form)
    @if($errors->any() && old('question'))
        openAddModal();
    @endif
</script>

<style>
    /* ─── Modal Styles ─────────────────────────────────────────────────────── */
    .ai-modal-overlay {
        position: fixed; inset: 0;
        background: rgba(0,0,0,0.55);
        z-index: 9999;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
        backdrop-filter: blur(3px);
    }
    .ai-modal-box {
        background: #fff;
        border-radius: 16px;
        width: 100%;
        max-width: 560px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.25);
        overflow: hidden;
        animation: modalIn 0.25s ease;
    }
    @keyframes modalIn {
        from { transform: translateY(-20px); opacity: 0; }
        to   { transform: translateY(0);     opacity: 1; }
    }
    .ai-modal-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 18px 22px;
        background: linear-gradient(135deg, #4f46e5, #7c3aed);
        color: #fff;
    }
    .ai-modal-header h3 { margin: 0; font-size: 1.1rem; display: flex; align-items: center; gap: 8px; }
    .ai-modal-close {
        background: rgba(255,255,255,0.2);
        border: none;
        color: #fff;
        width: 30px; height: 30px;
        border-radius: 50%;
        font-size: 1.2rem;
        cursor: pointer;
        display: flex; align-items: center; justify-content: center;
        transition: background 0.2s;
    }
    .ai-modal-close:hover { background: rgba(255,255,255,0.35); }
    .ai-modal-body { padding: 22px; }
    .ai-modal-footer {
        display: flex;
        justify-content: flex-end;
        gap: 10px;
        padding: 16px 22px;
        background: #f8fafc;
        border-top: 1px solid #e2e8f0;
    }
    .btn-cancel-modal {
        padding: 9px 20px;
        border: 2px solid #e2e8f0;
        background: #fff;
        border-radius: 8px;
        cursor: pointer;
        font-size: 0.9rem;
        color: #64748b;
        transition: all 0.2s;
    }
    .btn-cancel-modal:hover { background: #f1f5f9; }
    .btn-save-modal {
        padding: 9px 22px;
        background: linear-gradient(135deg, #4f46e5, #7c3aed);
        color: #fff;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 0.9rem;
        display: flex; align-items: center; gap: 6px;
        transition: opacity 0.2s;
    }
    .btn-save-modal:hover { opacity: 0.9; }

    /* ─── Table & Buttons ──────────────────────────────────────────────────── */
    .btn-edit-link, .btn-delete-link {
        background: none; border: none; cursor: pointer; font-size: 1.25rem; padding: 4px 6px; border-radius: 6px; transition: background 0.2s;
    }
    .btn-edit-link { color: #4f46e5; }
    .btn-edit-link:hover { background: #ede9fe; }
    .btn-delete-link { color: #ef4444; }
    .btn-delete-link:hover { background: #fee2e2; }
    .btn-view-circle {
        width: 32px; height: 32px; border-radius: 50%;
        background: #f1f5f9; display: flex; align-items: center; justify-content: center;
        color: #475569; text-decoration: none;
    }
    .btn-view-circle:hover { background: #e2e8f0; }
    .btn-premium.btn-sm {
        padding: 7px 16px; font-size: 0.88rem;
        display: inline-flex; align-items: center; gap: 5px;
    }
</style>
@endsection
