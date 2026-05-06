# نستخدم نسخة بايثون خفيفة
FROM python:3.12-slim

# تسطيب مكتبات النظام الضرورية لـ OpenCV (تم تحديث الأسماء لتناسب النسخ الجديدة)
RUN apt-get update && apt-get install -y \
    libgl1 \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# تحديد فولدر الشغل جوه الكونتينر
WORKDIR /app

# نسخ ملف المتطلبات أولاً
COPY requirements.txt .

# تسطيب مكتبات بايثون
RUN pip install --no-cache-dir -r requirements.txt

# نسخ باقي ملفات المشروع
COPY . .

# فتح بورت 5000
EXPOSE 5000

# أمر تشغيل السيرفر
CMD ["python", "server.py"]
