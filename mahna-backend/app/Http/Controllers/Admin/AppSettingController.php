<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\AppSetting;
use Illuminate\Http\Request;

class AppSettingController extends Controller
{
    /**
     * Get the latest app settings (API).
     */
    public function index()
    {
        $settings = AppSetting::latest()->first();
        return response()->json($settings);
    }

    /**
     * Update app settings (API/Admin).
     */
    public function update(Request $request)
    {
        $request->validate([
            'android_version' => 'required|string',
            'ios_version' => 'required|string',
            'android_update_mandatory' => 'required|boolean',
            'ios_update_mandatory' => 'required|boolean',
        ]);

        $settings = AppSetting::latest()->first();
        
        if ($settings) {
            $settings->update($request->all());
        } else {
            $settings = AppSetting::create($request->all());
        }

        return response()->json([
            'message' => 'تم تحديث إعدادات التطبيق بنجاح.',
            'data' => $settings
        ]);
    }
}
