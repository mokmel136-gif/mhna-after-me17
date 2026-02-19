<?php
// Simulate form submission for provider and vendor
require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(\Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

// Helper to simulate request
function simulateUserCreation($type, $fullName) {
    try {
        $typeMap = [
            'admin' => App\Models\User::TYPE_ADMIN,
            'customer' => App\Models\User::TYPE_CUSTOMER,
            'provider' => App\Models\User::TYPE_PROVIDER,
            'vendor' => App\Models\User::TYPE_SELLER,
        ];
        
        $userType = $typeMap[$type] ?? App\Models\User::TYPE_CUSTOMER;
        
        DB::beginTransaction();
        
        // 1. Location
        $defaultLocation = App\Models\Location::first();
        if (!$defaultLocation) {
             $defaultLocation = App\Models\Location::create([
                 'governorate' => 'صنعاء',
                 'district' => 'الامانة'
             ]);
        }

        // 2. User
        $user = App\Models\User::create([
            'full_name' => $fullName,
            'email' => strtolower(str_replace(' ', '', $type)) . time() . '@test.com',
            'phone' => '77' . rand(1000000, 9999999),
            'user_type' => $userType,
            'location_id' => $defaultLocation->id, 
        ]);

        // 3. Password
        App\Models\UserPassword::create([
            'user_id' => $user->user_id,
            'password_hash' => Hash::make('password123'),
        ]);

        // 4. Role Data
        if ($userType === App\Models\User::TYPE_PROVIDER) {
            App\Models\ServiceProvider::create([
                'user_id' => $user->user_id,
                'profession' => 'غير محدد',
                'bio' => 'مستخدم جديد',
                'experience_years' => 0,
                'is_available' => true,
                'rating_average' => 0
            ]);
            echo "✅ ServiceProvider created for user: {$fullName}\n";
        } elseif ($userType === App\Models\User::TYPE_SELLER) {
            App\Models\Seller::create([
                'user_id' => $user->user_id,
                'shop_name' => $fullName . ' Shop',
                'shop_description' => 'متجر جديد',
                'commercial_register' => null
            ]);
            echo "✅ Seller created for user: {$fullName}\n";
        }

        DB::commit();
        echo "✅ User '{$fullName}' (type: {$type}) created successfully!\n";
        return true;
        
    } catch (\Exception $e) {
        DB::rollBack();
        echo "❌ ERROR for '{$fullName}': " . $e->getMessage() . "\n";
        return false;
    }
}

echo "=== Testing UserController Logic ===\n\n";

// Test 1: Customer (no extra table)
echo "1. Creating Customer:\n";
simulateUserCreation('customer', 'أحمد العميل');
echo "\n";

// Test 2: Provider (should create ServiceProvider record)
echo "2. Creating Provider:\n";
simulateUserCreation('provider', 'محمد الفني');
echo "\n";

// Test 3: Vendor (should create Seller record)
echo "3. Creating Vendor:\n";
simulateUserCreation('vendor', 'علي التاجر');
echo "\n";

// Verification
echo "=== Database Verification ===\n";
echo "Total Users: " . App\Models\User::count() . "\n";
echo "ServiceProviders: " . App\Models\ServiceProvider::count() . "\n";
echo "Sellers: " . App\Models\Seller::count() . "\n";
