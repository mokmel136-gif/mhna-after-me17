<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use App\Models\User;
use App\Models\UserPassword;
use App\Models\Seller;

class AuthController extends Controller
{
    /**
     * تسجيل مستخدم جديد (Register)
     * POST /api/register
     */
    public function register(Request $request)
    {
        // التحقق من صحة البيانات
        $validator = Validator::make($request->all(), [
            'full_name'    => 'nullable|string|max:255',
            'email'        => 'required|email|unique:users,email',
            'phone'        => 'nullable|string|max:20',
            'password'     => 'required|string|min:8|confirmed', // يتطلب password_confirmation
            'user_type'    => 'nullable|integer|in:0,1,2',       // 0=customer, 1=provider, 2=seller
            'location_id'  => 'nullable|integer|exists:locations,id',
        ], [
            'full_name.required'  => 'الاسم الكامل مطلوب',
            'email.required'      => 'البريد الإلكتروني مطلوب',
            'email.email'         => 'صيغة البريد الإلكتروني غير صحيحة',
            'email.unique'        => 'البريد الإلكتروني مسجل مسبقاً',
            'password.required'   => 'كلمة المرور مطلوبة',
            'password.min'        => 'كلمة المرور يجب أن تكون 8 أحرف على الأقل',
            'password.confirmed'  => 'كلمة المرور غير متطابقة',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status'  => false,
                'message' => 'خطأ في البيانات المدخلة',
                'errors'  => $validator->errors(),
            ], 422);
        }

        try {
            // إنشاء المستخدم - استخدام اسم افتراضي إذا لم يُرسل
            $fullName = $request->full_name;
            if (empty($fullName)) {
                $fullName = explode('@', $request->email)[0]; // استخدام الجزء قبل @ كاسم مؤقت
            }

            $userType = $request->user_type ?? User::TYPE_CUSTOMER;

            $user = User::create([
                'full_name'   => $fullName,
                'email'       => $request->email,
                'phone'       => $request->phone,
                'user_type'   => $userType,
                'location_id' => $request->location_id ?? 1,
            ]);

            // إنشاء كلمة المرور في الجدول المنفصل
            UserPassword::create([
                'user_id'       => $user->user_id,
                'password_hash' => Hash::make($request->password),
            ]);

            // إذا كان المستخدم تاجراً، إنشاء سجل متجر فارغ تلقائياً
            if ($userType == User::TYPE_SELLER) {
                Seller::create([
                    'user_id' => $user->user_id,
                ]);
            }

            // إنشاء token باستخدام Sanctum
            $token = $user->createToken('auth_token')->plainTextToken;

            // تحميل العلاقات المرتبطة
            $user->load('location');

            return response()->json([
                'status'  => true,
                'message' => 'تم إنشاء الحساب بنجاح',
                'data'    => [
                    'user'  => $this->formatUserResponse($user),
                    'token' => $token,
                ],
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'status'  => false,
                'message' => 'حدث خطأ أثناء إنشاء الحساب',
                'error'   => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * تسجيل الدخول (Login)
     * POST /api/login
     */
    public function login(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email'    => 'required|email',
            'password' => 'required|string',
        ], [
            'email.required'    => 'البريد الإلكتروني مطلوب',
            'email.email'       => 'صيغة البريد الإلكتروني غير صحيحة',
            'password.required' => 'كلمة المرور مطلوبة',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status'  => false,
                'message' => 'خطأ في البيانات المدخلة',
                'errors'  => $validator->errors(),
            ], 422);
        }

        // البحث عن المستخدم
        $user = User::where('email', $request->email)->first();

        if (!$user) {
            return response()->json([
                'status'  => false,
                'message' => 'البريد الإلكتروني غير مسجل',
            ], 401);
        }

        // التحقق من كلمة المرور من الجدول المنفصل
        $userPassword = UserPassword::where('user_id', $user->user_id)->first();

        if (!$userPassword || !Hash::check($request->password, $userPassword->password_hash)) {
            return response()->json([
                'status'  => false,
                'message' => 'كلمة المرور غير صحيحة',
            ], 401);
        }

        // التحقق من حالة الحساب
        if (!$user->is_active) {
            return response()->json([
                'status'  => false,
                'message' => 'حسابك غير مفعل. يرجى الانتظار حتى تتم الموافقة.',
            ], 403);
        }

        // حذف التوكنات القديمة (لتسجيل دخول واحد فقط)
        $user->tokens()->delete();

        // إنشاء token جديد
        $token = $user->createToken('auth_token')->plainTextToken;

        // تحميل العلاقات
        $user->load('location');

        return response()->json([
            'status'  => true,
            'message' => 'تم تسجيل الدخول بنجاح',
            'data'    => [
                'user'  => $this->formatUserResponse($user),
                'token' => $token,
            ],
        ]);
    }

    /**
     * تسجيل الخروج (Logout)
     * POST /api/logout
     */
    public function logout(Request $request)
    {
        // حذف التوكن الحالي
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'status'  => true,
            'message' => 'تم تسجيل الخروج بنجاح',
        ]);
    }

    /**
     * جلب بيانات المستخدم الحالي (Profile)
     * GET /api/user
     */
    public function user(Request $request)
    {
        $user = $request->user();
        $user->load('location');

        return response()->json([
            'status' => true,
            'data'   => $this->formatUserResponse($user),
        ]);
    }

    /**
     * تحديث بيانات المستخدم (Update Profile)
     * PUT /api/user/update
     */
    public function updateProfile(Request $request)
    {
        $user = $request->user();

        $validator = Validator::make($request->all(), [
            'full_name'           => 'sometimes|string|max:255',
            'phone'               => 'sometimes|nullable|string|max:20',
            'location_id'         => 'sometimes|nullable|integer|exists:locations,id',
            'address_description' => 'sometimes|nullable|string|max:500',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status'  => false,
                'message' => 'خطأ في البيانات المدخلة',
                'errors'  => $validator->errors(),
            ], 422);
        }

        $user->update($request->only([
            'full_name', 'phone', 'location_id', 'address_description',
        ]));

        $user->refresh();
        $user->load('location');

        return response()->json([
            'status'  => true,
            'message' => 'تم تحديث البيانات بنجاح',
            'data'    => $this->formatUserResponse($user),
        ]);
    }

    /**
     * تغيير كلمة المرور (Change Password)
     * PUT /api/user/change-password
     */
    public function changePassword(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'current_password' => 'required|string',
            'new_password'     => 'required|string|min:8|confirmed',
        ], [
            'current_password.required' => 'كلمة المرور الحالية مطلوبة',
            'new_password.required'     => 'كلمة المرور الجديدة مطلوبة',
            'new_password.min'          => 'كلمة المرور يجب أن تكون 8 أحرف على الأقل',
            'new_password.confirmed'    => 'كلمة المرور الجديدة غير متطابقة',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status'  => false,
                'message' => 'خطأ في البيانات المدخلة',
                'errors'  => $validator->errors(),
            ], 422);
        }

        $user = $request->user();
        $userPassword = UserPassword::where('user_id', $user->user_id)->first();

        // التحقق من كلمة المرور الحالية
        if (!$userPassword || !Hash::check($request->current_password, $userPassword->password_hash)) {
            return response()->json([
                'status'  => false,
                'message' => 'كلمة المرور الحالية غير صحيحة',
            ], 401);
        }

        // تحديث كلمة المرور
        $userPassword->update([
            'password_hash' => Hash::make($request->new_password),
        ]);

        return response()->json([
            'status'  => true,
            'message' => 'تم تغيير كلمة المرور بنجاح',
        ]);
    }

    /**
     * تنسيق بيانات المستخدم للاستجابة
     */
    private function formatUserResponse(User $user): array
    {
        return [
            'user_id'             => $user->user_id,
            'full_name'           => $user->full_name,
            'email'               => $user->email,
            'phone'               => $user->phone,
            'user_type'           => $user->user_type,
            'user_type_label'     => $user->user_type_label,
            'is_active'           => $user->is_active,
            'approval_status'     => $user->approval_status,
            'location_id'         => $user->location_id,
            'address_description' => $user->address_description,
            'location'            => $user->location ? $user->location->governorate . ' - ' . $user->location->district : null,
        ];
    }

    /**
     * جلب قائمة المواقع (المحافظات)
     * GET /api/locations
     */
    public function getLocations()
    {
        // نريد عرض المحافظة - المديرية
        $locations = \App\Models\Location::select('id', 'governorate', 'district')->get();
        return response()->json([
            'status' => true,
            'data'   => $locations
        ]);
    }
}
