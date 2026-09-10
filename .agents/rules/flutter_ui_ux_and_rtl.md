# Flutter UI/UX, Material 3 & Arabic RTL Rules

تحدد هذه القواعد الممارسات القياسية لتصميم واجهات مستخدم جذابة، حديثة، ومتوافقة تماماً مع اللغة العربية واتجاه اليمين لليسار (RTL).

---

## 1. التوافق التام مع اللغة العربية واتجاه اليمين لليسار (RTL First)

1. **استخدام الخصائص الاتجاهية (Directional Properties)**:
   - يمنع استخدام `EdgeInsets.left` أو `EdgeInsets.right`؛ استخدم دائماً:
     - `EdgeInsetsDirectional.only(start: ..., end: ..., top: ..., bottom: ...)`
     - `EdgeInsetsDirectional.fromSTEB(...)`
   - تجنب `Alignment.centerLeft` أو `Alignment.centerRight`؛ استخدم:
     - `AlignmentDirectional.centerStart` و `AlignmentDirectional.centerEnd`
   - في الـ Icons التي تعبر عن اتجاهات (مثل أسهم الرجوع للأمام أو الخلف):
     - استخدم `Icons.arrow_back_ios_new` مع مراعاة اتجاه اللغة أو `Transform.flip(flipX: isRtl)`.
2. **الخطوط والطباعة (Typography)**:
   - استخدم خطوطاً عربية حديثة وعالية الجودة متوافقة مثل (Cairo, Readex Pro, Tajawal, Almarai).
   - تجنب الـ `height` الضيق جداً في النصوص العربية لأن الأحرف المتصلة وعلامات التشكيل قد تُقطع من الأعلى أو الأسفل؛ اضبط `TextStyle(height: 1.4 to 1.6)`.
3. **أرقام الهواتف والتواريخ**:
   - أرقام الهواتف والرموز البرمجية يجب أن تحافظ على اتجاه LTR حتى في الواجهة العربية:
   ```dart
   Text(
     phone,
     textDirection: TextDirection.ltr,
   )
   ```

---

## 2. نظام التصميم والسمات (Material 3 & Design Tokens)

1. **الاعتماد على `Theme.of(context)`**:
   - لا تضع ألواناً مدمجة عشوائية (Hardcoded Colors مثل `Color(0xFF2E7D32)`) داخل ملفات الواجهات العادية.
   - استخدم `Theme.of(context).colorScheme.primary` أو أنشئ `ThemeExtension` مخصص لسمات المشروع (`NabtiColors`, `NabtiTypography`).
2. **تكامل الوضع الليلي (Dark Mode Support)**:
   - يجب أن يدعم أي تصميم وضعي الإضاءة (`lightTheme`) والظلام (`darkTheme`) بسلاسة مع التباين اللوني المناسب (Color Contrast) وفق معايير WCAG.
3. **تباعدات موحدة (Consistent Spacing Tokens)**:
   - أنشئ فئة ثوابت للمسافات مثل:
     - `AppSpacing.xs = 4.0`
     - `AppSpacing.sm = 8.0`
     - `AppSpacing.md = 16.0`
     - `AppSpacing.lg = 24.0`
     - `AppSpacing.xl = 32.0`
   - التزم بهذه القيم بدلاً من وضع قياسات عشوائية (مثل 13.5 أو 27).

---

## 3. التجاوبية ودعم الشاشات المتعددة (Responsive & Adaptive Design)

1. **تجنب الأحجام الثابتة للشاشات الكاملة**:
   - لا تعتمد على `MediaQuery.of(context).size.width` بعمليات حسابية صلبة قد تنكسر عند تدوير الشاشة أو تشغيل التطبيق على أجهزة لوحية (Tablets) أو ويب.
2. **استخدام أدوات التجاوب المرنة**:
   - استخدم `LayoutBuilder` لفحص القيود المتاحة للعنصر (`BoxConstraints`).
   - استخدم `Flexible`، `Expanded`، `Spacer` داخل الـ Rows والـ Columns.
   - احرص على لف الشاشات القابلة للتمدد داخل `SingleChildScrollView` لتجنب خطأ تجاوز المساحة الشائع (`RenderFlex overflowed`).

---

## 4. تجربة المستخدم والتفاعلية (Micro-Interactions & Feedback)

1. **تأثيرات اللمس (Haptic & Visual Feedback)**:
   - وفر تأثيرات بصرية واضحة للنقر باستخدام `InkWell` أو عناصر الأزرار القياسية مع الحفاظ على `borderRadius`.
2. **شاشات التحميل والحالات الفارغة**:
   - استخدم تأثيرات الهيكل العظمي (Shimmer / Skeleton loading) بدلاً من `CircularProgressIndicator` العادي متى ما كان ذلك ملائماً لتحسين تجربة التحميل.
   - صمم دائماً واجهات الحالات الفارغة (Empty State) وحالات الخطأ (Error State) مع أزرار لإعادة المحاولة (Retry Action).
