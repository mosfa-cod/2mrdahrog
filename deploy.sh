#!/bin/bash
# نشر التطبيق على GitHub Pages - Linux/Mac

# ====== غيّر هذا إلى اسم حسابك ======
GITHUB_USER="mosfa-cod"
REPO_NAME="learn-english-app"
# =====================================

set -e

echo ""
echo "╔════════════════════════════════════════════════════╗"
echo "║   نشر تطبيق تعلّم الإنجليزية على GitHub Pages    ║"
echo "╚════════════════════════════════════════════════════╝"
echo ""

# Check git
if ! command -v git >/dev/null 2>&1; then
    echo "✗ Git غير مثبّت. حمّله من: https://git-scm.com/downloads"
    exit 1
fi

echo "[1/5] تهيئة المستودع..."
if [ ! -d ".git" ]; then
    git init
    git branch -M main
fi

echo "[2/5] إضافة الملفات..."
git add .

echo "[3/5] عمل commit..."
git commit -m "Initial commit: Learn English app with RTL Arabic interface" || echo "لا يوجد ما يُعمل له commit"

echo "[4/5] إضافة الرابط البعيد..."
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"

echo "[5/5] الرفع إلى GitHub..."
git push -u origin main

echo ""
echo "╔════════════════════════════════════════════════════╗"
echo "║              ✓ تم النشر بنجاح!                    ║"
echo "╚════════════════════════════════════════════════════╝"
echo ""
echo "الخطوات الأخيرة:"
echo "1. افتح: https://github.com/${GITHUB_USER}/${REPO_NAME}/settings/pages"
echo "2. في Source اختار: main branch"
echo "3. احفظ وانتظر دقيقة"
echo "4. افتح: https://${GITHUB_USER}.github.io/${REPO_NAME}/"
