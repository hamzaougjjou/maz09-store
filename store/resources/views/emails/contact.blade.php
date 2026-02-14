<!DOCTYPE html>
<html lang="ar">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>رسالة اتصال جديدة</title>
</head>
<body style="margin:0; padding:0; font-family: Arial, sans-serif; background-color:#f4f4f4; direction:rtl; text-align:right;">

    <div style="max-width:600px; margin:0 auto; background-color:#ffffff; border-radius:8px; box-shadow:0 2px 5px rgba(0,0,0,0.1); overflow:hidden;">
        
        <!-- ✅ الهيدر -->
        <div style="background-color:#2b7ae0; padding:20px; text-align:center; color:#ffffff; border-top-left-radius:8px; border-top-right-radius:8px;">
            <h1 style="margin:0; font-size:24px;">رسالة اتصال جديدة</h1>
        </div>

        <!-- ✅ المحتوى الرئيسي -->
        <div style="padding:20px; color:#333333;">
            <p style="font-size:16px; line-height:1.5; margin:0 0 10px;">مرحباً،</p>
            <p style="font-size:16px; line-height:1.5; margin:0 0 15px;">لقد تلقيت رسالة جديدة من:</p>
            
            <div style="margin:20px 0; padding:15px; background-color:#f9f9f9; border-radius:5px;">
                <p style="font-size:16px; margin:0 0 8px;"><strong>الاسم:</strong> {{ $name }}</p>
                <p style="font-size:16px; margin:0 0 8px;"><strong>البريد الإلكتروني:</strong> {{ $email }}</p>
                <p style="font-size:16px; margin:0 0 8px;"><strong>رقم الهاتف:</strong> {{ $phone ?? 'غير متوفر' }}</p>
                <p style="font-size:16px; margin:0;"><strong>الرسالة:</strong></p>
                <p style="font-size:16px; margin:10px 0; background:#ffffff; padding:10px; border-radius:5px; box-shadow:0 2px 5px rgba(0,0,0,0.1);">{{ $messageContent }}</p>
            </div>
        </div>

        <!-- ✅ الفوتر -->
        <div style="background-color:#f1f1f1; text-align:center; padding:15px; font-size:14px; color:#666666;">
            <p style="margin:0;">
                © 2024
                {{ $trore->name ?? '' }}
                .
                 جميع الحقوق محفوظة.</p>
        </div>

    </div>

</body>
</html>
