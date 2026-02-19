@extends('admin.layouts.app')

@section('title', 'إعدادات التطبيق')

@section('content')

<style>
/* ─── Page Layout ─────────────────────────────────────────────────────────── */
.settings-page {
    max-width: 900px;
    margin: 0 auto;
    padding: 10px 0 40px;
}
.settings-page-header {
    display: flex;
    align-items: center;
    gap: 14px;
    margin-bottom: 30px;
}
.settings-page-header .header-icon {
    width: 52px; height: 52px;
    background: linear-gradient(135deg, #4f46e5, #7c3aed);
    border-radius: 14px;
    display: flex; align-items: center; justify-content: center;
    color: #fff; font-size: 1.6rem;
    flex-shrink: 0;
}
.settings-page-header h1 {
    font-size: 1.5rem; font-weight: 700;
    color: #1e293b; margin: 0;
}
.settings-page-header p {
    margin: 3px 0 0; color: #64748b; font-size: 0.9rem;
}

/* ─── Cards Grid ──────────────────────────────────────────────────────────── */
.settings-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 24px;
}
@media (max-width: 700px) {
    .settings-grid { grid-template-columns: 1fr; }
}

/* ─── Platform Card ───────────────────────────────────────────────────────── */
.platform-card {
    background: #fff;
    border-radius: 18px;
    box-shadow: 0 2px 16px rgba(0,0,0,0.07);
    overflow: hidden;
    border: 1px solid #e8edf5;
    transition: box-shadow 0.2s;
}
.platform-card:hover { box-shadow: 0 6px 28px rgba(0,0,0,0.11); }

.platform-card-header {
    padding: 20px 24px 16px;
    display: flex;
    align-items: center;
    gap: 14px;
    border-bottom: 1px solid #f1f5f9;
}
.platform-logo {
    width: 48px; height: 48px;
    border-radius: 12px;
    display: flex; align-items: center; justify-content: center;
    font-size: 1.7rem;
    flex-shrink: 0;
}
.android-logo { background: #e8f5e9; color: #2e7d32; }
.ios-logo     { background: #f3e8ff; color: #7c3aed; }

.platform-card-header h2 {
    font-size: 1.15rem; font-weight: 700;
    color: #1e293b; margin: 0;
}
.platform-card-header span {
    font-size: 0.8rem; color: #94a3b8; display: block; margin-top: 2px;
}

.platform-card-body { padding: 22px 24px; }

/* ─── Version Input ───────────────────────────────────────────────────────── */
.field-label {
    font-size: 0.85rem; font-weight: 600;
    color: #475569; margin-bottom: 8px; display: block;
    letter-spacing: 0.02em;
}
.version-input-wrap {
    position: relative;
}
.version-input-wrap .version-icon {
    position: absolute;
    right: 14px; top: 50%; transform: translateY(-50%);
    color: #94a3b8; font-size: 1.1rem;
    pointer-events: none;
}
.version-input {
    width: 100%;
    padding: 11px 42px 11px 14px;
    border: 2px solid #e2e8f0;
    border-radius: 10px;
    font-size: 1rem; font-weight: 600;
    color: #1e293b;
    transition: border-color 0.2s, box-shadow 0.2s;
    box-sizing: border-box;
    direction: ltr;
    text-align: left;
}
.version-input:focus {
    outline: none;
    border-color: #4f46e5;
    box-shadow: 0 0 0 3px rgba(79,70,229,0.12);
}

/* ─── Update Type Radio ───────────────────────────────────────────────────── */
.update-type-section {
    margin-top: 20px;
}
.update-type-label {
    font-size: 0.85rem; font-weight: 600;
    color: #475569; margin-bottom: 10px; display: block;
}
.radio-group {
    display: flex;
    flex-direction: column;
    gap: 10px;
}
.radio-option {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    padding: 13px 16px;
    border: 2px solid #e2e8f0;
    border-radius: 12px;
    cursor: pointer;
    transition: all 0.2s;
    position: relative;
}
.radio-option:hover { border-color: #c7d2fe; background: #fafbff; }
.radio-option input[type="radio"] { display: none; }
.radio-option.selected-mandatory {
    border-color: #ef4444;
    background: #fff5f5;
}
.radio-option.selected-optional {
    border-color: #10b981;
    background: #f0fdf4;
}

.radio-custom {
    width: 20px; height: 20px;
    border-radius: 50%;
    border: 2px solid #cbd5e1;
    flex-shrink: 0;
    margin-top: 2px;
    display: flex; align-items: center; justify-content: center;
    transition: all 0.2s;
}
.radio-option.selected-mandatory .radio-custom {
    border-color: #ef4444;
    background: #ef4444;
}
.radio-option.selected-optional .radio-custom {
    border-color: #10b981;
    background: #10b981;
}
.radio-custom::after {
    content: '';
    width: 8px; height: 8px;
    border-radius: 50%;
    background: #fff;
    display: none;
}
.radio-option.selected-mandatory .radio-custom::after,
.radio-option.selected-optional .radio-custom::after { display: block; }

.radio-text strong {
    font-size: 0.9rem; font-weight: 600; color: #1e293b; display: block;
}
.radio-text small { font-size: 0.78rem; color: #64748b; margin-top: 2px; display: block; }

.badge-mandatory {
    position: absolute; left: 14px; top: 50%; transform: translateY(-50%);
    background: #fee2e2; color: #dc2626;
    font-size: 0.72rem; font-weight: 700;
    padding: 3px 8px; border-radius: 20px;
}
.badge-optional {
    position: absolute; left: 14px; top: 50%; transform: translateY(-50%);
    background: #d1fae5; color: #059669;
    font-size: 0.72rem; font-weight: 700;
    padding: 3px 8px; border-radius: 20px;
}

/* ─── Save Button ─────────────────────────────────────────────────────────── */
.settings-footer {
    margin-top: 30px;
    display: flex;
    justify-content: flex-end;
    gap: 12px;
}
.btn-save-settings {
    padding: 12px 32px;
    background: linear-gradient(135deg, #4f46e5, #7c3aed);
    color: #fff;
    border: none;
    border-radius: 12px;
    font-size: 1rem; font-weight: 600;
    cursor: pointer;
    display: flex; align-items: center; gap: 8px;
    transition: opacity 0.2s, transform 0.15s;
    box-shadow: 0 4px 14px rgba(79,70,229,0.35);
}
.btn-save-settings:hover { opacity: 0.92; transform: translateY(-1px); }
.btn-save-settings:active { transform: translateY(0); }

/* ─── Alert ───────────────────────────────────────────────────────────────── */
.settings-alert {
    padding: 14px 18px;
    border-radius: 12px;
    margin-bottom: 22px;
    display: flex; align-items: center; gap: 10px;
    font-size: 0.92rem; font-weight: 500;
}
.settings-alert.success {
    background: #f0fdf4; border: 1px solid #bbf7d0; color: #15803d;
}
.settings-alert.error {
    background: #fff5f5; border: 1px solid #fecaca; color: #dc2626;
}
</style>

<div class="settings-page">

    {{-- Page Header --}}
    <div class="settings-page-header">
        <div class="header-icon"><i class="bx bx-cog"></i></div>
        <div>
            <h1>إعدادات التطبيق</h1>
            <p>إدارة إصدارات التطبيق وإعدادات التحديث لكل منصة</p>
        </div>
    </div>

    {{-- Alerts --}}
    @if(session('success'))
        <div class="settings-alert success">
            <i class="bx bx-check-circle" style="font-size:1.3rem;"></i>
            {{ session('success') }}
        </div>
    @endif
    @if($errors->any())
        <div class="settings-alert error">
            <i class="bx bx-error-circle" style="font-size:1.3rem;"></i>
            <div>
                @foreach($errors->all() as $error)
                    <div>{{ $error }}</div>
                @endforeach
            </div>
        </div>
    @endif

    <form action="{{ route('admin.settings.update') }}" method="POST" id="settingsForm">
        @csrf
        @method('PUT')

        <div class="settings-grid">

            {{-- ═══ Android Card ═══ --}}
            <div class="platform-card">
                <div class="platform-card-header">
                    <div class="platform-logo android-logo">
                        <i class="bx bxl-android"></i>
                    </div>
                    <div>
                        <h2>Android</h2>
                        <span>إعدادات تطبيق أندرويد</span>
                    </div>
                </div>
                <div class="platform-card-body">

                    {{-- Version --}}
                    <label class="field-label">رقم الإصدار الحالي</label>
                    <div class="version-input-wrap">
                        <i class="bx bx-code-alt version-icon"></i>
                        <input type="text"
                               name="android_version"
                               class="version-input"
                               value="{{ old('android_version', $settings->android_version) }}"
                               placeholder="مثال: 1.2.0"
                               required>
                    </div>

                    {{-- Update Type --}}
                    <div class="update-type-section">
                        <span class="update-type-label">نوع التحديث</span>
                        <div class="radio-group" id="android-radio-group">

                            <label class="radio-option {{ $settings->android_update_mandatory ? 'selected-mandatory' : '' }}"
                                   id="android-mandatory-option">
                                <input type="radio" name="android_update_mandatory"
                                       value="mandatory"
                                       {{ $settings->android_update_mandatory ? 'checked' : '' }}>
                                <div class="radio-custom"></div>
                                <div class="radio-text">
                                    <strong>تحديث إجباري</strong>
                                    <small>تظهر رسالة للمستخدم تُلزمه بتحديث التطبيق قبل الاستمرار</small>
                                </div>
                                <span class="badge-mandatory">إجباري</span>
                            </label>

                            <label class="radio-option {{ !$settings->android_update_mandatory ? 'selected-optional' : '' }}"
                                   id="android-optional-option">
                                <input type="radio" name="android_update_mandatory"
                                       value="optional"
                                       {{ !$settings->android_update_mandatory ? 'checked' : '' }}>
                                <div class="radio-custom"></div>
                                <div class="radio-text">
                                    <strong>تحديث اختياري</strong>
                                    <small>يُعلَم المستخدم بوجود تحديث ويمكنه تجاهله والمتابعة</small>
                                </div>
                                <span class="badge-optional">اختياري</span>
                            </label>

                        </div>
                    </div>
                </div>
            </div>

            {{-- ═══ iOS Card ═══ --}}
            <div class="platform-card">
                <div class="platform-card-header">
                    <div class="platform-logo ios-logo">
                        <i class="bx bxl-apple"></i>
                    </div>
                    <div>
                        <h2>iOS</h2>
                        <span>إعدادات تطبيق آبل</span>
                    </div>
                </div>
                <div class="platform-card-body">

                    {{-- Version --}}
                    <label class="field-label">رقم الإصدار الحالي</label>
                    <div class="version-input-wrap">
                        <i class="bx bx-code-alt version-icon"></i>
                        <input type="text"
                               name="ios_version"
                               class="version-input"
                               value="{{ old('ios_version', $settings->ios_version) }}"
                               placeholder="مثال: 1.2.0"
                               required>
                    </div>

                    {{-- Update Type --}}
                    <div class="update-type-section">
                        <span class="update-type-label">نوع التحديث</span>
                        <div class="radio-group" id="ios-radio-group">

                            <label class="radio-option {{ $settings->ios_update_mandatory ? 'selected-mandatory' : '' }}"
                                   id="ios-mandatory-option">
                                <input type="radio" name="ios_update_mandatory"
                                       value="mandatory"
                                       {{ $settings->ios_update_mandatory ? 'checked' : '' }}>
                                <div class="radio-custom"></div>
                                <div class="radio-text">
                                    <strong>تحديث إجباري</strong>
                                    <small>تظهر رسالة للمستخدم تُلزمه بتحديث التطبيق قبل الاستمرار</small>
                                </div>
                                <span class="badge-mandatory">إجباري</span>
                            </label>

                            <label class="radio-option {{ !$settings->ios_update_mandatory ? 'selected-optional' : '' }}"
                                   id="ios-optional-option">
                                <input type="radio" name="ios_update_mandatory"
                                       value="optional"
                                       {{ !$settings->ios_update_mandatory ? 'checked' : '' }}>
                                <div class="radio-custom"></div>
                                <div class="radio-text">
                                    <strong>تحديث اختياري</strong>
                                    <small>يُعلَم المستخدم بوجود تحديث ويمكنه تجاهله والمتابعة</small>
                                </div>
                                <span class="badge-optional">اختياري</span>
                            </label>

                        </div>
                    </div>
                </div>
            </div>

        </div>{{-- end grid --}}

        {{-- Save Button --}}
        <div class="settings-footer">
            <button type="submit" class="btn-save-settings">
                <i class="bx bx-save"></i>
                حفظ الإعدادات
            </button>
        </div>

    </form>
</div>

<script>
    // Interactive radio selection highlight
    function setupRadioGroup(groupId, mandatoryId, optionalId, radioName) {
        const group = document.getElementById(groupId);
        if (!group) return;

        const radios = group.querySelectorAll('input[type="radio"]');
        const mandatoryOption = document.getElementById(mandatoryId);
        const optionalOption  = document.getElementById(optionalId);

        function updateStyles() {
            radios.forEach(radio => {
                const option = radio.closest('.radio-option');
                option.classList.remove('selected-mandatory', 'selected-optional');
                if (radio.checked) {
                    option.classList.add(radio.value === 'mandatory' ? 'selected-mandatory' : 'selected-optional');
                }
            });
        }

        radios.forEach(radio => {
            radio.addEventListener('change', updateStyles);
        });

        // Make the whole label clickable
        [mandatoryOption, optionalOption].forEach(option => {
            option.addEventListener('click', function() {
                const radio = this.querySelector('input[type="radio"]');
                radio.checked = true;
                updateStyles();
            });
        });
    }

    setupRadioGroup('android-radio-group', 'android-mandatory-option', 'android-optional-option', 'android_update_mandatory');
    setupRadioGroup('ios-radio-group', 'ios-mandatory-option', 'ios-optional-option', 'ios_update_mandatory');
</script>

@endsection
