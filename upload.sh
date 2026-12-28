#!/data/data/com.termux/files/usr/bin/bash

VERSION="$1"
TAG="v$VERSION"
APK="releases/markaz-al-tawheed-v1.0.0.apk"

if [ -z "$VERSION" ]; then
    echo "الاستخدام: bash upload.sh 1.0.1"
    exit 1
fi

if [ ! -f "$APK" ]; then
    echo "ملف APK غير موجود!"
    exit 1
fi

gh release create "$TAG" \
    "$APK" \
    --title "مركز التوحيد $TAG" \
    --notes "تحديث جديد لتطبيق مركز التوحيد." \
    --latest

if [ $? -eq 0 ]; then
    echo "تم رفع الإصدار $TAG بنجاح"
    echo "رابط التحميل:"
    echo "https://github.com/markazaltawhid7788-alt/altawheed-updates/releases/latest/download/markaz-al-tawheed-v1.0.0.apk"
fi
