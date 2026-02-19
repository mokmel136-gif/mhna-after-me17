@extends('admin.layouts.app')

@push('styles')
<style>
/* ─── Modern Scrollable Table Design ─── */
.services-container {
    background: #fff;
    border-radius: 16px;
    box-shadow: 0 4px 24px rgba(0,0,0,0.06);
    border: 1px solid #edf2f7;
    overflow: hidden;
    display: flex;
    flex-direction: column;
    max-height: calc(100vh - 250px); /* Adjust based on your header/footer */
}

.table-scroll-area {
    overflow-y: auto;
    flex-grow: 1;
    position: relative;
}

.formal-table {
    width: 100%;
    border-collapse: collapse;
    text-align: right;
}

.formal-table thead th {
    position: sticky;
    top: 0;
    background: #f8fafc;
    z-index: 10;
    padding: 16px 20px;
    font-size: 0.85rem;
    font-weight: 700;
    color: #475569;
    text-transform: uppercase;
    letter-spacing: 0.05em;
    border-bottom: 2px solid #e2e8f0;
}

.formal-table tbody tr {
    border-bottom: 1px solid #f1f5f9;
    transition: background 0.2s;
}

.formal-table tbody tr:hover {
    background: #fbfcfe;
}

.formal-table td {
    padding: 16px 20px;
    vertical-align: middle;
}

/* Custom Scrollbar */
.table-scroll-area::-webkit-scrollbar {
    width: 8px;
}
.table-scroll-area::-webkit-scrollbar-track {
    background: #f1f5f9;
}
.table-scroll-area::-webkit-scrollbar-thumb {
    background: #cbd5e1;
    border-radius: 10px;
}
.table-scroll-area::-webkit-scrollbar-thumb:hover {
    background: #94a3b8;
}

/* Status Badges */
.formal-badge {
    padding: 4px 10px;
    border-radius: 6px;
    font-size: 0.75rem;
    font-weight: 600;
}
.badge-formal-blue { background: #e0f2fe; color: #0369a1; }

.loading-trigger {
    padding: 20px;
    text-align: center;
    color: #64748b;
    font-size: 0.9rem;
}

.spinner {
    display: inline-block;
    width: 20px;
    height: 20px;
    border: 3px solid rgba(79,70,229,0.2);
    border-radius: 50%;
    border-top-color: #4f46e5;
    animation: spin 1s ease-in-out infinite;
    margin-left: 10px;
    vertical-align: middle;
}
@keyframes spin { to { transform: rotate(360deg); } }

.text-left { text-align: left; }
.fw-600 { font-weight: 600; }
</style>
@endpush

@section('content')
<div class="formal-breadcrumb" style="margin-bottom: 20px;">
    <a href="{{ route('admin.dashboard') }}">الرئيسية</a>
    <span>/</span>
    <span>إدارة الخدمات</span>
</div>

<div class="formal-page-header" style="margin-bottom: 25px; display: flex; justify-content: space-between; align-items: center;">
    <div>
        <h1 style="font-size: 1.6rem; font-weight: 800; color: #1e293b; margin-bottom: 4px;">عروض الخدمات</h1>
        <p style="color: #64748b; font-size: 0.95rem;">استعراض وإدارة جميع الخدمات المقدمة وسرعة الوصول للمزودين</p>
    </div>
    <a href="{{ route('admin.services.create') }}" class="btn-save" style="text-decoration: none; display: flex; align-items: center; gap: 8px;">
        <i class='bx bx-plus-circle' style="font-size: 1.2rem;"></i> إضافة خدمة
    </a>
</div>

@if(session('success'))
    <div id="successAlert" style="background: #f0fdf4; border: 1px solid #bbf7d0; color: #15803d; padding: 12px 20px; border-radius: 12px; margin-bottom: 20px; display: flex; align-items: center; gap: 10px;">
        <i class='bx bx-check-circle' style="font-size: 1.3rem;"></i>
        {{ session('success') }}
    </div>
@endif

<div class="services-container">
    <div class="table-scroll-area" id="scrollContainer">
        <table class="formal-table">
            <thead>
                <tr>
                    <th width="8%"># المعرف</th>
                    <th width="28%">عنوان الخدمة</th>
                    <th width="20%">التصنيف</th>
                    <th width="18%">المزود</th>
                    <th width="12%">السعر</th>
                    <th width="14%" class="text-left">العمليات</th>
                </tr>
            </thead>
            <tbody id="servicesList">
                @include('admin.services.partials.service_rows', ['services' => $services])
            </tbody>
        </table>
        
        <div id="loadingIndicator" class="loading-trigger" style="display: none;">
            <div class="spinner"></div>
            جاري تحميل المزيد من الخدمات...
        </div>
        
        <div id="noMoreData" class="loading-trigger" style="display: none; border-top: 1px solid #f1f5f9;">
            <i class='bx bx-check-double'></i> تم تحميل جميع الخدمات
        </div>
    </div>
</div>

<script>
    let page = 1;
    let loading = false;
    let hasMore = {{ $services->hasMorePages() ? 'true' : 'false' }};
    const scrollContainer = document.getElementById('scrollContainer');
    const servicesList = document.getElementById('servicesList');
    const loadingIndicator = document.getElementById('loadingIndicator');
    const noMoreData = document.getElementById('noMoreData');

    // Detect when user scrolls near the bottom of the table
    scrollContainer.addEventListener('scroll', function() {
        if (loading || !hasMore) return;

        // If user is near the bottom (100px threshold)
        if (scrollContainer.scrollTop + scrollContainer.clientHeight >= scrollContainer.scrollHeight - 100) {
            loadMoreServices();
        }
    });

    function loadMoreServices() {
        loading = true;
        page++;
        loadingIndicator.style.display = 'block';

        fetch('{{ route("admin.services.index") }}?page=' + page, {
            headers: {
                'X-Requested-With': 'XMLHttpRequest'
            }
        })
        .then(response => response.json())
        .then(data => {
            servicesList.insertAdjacentHTML('beforeend', data.html);
            hasMore = data.hasMore;
            loading = false;
            loadingIndicator.style.display = 'none';

            if (!hasMore) {
                noMoreData.style.display = 'block';
            }
            
            // Re-attach delete listeners to new rows
            attachDeleteListeners();
        })
        .catch(error => {
            console.error('Error loading more services:', error);
            loading = false;
            loadingIndicator.style.display = 'none';
        });
    }

    // Modern delete confirmation
    function attachDeleteListeners() {
        document.querySelectorAll('.delete-btn').forEach(btn => {
            btn.onclick = function(e) {
                if (confirm('هل أنت متأكد من رغبتك في حذف هذه الخدمة نهائياً؟')) {
                    this.closest('form').submit();
                }
            };
        });
    }

    // Initial attach
    attachDeleteListeners();

    // Auto-hide alert
    const alert = document.getElementById('successAlert');
    if (alert) {
        setTimeout(() => alert.style.opacity = '0', 3000);
        setTimeout(() => alert.remove(), 3500);
    }
</script>
@endsection
