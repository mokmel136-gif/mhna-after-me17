from fastapi import FastAPI
import mysql.connector
import openai

app = FastAPI()

# إعدادات الاتصال بقاعدة البيانات
db_config = {
    'host': 'localhost',
    'user': 'root',
    'password': 'root', # أضف كلمة مرورك هنا
    'database': 'mhnadb' # اسم قاعدة بيانات المشروع
}

# دالة البحث في قاعدة المعرفة
def search_kb(user_query):
    conn = mysql.connector.connect(**db_config)
    cursor = conn.cursor(dictionary=True)
    # بحث بسيط عن الكلمات المفتاحية
    query = "SELECT answer FROM chatbot_knowledge WHERE %s LIKE CONCAT('%', question, '%') LIMIT 1"
    cursor.execute(query, (user_query,))
    result = cursor.fetchone()
    cursor.close()
    conn.close()
    return result['answer'] if result else None

@app.get("/chat")
def chat_endpoint(message: str):
    # 1. ابحث أولاً في قاعدة المعرفة المحلية
    local_answer = search_kb(message)
    if local_answer:
        return {"reply": local_answer, "source": "database"}
    
    # 2. إذا لم تجد، هنا سنضيف لاحقاً كود الذكاء الاصطناعي (OpenAI/Gemini)
    return {"reply": "سأقوم بالبحث عن حل لمشكلتك...", "source": "ai_pending"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)