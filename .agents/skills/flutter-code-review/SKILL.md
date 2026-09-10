---
name: flutter-code-review
description: >-
  Audits, inspects, and reviews Flutter code for architectural compliance, memory leaks, performance bottlenecks, async safety (context across async gaps), missing const constructors, and state management issues. Use this skill whenever the user asks to review, audit, inspect, or optimize existing Flutter code.
---

# Flutter Code Review & Audit Skill

هذه المهارة تُمكّن الوكيل من إجراء تدقيق برمجي معمق (Code Audit & Review) على ملفات المشروع لضمان مطابقتها لأعلى معايير هندسة البرمجيات وأداء Flutter.

---

## قائمة الفحص الشاملة (Checklist for Code Review)

### 1. تدقيق المعمارية والطبقات (Architecture Compliance)
- [ ] هل طبقة `domain` خالية تماماً من استيراد `flutter/material.dart` أو مكاتب الـ UI؟
- [ ] هل طبقة `presentation` تتصل فقط بحالات الاستخدام (`UseCases`) أو واجهات المستودع وتتجنب الاتصال بمصادر البيانات المباشرة؟
- [ ] هل تعتمد الفئات على التجريدات (Interfaces) بدلاً من التنفيذ الملموس (DIP)؟

### 2. فحص الأداء وإعادة البناء (Performance & Rebuilds)
- [ ] هل يتم استخدام `const` في جميع الـ Widgets التي لا تعتمد على متغيرات تتغير؟
- [ ] هل تم تجنب دوال توليد الواجهات الفرعية (مثل `Widget _buildRow()`) واستبدالها بكلاسات `StatelessWidget` مستقلة؟
- [ ] هل يتم استخدام `ListView.builder` أو `SliverList` للقوائم الطويلة أو متغيرة الحجم؟
- [ ] هل تم حصر الـ `BlocBuilder` أو الـ `Consumer` في أصغر عنصر يحتاج لإعادة الرسم بدلاً من الشاشة بأكملها؟

### 3. السلامة غير المتزامنة وإدارة الذاكرة (Async Safety & Memory Leaks)
- [ ] هل يوجد أي استخدام لـ `context` بعد `await` دون التحقق من `if (!context.mounted) return;`؟
- [ ] هل يتم التخلص من جميع الـ `TextEditingController`، `AnimationController`، `ScrollController`، والـ `StreamSubscription` داخل `dispose()`؟
- [ ] هل يتم إيقاف المؤقتات الزمنية `Timer.cancel()`؟

### 4. تجربة المستخدم والتوافق العربي (UI/UX & RTL)
- [ ] هل تم استخدام المسافات والاتجاهات الموجهة (`EdgeInsetsDirectional`، `AlignmentDirectional`) بدلاً من `left/right` الثابتة؟
- [ ] هل الألوان والخطوط مستمدة من `Theme.of(context)` بدلاً من قيم عشوائية Hardcoded؟
- [ ] هل تم التعامل مع حالات التحميل والخطأ والقوائم الفارغة بشكل مريح للمستخدم؟

### 5. أمان الكود ونظافته (Security & Cleanliness)
- [ ] لا توجد أي مفاتيح سرية (API Keys, Passwords) في الكود.
- [ ] معالجة الأخطاء تتم عبر كائنات `Failure` صريحة دون إلقاء استثناءات عشوائية غير معالجة.
- [ ] لا توجد `print()` عشوائية؛ يتم استخدام نظام تسجيل رسمي (Logging).

---

## خطوات تنفيذ المراجعة

1. استعرض الملفات المستهدفة واقرأ محتواها بدقة.
2. قيّم الكود بناءً على قائمة الفحص أعلاه.
3. قدّم تقريراً موجزاً ومنظماً يصنف المشاكل إلى:
   - **حرجة (Critical)**: تسريبات ذاكرة، انهيارات محتملة (Async context crashes)، أو انتهاكات أمنية.
   - **تحسينات أداء (Performance & Quality)**: إعادة بناء زائدة، نقص `const`، تباعدات ثابتة.
   - **اقتراحات معمارية (Refactoring Suggestions)**: فك التشابك وتطبيق SOLID.
4. اقترح الكود المصحح المباشر لكل مشكلة تم رصدها.
