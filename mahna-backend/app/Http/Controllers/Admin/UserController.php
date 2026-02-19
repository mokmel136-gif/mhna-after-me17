<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\ServiceProvider;
use App\Models\Seller as Vendor; // Alias Seller as Vendor to match previous code usage
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use App\Models\UserPassword;

class UserController extends Controller
{
    /**
     * Display a listing of the users.
     */
    public function index(Request $request)
    {
        $query = User::query();

        // تصفية حسب نوع المستخدم
        if ($request->filled('type')) {
            $query->where('user_type', $request->type);
        }

        // بحث بالاسم، البريد، أو رقم الهاتف
        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('full_name', 'like', '%' . $search . '%')
                  ->orWhere('email', 'like', '%' . $search . '%')
                  ->orWhere('phone', 'like', '%' . $search . '%');
            });
        }

        $users = $query->with(['location', 'seller'])->orderBy('user_id', 'desc')->paginate(15);

        return view('admin.users.index', compact('users'));
    }

    /**
     * Show the form for creating a new user.
     */
    public function create()
    {
        $mainCategories = \App\Models\MainCategory::all();
        $locations = \App\Models\Location::all();
        return view('admin.users.create', compact('mainCategories', 'locations'));
    }

    /**
     * Store a newly created user in storage.
     */
    public function store(Request $request)
    {
        // التحقق من المدخلات الأساسية
        $request->validate([
            'full_name' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users',
            'phone' => 'required|string|max:20',
            'password' => 'required|string|min:8',
            'user_type' => 'required|in:admin,customer,provider,vendor',
            
            // تحقق شرطي لمقدم الخدمة
            'main_category_id' => 'required_if:user_type,provider|nullable|exists:main_categories,id',
            'experience_years' => 'nullable|integer|min:0',
            
            // تحقق شرطي للتاجر
            'shop_name' => 'required_if:user_type,vendor|nullable|string|max:255',
            'shop_image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
        ]);

        $typeMap = [
            'admin' => User::TYPE_ADMIN,
            'customer' => User::TYPE_CUSTOMER,
            'provider' => User::TYPE_PROVIDER,
            'vendor' => User::TYPE_SELLER,
        ];
        
        $userType = $typeMap[$request->user_type] ?? User::TYPE_CUSTOMER;

        // بدء معاملة قاعدة البيانات لضمان تكامل البيانات
        \Illuminate\Support\Facades\DB::beginTransaction();

        try {
            // 1. إنشاء المستخدم (بدون كلمة مرور في جدول users)
            // التأكد من وجود موقع افتراضي
            $defaultLocation = \App\Models\Location::first();
            if (!$defaultLocation) {
                 $defaultLocation = \App\Models\Location::create([
                     'governorate' => 'صنعاء',
                     'district' => 'الامانة'
                 ]);
            }

            $user = User::create([
                'full_name' => $request->full_name,
                'email' => $request->email,
                'phone' => $request->phone,
                'user_type' => $userType,
                'location_id' => $request->location_id,
                'address_description' => $request->address_description,
                'approval_status' => User::STATUS_APPROVED,
                'is_active' => true,
            ]);

            // 2. إنشاء كلمة المرور في الجدول المنفصل
            UserPassword::create([
                'user_id' => $user->user_id,
                'password_hash' => Hash::make($request->password),
            ]);

            // 3. إضافة بيانات الدور (Role Data) - باستخدام البيانات المدخلة
            if ($userType === User::TYPE_PROVIDER) {
                ServiceProvider::create([
                    'user_id' => $user->user_id,
                    'main_category_id' => $request->main_category_id,
                    'bio' => $request->bio,
                    'experience_years' => $request->experience_years ?? 0,
                    'is_available' => true,
                    'rating_average' => 0,
                ]);
            } elseif ($userType === User::TYPE_SELLER) {
                $shopImagePath = null;
                if ($request->hasFile('shop_image')) {
                    $shopImagePath = $request->file('shop_image')->store('shops', 'public');
                }

                Vendor::create([
                    'user_id' => $user->user_id,
                    'shop_name' => $request->shop_name ?? ($request->full_name . ' Shop'),
                    'shop_description' => $request->shop_description,
                    'commercial_register' => $request->commercial_register,
                    'shop_image' => $shopImagePath
                ]);
            }

            \Illuminate\Support\Facades\DB::commit();

            return redirect()->route('admin.users.index')->with('success', 'تم إنشاء المستخدم بنجاح مع البيانات المرتبطة.');

        } catch (\Exception $e) {
            \Illuminate\Support\Facades\DB::rollBack();
            return back()->with('error', 'حدث خطأ أثناء إنشاء المستخدم: ' . $e->getMessage())->withInput();
        }
    }

    /**
     * Show the form for editing the specified user.
     */
    public function edit($id)
    {
        $user = User::with(['location', 'serviceProvider', 'seller'])->findOrFail($id);
        $mainCategories = \App\Models\MainCategory::all();
        $locations = \App\Models\Location::all();
        
        return view('admin.users.edit', compact('user', 'mainCategories', 'locations'));
    }

    /**
     * Update the specified user in storage.
     */
    public function update(Request $request, $id)
    {
        $user = User::findOrFail($id);

        $request->validate([
            'full_name' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users,email,' . $id . ',user_id',
            'phone' => 'nullable|string|max:20',
            'user_type' => 'required|in:admin,customer,provider,vendor',
        ]);

        $typeMap = [
            'admin' => User::TYPE_ADMIN,
            'customer' => User::TYPE_CUSTOMER,
            'provider' => User::TYPE_PROVIDER,
            'vendor' => User::TYPE_SELLER,
            'seller' => User::TYPE_SELLER,
        ];
        
        $userType = $typeMap[$request->user_type] ?? $user->user_type;

        $user->update([
            'full_name' => $request->full_name,
            'email' => $request->email,
            'phone' => $request->phone,
            'user_type' => $userType,
            'is_active' => $request->has('is_active') ? 1 : 0,
        ]);

        if ($request->filled('password')) {
            UserPassword::updateOrCreate(
                ['user_id' => $user->user_id],
                ['password_hash' => Hash::make($request->password)]
            );
        }

        // Update Role Specific Data
        if ($userType === User::TYPE_PROVIDER) {
            ServiceProvider::updateOrCreate(
                ['user_id' => $user->user_id],
                [
                    'main_category_id' => $request->main_category_id,
                    'bio' => $request->bio,
                    'experience_years' => $request->experience_years ?? 0,
                ]
            );
        } elseif ($userType === User::TYPE_SELLER) {
            $data = [
                'shop_name' => $request->shop_name ?? ($request->full_name . ' Shop'),
                'shop_description' => $request->shop_description,
                'commercial_register' => $request->commercial_register,
            ];

            if ($request->hasFile('shop_image')) {
                $data['shop_image'] = $request->file('shop_image')->store('shops', 'public');
            }

            Vendor::updateOrCreate(
                ['user_id' => $user->user_id],
                $data
            );
        }

        return redirect()->route('admin.users.index')->with('success', 'User updated successfully.');
    }

    /**
     * Display the specified user.
     */
    public function show($id)
    {
        $user = User::with([
            'location', 
            'serviceProvider.mainCategory', 
            'serviceProvider.services.subCategory',
            'seller.products', 
            'reviewsReceived.rater'
        ])->findOrFail($id);

        // Fetch maintenance requests if user is a provider or customer
        if ($user->user_type == 1) { // Provider
            $user->load(['serviceProvider.maintenanceRequests.service.subCategory', 'serviceProvider.maintenanceRequests.customer']);
        } elseif ($user->user_type == 0) { // Customer
            $user->load(['maintenanceRequests.service.subCategory', 'maintenanceRequests.provider']);
        }
            
        return view('admin.users.show', compact('user'));
    }

    /**
     * Toggle the active status of the user.
     */
    public function toggleStatus(Request $request, $id)
    {
        $user = User::findOrFail($id);
        $user->is_active = $request->status;
        $user->save();

        return response()->json([
            'success' => true, 
            'message' => 'تم تحديث حالة الحساب بنجاح.',
            'status' => $user->is_active
        ]);
    }

    /**
     * Remove the specified user from storage.
     */
    public function destroy($id)
    {
        $user = User::findOrFail($id);
        $user->delete();

        return redirect()->route('admin.users.index')->with('success', 'User deleted successfully.');
    }
}
