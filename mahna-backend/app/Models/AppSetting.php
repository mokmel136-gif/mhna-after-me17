<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AppSetting extends Model
{
    protected $fillable = [
        'android_version',
        'ios_version',
        'android_update_mandatory',
        'ios_update_mandatory',
        'ai_assistant_enabled'
    ];

    protected $casts = [
        'android_update_mandatory' => 'boolean',
        'ios_update_mandatory' => 'boolean',
        'ai_assistant_enabled' => 'boolean'
    ];
}
