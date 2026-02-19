<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>اختبار بوت مهنة (MehnaBot Test)</title>
    <style>
        body { font-family: sans-serif; background: #f0f2f5; display: flex; justify-content: center; height: 100vh; margin: 0; }
        .chat-container { width: 100%; max-width: 600px; background: white; display: flex; flex-direction: column; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .chat-header { background: #007bff; color: white; padding: 15px; text-align: center; font-weight: bold; }
        .chat-messages { flex: 1; padding: 20px; overflow-y: auto; display: flex; flex-direction: column; gap: 15px; }
        .message { padding: 10px 15px; border-radius: 15px; max-width: 80%; line-height: 1.5; }
        .user-message { align-self: flex-start; background: #007bff; color: white; border-bottom-right-radius: 0; }
        .bot-message { align-self: flex-end; background: #e9e9eb; color: #333; border-bottom-left-radius: 0; }
        .chat-input-area { padding: 15px; border-top: 1px solid #ddd; display: flex; gap: 10px; background: white; }
        input { flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 16px; }
        button { padding: 10px 20px; background: #007bff; color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
        button:disabled { background: #ccc; }
        .loading { font-size: 12px; color: #888; text-align: center; display: none; }
    </style>
</head>
<body>

<div class="chat-container">
    <div class="chat-header">اختبار مساعد مهنة الذكي</div>
    <div class="chat-messages" id="messages">
        <!-- Messages will appear here -->
        <div class="message bot-message">أهلاً بك! أنا مساعد مهنة، كيف يمكنني خدمتك اليوم؟</div>
    </div>
    <div class="loading" id="loading">جاري الكتابة...</div>
    <form class="chat-input-area" id="chatForm">
        <input type="text" id="userInput" placeholder="اكتب رسالتك هنا..." required autocomplete="off">
        <button type="submit">إرسال</button>
    </form>
</div>

<script>
    const form = document.getElementById('chatForm');
    const input = document.getElementById('userInput');
    const messagesDiv = document.getElementById('messages');
    const loadingDiv = document.getElementById('loading');

    // Generate a temporary session ID if not logged in (handled by backend usually, but for stateless API we rely on token or cookie)
    // For this test page, we assume the browser cookie handles the session/auth if logged in.

    form.addEventListener('submit', async (e) => {
        e.preventDefault();
        const text = input.value.trim();
        if (!text) return;

        // User Message
        appendMessage(text, 'user-message');
        input.value = '';
        loadingDiv.style.display = 'block';

        try {
            const response = await fetch('/api/mehna-bot?message=' + encodeURIComponent(text), {
                method: 'GET',
                headers: {
                    'Accept': 'application/json',
                    'Content-Type': 'application/json'
                }
            });

            const data = await response.json();
            loadingDiv.style.display = 'none';

            if (data.reply) {
                appendMessage(data.reply, 'bot-message');
            } else {
                appendMessage("حدث خطأ: لم يتم استلام رد.", 'bot-message');
            }

        } catch (error) {
            loadingDiv.style.display = 'none';
            console.error(error);
            appendMessage("حدث خطأ في الاتصال بالسيرفر.", 'bot-message');
        }
    });

    function appendMessage(text, className) {
        const div = document.createElement('div');
        div.className = `message ${className}`;
        div.textContent = text;
        messagesDiv.appendChild(div);
        messagesDiv.scrollTop = messagesDiv.scrollHeight;
    }
</script>

</body>
</html>
