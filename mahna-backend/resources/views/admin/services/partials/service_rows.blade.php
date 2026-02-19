@forelse($services as $service)
    <tr class="service-row">
        <td>{{ $service->id }}</td>
        <td>
            <div class="fw-bold">{{ $service->title }}</div>
            <div class="text-muted small">{{ Str::limit($service->description, 50) }}</div>
        </td>
        <td>
            <span class="formal-badge badge-formal-blue">{{ $service->mainCategory->name ?? '---' }}</span>
            <div class="text-muted small mt-1">{{ $service->subCategory->name ?? '---' }}</div>
        </td>
        <td>
            <div class="fw-600">{{ optional(optional($service->provider)->user)->full_name ?? 'مزود غير معروف' }}</div>
        </td>
        <td>
            <span class="text-primary fw-bold">{{ number_format($service->price) }}</span>
            <small class="text-muted">ج.س</small>
        </td>
        <td class="text-left">
            <div class="d-flex gap-2 justify-content-end">
                <a href="{{ route('admin.services.edit', $service->id) }}" class="btn btn-sm btn-outline-primary" title="تعديل">
                    <i class='bx bx-edit-alt'></i>
                </a>
                <form action="{{ route('admin.services.destroy', $service->id) }}" method="POST" class="d-inline delete-form">
                    @csrf
                    @method('DELETE')
                    <button type="button" class="btn btn-sm btn-outline-danger delete-btn" title="حذف">
                        <i class='bx bx-trash'></i>
                    </button>
                </form>
            </div>
        </td>
    </tr>
@empty
    @if(request()->page == 1 || !request()->ajax())
        <tr>
            <td colspan="6" class="text-center py-5 text-muted">
                <i class='bx bx-info-circle' style="font-size: 2rem; opacity: 0.2; display: block; margin-bottom: 0.5rem;"></i>
                لا توجد خدمات مضافة حالياً في هذه القائمة.
            </td>
        </tr>
    @endif
@endforelse
