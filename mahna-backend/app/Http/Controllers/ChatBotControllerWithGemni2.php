<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use App\Models\AiChatSession;
use App\Models\AiMessage;
use App\Models\AppSetting;

class ChatBotControllerWithGemni2 extends Controller
{
    public function chat(Request $request)
    {
        try {
            // التحقق من حالة المساعد الذكي
            $settings = AppSetting::latest()->first();
            if (!$settings->ai_assistant_enabled) {
                return response()->json([
                    'reply' => 'عذراً، المساعد الذكي غير متاح حالياً بقرار من الإدارة. جرب في وقت لاحق.',
                    'source' => 'system_off'
                ], 503);
            }

            $userMessage = $request->input('message'); 
            $user = $request->user();
            $userId = $user ? $user->user_id : 1;

            if (!$userMessage) {
                return response()->json(['reply' => 'أهلاً بك في تطبيق مهنة! كيف يمكنني مساعدتك؟']);
            }

            // 0. إدارة الجلسة وتسجيل رسالة المستخدم
            $session = $this->getOrCreateSession($userId);
            AiMessage::create([
                'ai_session_id' => $session->id,
                'role' => 'user',
                'content' => $userMessage,
            ]);

            // 1. فلتر المواضيع المحظورة (حماية التخصص)
            if ($this->isForbiddenTopic($userMessage)) {
                $reply = 'عذراً، أنا هنا لمساعدتك في صيانة منزلك وخدمات مهنة في اليمن. لا أستطيع الإجابة على استفسارات طبية أو سياسية أو خارج تخصصي.';
                $this->saveBotReply($session->id, $reply, 'safety_filter');
                return response()->json([
                    'reply' => $reply,
                    'source' => 'safety_filter'
                ]);
            }

            // 2. البحث في قاعدة المعرفة (الأسئلة الثابتة)
            try {
                $knowledge = DB::table('chatbot_knowledge')
                    ->where('question', 'LIKE', "%{$userMessage}%")
                    ->first();
                if ($knowledge) {
                    return response()->json(['reply' => $knowledge->answer, 'source' => 'local_database']);
                }
            } catch (\Exception $e) { }

            // 3. تحليل النية والبحث في البيانات (فنيين وتجار)
            $personInfo = $this->searchForPersonOrVendor($userMessage);
            
            // 4. جلب مقترحات للأفضل
            $appData = $this->getAppDataContext();

            // 5. إرسال السؤال إلى Gemini مع السياق الذكي
            return $this->askGeminiWithContext($userMessage, $personInfo, $appData);

        } catch (\Exception $e) {
            Log::error("ChatBot2 Error: " . $e->getMessage());
            return response()->json(['reply' => 'عذراً يا صاحبي، حدث خطأ فني بسيط، جرب مرة ثانية.'], 500);
        }
    }

    private function isForbiddenTopic($message)
    {
        $blackList = ['طب', 'علاج', 'أعراض', 'مرض', 'دواء', 'كلى', 'سرطان', 'سياسة', 'رئيس', 'انتخابات', 'حرب', 'ثورة', 'تاريخ', 'جغرافيا', 'قارة'];
        foreach ($blackList as $word) {
            if (mb_strpos($message, $word) !== false) return true;
        }
        return false;
    }

    private function searchForPersonOrVendor($message)
    {
        $results = [];
        try {
            // بحث عن مهنيين حسب المهنة أو المشكلة
            $provider = DB::table('service_providers')
                ->join('users', 'service_providers.user_id', '=', 'users.user_id')
                ->join('services', 'service_providers.service_id', '=', 'services.id')
                ->where('services.service_name', 'LIKE', "%{$message}%")
                ->orWhere('services.description', 'LIKE', "%{$message}%")
                ->select('users.full_name', 'services.service_name as profession', 'users.phone', 'service_providers.rating_average', 'users.address_description')
                ->orderBy('service_providers.rating_average', 'desc')
                ->first();

            if ($provider) {
                $results[] = "الفني المقترح: '{$provider->full_name}' متخصص في '{$provider->profession}'، تقييمه {$provider->rating_average}، هاتف: {$provider->phone}، العنوان: " . ($provider->address_description ?? 'غير محدد');
            }

            // بحث عن متاجر (تجار) أو قطع غيار
            $vendor = DB::table('sellers')
                ->join('users', 'sellers.user_id', '=', 'users.user_id')
                ->where('sellers.shop_name', 'LIKE', "%{$message}%")
                ->orWhere('sellers.shop_description', 'LIKE', "%{$message}%")
                ->orWhereRaw("? LIKE '%قطع غيار%' OR ? LIKE '%تاجر%' OR ? LIKE '%متجر%'", [$message, $message, $message])
                ->select('sellers.shop_name', 'sellers.shop_description', 'users.phone', 'users.address_description')
                ->first();

            if ($vendor) {
                $results[] = "يتوفر متجر مختص بقطع الغيار: '{$vendor->shop_name}'، الوصف: {$vendor->shop_description}، هاتف التواصل: {$vendor->phone}، عنوان المحل: " . ($vendor->address_description ?? 'اليمن');
            }

        } catch (\Exception $e) {
            Log::error("Search Person/Vendor Error: " . $e->getMessage());
        }

        return !empty($results) ? implode("\n", $results) : null;
    }

    private function getAppDataContext()
    {
        try {
            return cache()->remember('chatbot_gemini_context_v2', 300, function () {
                $context = "";
                
                // أفضل المهنيين
                $topProviders = DB::table('service_providers')
                    ->join('users', 'service_providers.user_id', '=', 'users.user_id')
                    ->join('services', 'service_providers.service_id', '=', 'services.id')
                    ->orderBy('service_providers.rating_average', 'desc')
                    ->limit(2)
                    ->select('users.full_name', 'services.service_name as profession', 'users.phone')
                    ->get();

                if ($topProviders->isNotEmpty()) {
                    $context .= "أفضل المهنيين المتاحين: " . $topProviders->map(fn($p) => "{$p->full_name} ({$p->profession}): {$p->phone}")->implode('، ') . "\n";
                }

                // أفضل المتاجر (تجار قطع الغيار)
                $topVendors = DB::table('sellers')
                    ->join('users', 'sellers.user_id', '=', 'users.user_id')
                    ->limit(2)
                    ->select('sellers.shop_name', 'users.phone', 'users.address_description')
                    ->get();

                if ($topVendors->isNotEmpty()) {
                    $context .= "متاجر قطع غيار مقترحة: " . $topVendors->map(fn($v) => "{$v->shop_name} (العنوان: {$v->address_description}): {$v->phone}")->implode('، ') . "\n";
                }

                return $context;
            });
        } catch (\Exception $e) { return ""; }
    }

    private function askGeminiWithContext($message, $personInfo, $appData)
    {
        $apiKey = env('GEMINI_API_KEY');
        // استخدام الموديلات المتوفرة في حساب المستخدم (تحديث لنسخ 2.5 و Lite)
        $models = ['gemini-2.5-flash-lite', 'gemini-flash-lite-latest', 'gemini-pro-latest', 'gemini-1.5-flash-8b']; 
        
        $system = "أنت 'خبير تطبيق مهنة' في اليمن. هويتك: مساعد ذكي، ودود، وخبير في الصيانة والمتاجر والخدمات.\n";
        $system .= "قواعد الإجابة:\n";
        $system .= "1. التشخيص والتوجيه: إذا وصف المستخدم عطلاً (مثال: 'الماء مقطوع')، صنف المشكلة، قدم نصيحة، ورشح الفني المناسب.\n";
        $system .= "2. المتاجر وقطع الغيار: إذا سأل المستخدم عن 'قطع غيار' أو 'تاجر' أو 'محل'، استخدم بيانات المتاجر الموجودة في 'البيانات المتاحة' لتزويده باسم المحل ورقمه وعنوانه. قطع الغيار جزء أساسي من تخصصك.\n";
        $system .= "3. الدقة المطلقة: لا تخترع بيانات. التزم بالأسماء، الهواتف، والعناوين الموجودة في السياق فقط.\n";
        $system .= "4. الإرشاد: اشرح طريقة الطلب (الرئيسية > الخدمات > اختر الفني > اطلب).\n";
        $system .= "5. الأسلوب: تكلم بلهجة يمنية بيضاء مهذبة وودودة جداً.\n";
        $system .= "6. التخصص: اعتذر عن المواضيع الطبية أو السياسية فقط.\n";

        $dataContext = "البيانات المتاحة من النظام الآن:\n";
        if ($personInfo) $dataContext .= "- نتائج البحث المباشرة: {$personInfo}\n";
        if ($appData) $dataContext .= "- مقترحات إضافية: {$appData}\n";
        $dataContext .= "- طريقة طلب مهني بالبرنامج: (الرئيسية > الخدمات > اختر الخدمة > اختر الفني > اضغط طلب).\n";

        foreach ($models as $model) {
            // استخدام v1beta لأنها هي التي تحتوي على هذه الموديلات المتقدمة
            $url = "https://generativelanguage.googleapis.com/v1beta/models/{$model}:generateContent?key=" . $apiKey;

            try {
                $response = Http::timeout(35)->withoutVerifying()->post($url, [
                    'contents' => [
                        ['role' => 'user', 'parts' => [['text' => "System Instructions:\n{$system}\n\nAvailable Context:\n{$dataContext}\n\nUser Message: {$message}"]]]
                    ],
                    'generationConfig' => [
                        'temperature' => 0.5,
                        'maxOutputTokens' => 800,
                    ]
                ]);

                if ($response->failed()) {
                    $errorData = $response->json();
                    $errorMsg = $errorData['error']['message'] ?? 'Unknown Error';
                    Log::warning("Gemini API Warning ($model): " . $errorMsg);
                    
                    // إذا كان الموديل غير موجود أو انتهت الحصة، نجرب الموديل التالي
                    if ($response->status() == 404 || $response->status() == 429) {
                        continue;
                    }
                    
                    return response()->json(['reply' => 'عذراً، نظام Gemini يواجه صعوبات فنية حالياً.', 'debug' => $errorMsg], 500);
                }

                $data = $response->json();
                $reply = $data['candidates'][0]['content']['parts'][0]['text'] ?? null;
                
                if ($reply) {
                    $this->saveBotReply($session->id, trim($reply), 'gemini-api-' . $model);
                    return response()->json(['reply' => trim($reply), 'source' => 'gemini-api-' . $model]);
                }

            } catch (\Exception $e) {
                Log::error("Gemini Request Exception ($model): " . $e->getMessage());
                continue;
            }
        }

        return response()->json(['reply' => 'عذراً، يبدو أن جيميناي مشغول، تواصل معي لاحقاً يا غالي.'], 429);
    }

    private function getOrCreateSession($userId)
    {
        $session = AiChatSession::where('customer_id', $userId)
            ->where('session_status', 'active')
            ->latest()
            ->first();
        
        if (!$session) {
            $session = AiChatSession::create([
                'customer_id' => $userId,
                'session_status' => 'active'
            ]);
        }
        return $session;
    }

    private function saveBotReply($sessionId, $content, $source)
    {
        AiMessage::create([
            'ai_session_id' => $sessionId,
            'role' => 'assistant',
            'content' => $content,
            'detected_intent' => $source
        ]);
    }
}