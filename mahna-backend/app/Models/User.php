<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, Notifiable;
    
    protected static function boot()
    {
        parent::boot();

        static::creating(function ($user) {
            // If user is provider or seller and approval_status is not set, default to pending and inactive
            if (in_array($user->user_type, [self::TYPE_PROVIDER, self::TYPE_SELLER])) {
                if (empty($user->approval_status)) {
                    $user->approval_status = self::STATUS_PENDING;
                    $user->is_active = false;

                    // Notify Admin (optional, we can do it here or via a dedicated listener)
                    // We'll just create a record in the notifications table
                    \App\Models\Notification::create([
                        'title' => 'طلب انضمام جديد',
                        'message' => 'قام ' . $user->full_name . ' بتقديم طلب انضمام كـ ' . $user->user_type_label,
                        'is_read' => false,
                        'user_id' => null, // null means for admin
                    ]);
                }
            } else {
                // Customers and admins are approved by default
                if (empty($user->approval_status)) {
                    $user->approval_status = self::STATUS_APPROVED;
                    $user->is_active = true;
                }
            }
        });
    }

    // تعطيل الـ timestamps لأن الجدول لا يحتوي على created_at و updated_at
    public $timestamps = true;

    // المفتاح الأساسي في قاعدة البيانات
    protected $primaryKey = 'user_id';

    // إخبار Eloquent أن المفتاح الأساسي هو رقم تلقائي متزايد لضمان استرجاعه بعد الحفظ
    public $incrementing = true;
    protected $keyType = 'int';

    // الأعمدة التي يمكن تعبئتها
    const TYPE_CUSTOMER = 0;
    const TYPE_PROVIDER = 1;
    const TYPE_SELLER   = 2;
    const TYPE_ADMIN    = 9; // رقم مميز للإدارة

    const STATUS_PENDING  = 'pending';
    const STATUS_APPROVED = 'approved';
    const STATUS_REJECTED = 'rejected';

    protected $fillable = [
        'full_name', 'email', 'phone',  'user_type', 'is_active', 'approval_status', 'rejection_reason', 'location_id', 'address_description', 'fcm_token', 'user_token'
    ];

    // دالة للتحقق مما إذا كان المستخدم مديراً
    public function isAdmin(): bool
    {
        return $this->user_type === self::TYPE_ADMIN;
    }

    public function isCustomer(): bool
    {
        return $this->user_type === self::TYPE_CUSTOMER;
    }

    public function isProvider(): bool
    {
        return $this->user_type === self::TYPE_PROVIDER;
    }

    public function isSeller(): bool
    {
        return $this->user_type === self::TYPE_SELLER;
    }

    public function getUserTypeLabelAttribute()
    {
        return match($this->user_type) {
            self::TYPE_ADMIN => 'مدير',
            self::TYPE_PROVIDER => 'مقدم خدمة',
            self::TYPE_SELLER => 'تاجر',
            default => 'عميل',
        };
    }
    // إخفاء بعض الحقول في جيسون API
    protected $hidden = [
        'password',
    ];

    // نوع التحويل (Casting)
    protected $casts = [
        'password' => 'hashed',
        'user_type' => 'integer',
        'is_active' => 'boolean',
    ];


    public function passwordData()
    {
        return $this->hasOne(UserPassword::class, 'user_id', 'user_id');
    }

    /**
     * Get the password for the user.
     *
     * @return string
     */
    public function getAuthPassword()
    {
        return $this->passwordData ? $this->passwordData->password_hash : null;
    }

    // --- العلاقات (Relationships) ---

    public function provider()
    {
        return $this->hasOne(ServiceProvider::class, 'user_id', 'user_id');
    }

    public function serviceProvider()
    {
        return $this->hasOne(ServiceProvider::class, 'user_id', 'user_id');
    }

    // تم التعديل من vendor إلى seller ليتوافق مع طلبك
    public function seller()
    {
        return $this->hasOne(Seller::class, 'user_id', 'user_id');
    }

    public function location()
    {
        return $this->belongsTo(Location::class);
    }

    public function reviewsReceived()
    {
        return $this->hasMany(Review::class, 'rated_id', 'user_id');
    }

    public function reviewsGiven()
    {
        return $this->hasMany(Review::class, 'rater_id', 'user_id');
    }

    public function maintenanceRequests()
    {
        return $this->hasMany(MaintenanceRequest::class, 'customer_id', 'user_id');
    }
}