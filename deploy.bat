@echo off
chcp 65001 >nul
title نشر التطبيق على GitHub Pages

echo.
echo ╔════════════════════════════════════════════════════╗
echo ║   نشر تطبيق تعلّم الإنجليزية على GitHub Pages    ║
echo ╚════════════════════════════════════════════════════╝
echo.

:: غيّر هذا إلى اسم حسابك على GitHub
set GITHUB_USER=mosfa-cod
set REPO_NAME=learn-english-app

echo [1/6] التحقق من تثبيت Git...
where git >nul 2>nul
if errorlevel 1 (
    echo.
    echo ✗ Git غير مثبّت. حمّله من: https://git-scm.com/downloads
    pause
    exit /b 1
)
echo ✓ Git موجود

echo.
echo [2/6] تهيئة المستودع...
if not exist ".git" (
    git init
    git branch -M main
) else (
    echo ✓ المستودع موجود مسبقاً
)

echo.
echo [3/6] إضافة جميع الملفات...
git add .

echo.
echo [4/6] عمل commit...
git commit -m "Initial commit: Learn English app with RTL Arabic interface"
if errorlevel 1 (
    echo.
    echo ⚠ لا يوجد ما يُعمل له commit (ربما الملفات كلها مضافة مسبقاً)
)

echo.
echo [5/6] إضافة رابط المستودع البعيد...
git remote remove origin 2>nul
git remote add origin https://github.com/%GITHUB_USER%/%REPO_NAME%.git

echo.
echo [6/6] رفع الملفات إلى GitHub...
echo.
echo ⚠ ملاحظة: سيُطلب منك اسم المستخدم وكلمة المرور
echo    لو عندك 2FA مفعّل، استخدم Personal Access Token بدل كلمة المرور
echo    (أنشئه من: https://github.com/settings/tokens)
echo.
git push -u origin main
if errorlevel 1 (
    echo.
    echo ✗ فشل الرفع. تأكد من:
    echo    1. اسم المستخدم صحيح: %GITHUB_USER%
    echo    2. المستودع موجود: https://github.com/%GITHUB_USER%/%REPO_NAME%
    echo    3. الـ Token صحيح لو عندك 2FA
    pause
    exit /b 1
)

echo.
echo ╔════════════════════════════════════════════════════╗
echo ║              ✓ تم النشر بنجاح!                    ║
echo ╚════════════════════════════════════════════════════╝
echo.
echo الخطوات الأخيرة لتفعيل الموقع:
echo 1. افتح: https://github.com/%GITHUB_USER%/%REPO_NAME%/settings/pages
echo 2. في Source اختار: main branch
echo 3. احفظ وانتظر دقيقة
echo 4. افتح: https://%GITHUB_USER%.github.io/%REPO_NAME%/
echo.
pause
