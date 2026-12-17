# 🍎 دليل التشغيل على Mac + iPhone — خطوة بخطوة

> النسخة الأصلية بالعربي — لتطبيق **Vet** (د. أحمد نصر توفيق — أخصائي و استشاري أمراض باطنة وجراحة الحيوانات المنزلية)
> المتطلبات: Mac + iPhone (iOS 16 أو أحدث) + كابل USB + Apple ID (المجاني كافي للبداية)

---

## أولاً: تجهيز الماك (مرة واحدة)

### 1) ثبّت Xcode
- افتح **App Store** ← ابحث عن **Xcode** ← تثبيت (حوالي 8 جيجا، شغّله في الخلفية)
- افتح Xcode أول مرة ← وافق على الاتفاقية (Agreement) ← اضغط **Install** لو طلب مكوّنات إضافية
- من الطرفية (Terminal) لو لزم:
```bash
sudo xcode-select --install
sudo xcodebuild -license accept
```

### 2) ثبّت Flutter SDK
الطريقة الأسهل عبر Homebrew:
```bash
brew install --cask flutter
```
(لو مفيش Homebrew: حمّل من https://docs.flutter.dev/get-started/install/macos وفك الضغط في `$HOME`)

تأكد كل حاجة سليمة:
```bash
flutter doctor
```
لازم تشوف ✅ لـ **Flutter** و **Xcode** — (خط Android مش مهم لتطبيق الأيفون).

### 3) نزّل كود التطبيق
```bash
git clone https://github.com/drahmednasr994-blip/vet-ref.git
cd vet-ref
flutter pub get
```

---

## ثانياً: التوقيع (Signing) — مرة واحدة

1. افتح `vet-ref/ios/Runner.xcodeproj` في **Xcode**
2. من القائمة: **Xcode ← Settings ← Accounts ← +** ← سجّل دخول **Apple ID** بتاعك
3. من الشجرة على الشمال: اختر **Runner** ← تبويب **Signing & Capabilities**:
   - ✅ شغّل **Automatically manage signing**
   - **Team:** اختر `اسمك (Personal Team)`
   - **Bundle Identifier:** لو ظهر خطأ "already registered" → غيّره لاسم فريد مثل:
     `com.drahmednasr994.vet`
4. اقفل Xcode

---

## ثالثاً: تجهيز الآيفون (مرة واحدة)

1. **وضع المطوّر:** الإعدادات ← الخصوصية والأمان ← **وضع المطوّر** ← تفعيل ← إعادة تشغيل
   - لو الخيار مش ظاهر: وصّل الموبايل بالكابل على الماك وافتح Xcode الأول — بيظهر بعدها
2. **وصّل الكابل** من الآيفون للماك
3. لو طلب **"الثقة بهذا الكمبيوتر"** ← اضغط **ثقة** ← أدخل كود القفل

---

## رابعاً: تشغيل التطبيق (كل مرة)

```bash
cd vet-ref
flutter devices      # لازم يظهر iPhone بتاعك في القائمة
flutter run          # يبني ويثبّت ويفتح التطبيق
```

**أول مرة فقط:**
- أول بناء ممكن ياخد **5–10 دقائق** (بيبني كل حاجة)
- لو ظهر تحذير **"Untrusted Developer"** في الآيفون:
  الإعدادات ← عام ← إدارة VPN والجهاز ← تطبيقات المطوّر ← اسم Apple ID ← **ثقة** ← افتح التطبيق ✅

---

## خامساً: نسخة ثابتة بدون كابل (اختياري)

```bash
flutter build ios --release
```
- الناتج: `build/ios/iphoneos/Runner.app`
- تثبيتها بدون كابل: Xcode ← **Window ← Devices and Simulators** ← اسحب `Runner.app` لقائمة **Installed Apps**
- ⏳ الشهادة المجانية بتنتهي بعد **7 أيام** → أعد بناء `flutter run` تاني

---

## ⭐ (اختياري) نسخة رسمية دائمة — Apple Developer

لو عايز التطبيق يفضل شغال سنة كاملة + نشره على **TestFlight**:
1. سجّل في **developer.apple.com** — **99$ سنوياً**
2. نفس خطوات الـ Signing فوق (Team هتبقى الفريق الدوائي Personal/Paid)
3. `flutter build ipa --release` ← يطلع ملف `.ipa` ترفعه في App Store Connect
4. على الآيفون: ثبّت **TestFlight** ← افتح رابط الدعوة ← Install ✅

---

## 🔧 جدول المشاكل الشائعة

| المشكلة | الحل |
|---|---|
| `flutter: command not found` | `echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.zshrc` ثم `source ~/.zshrc` |
| `Unable to find a destination` | الموبايل مش موصول/وضع المطوّر مطفأ — أعد الخطوات في القسم الثالث |
| `Bundle identifier already exists` | غيّر Bundle ID لاسم فريد في Signing |
| `Untrusted Developer` | الإعدادات ← عام ← إدارة VPN والجهاز ← ثقة |
| `Xcode license not accepted` | `sudo xcodebuild -license accept` |
| مشكلة Pods | `flutter clean` ثم `flutter pub get` ثم `flutter run` |
| الشهادة خلصت (7 أيام) | أعد `flutter run` — أو خد Apple Developer 99$ |
| iPhone مش ظاهر في `flutter devices` | كابل + وضع المطوّر + ثقة الكمبيوتر |
