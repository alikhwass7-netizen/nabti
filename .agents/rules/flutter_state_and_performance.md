# Flutter State Management & Performance Rules

تحدد هذه القواعد الممارسات الإلزامية لإدارة الحالة وكتابة كود فائق السرعة والأداء وخالٍ من تسريبات الذاكرة (Zero Memory Leaks).

---

## 1. قواعد الأداء وإعادة البناء (Rebuild Optimization)

1. **استخدام `const` Constructors دائماً**:
   - كل عنصر يمكن تعريفه كـ `const` يجب أن يسبق بـ `const`. يمنع ذلك إعادة بناء العنصر في شجرة الـ Widgets عند تحديث حالة الأب.
2. **عزل نطاق إعادة البناء (Granular Rebuilding)**:
   - لا تضع مستمعي الحالة (`BlocBuilder`, `Consumer`, `AnimatedBuilder`) في أعلى شجرة الـ Widget لشاشة كاملة.
   - احصر الاستماع على أصغر عنصر يحتاج إلى التحديث فقط.
3. **تجنب الدوال المرجعة للـ Widgets (Do Not Return Widgets from Helper Functions)**:
   - قسّم الواجهة إلى كلاسات صغيرة ترث `StatelessWidget` مستخدمة `const` بدلاً من دوال فرعية مثل `Widget _buildItem()`.
   - الدوال الفرعية تفقد ميزة إعادة استخدام العناصر والـ Element Tree Caching.
4. **استخدام القوائم الكسولة (Lazy Loading Lists)**:
   - استخدم دائماً `ListView.builder` أو `CustomScrollView` مع `SliverList` بدلاً من `ListView(children: [...])` عند التعامل مع قوائم ديناميكية أو طويلة لتوفير الذاكرة.
5. **تحديد أبعاد ومفاتيح العناصر**:
   - استخدم `itemExtent` أو `prototypeItem` مع القوائم ذات العناصر متساوية الطول لتجنب حسابات الـ Layout المتكررة.
   - استخدم `ValueKey` أو `ObjectKey` للقوائم القابلة للتعديل أو الحذف لضمان صحة تحديث شجرة العناصر.

---

## 2. قواعد السلامة في العمليات غير المتزامنة وتسرب الذاكرة (Async Safety & Memory Management)

1. **التحقق من `mounted` عند استخدام `BuildContext`**:
   - يمنع استخدام `context` بعد أي عملية `await` دون التحقق المسبق من `if (!context.mounted) return;` أو `if (!mounted) return;`.
   ```dart
   // صحيح وآمن
   final result = await fetchPlantDetails();
   if (!context.mounted) return;
   Navigator.of(context).push(...);
   ```
2. **إلغاء الاشتراكات وإغلاق وحدات التحكم (Controllers & Streams Disposal)**:
   - كل `TextEditingController`، `ScrollController`، `AnimationController`، أو `StreamSubscription` يجب إغلاقه أو تنظيفه في دالة `dispose()`.
   ```dart
   @override
   void dispose() {
     _textController.dispose();
     _scrollController.dispose();
     _streamSubscription?.cancel();
     super.dispose();
   }
   ```
3. **إلغاء اشتراكات الـ Timers**:
   - أي مؤقت زمني `Timer` يجب إيقافه بـ `timer.cancel()` عند التخلص من الـ Widget أو الـ Controller لمنع استمرار استهلاك الموارد في الخلفية.

---

## 3. معايير إدارة الحالة (State Management Standards)

1. **عدم كتم وتخزين الحالة في الواجهة**:
   - البيانات الحيوية للمستخدم ومنطق العمل لا يتم تخزينها داخل متغيرات `StatefulWidget` إلا إذا كانت مرتبطة بحالة بصرية بحتة (مثل حالة الـ Focus أو الـ Animation).
2. **حالات صريحة وغير قابلة للتعديل (Immutable States)**:
   - يجب أن تكون كائنات الحالة معرّفة بحقول `final` فقط، مع توفير دالة `copyWith` للتحديث الآمن.
   - تجنب تعديل مصفوفات الحالة مباشرة (`list.add()`)؛ استبدلها بمصفوفات جديدة منسوخة (`[...state.items, newItem]`).
3. **فصل الحالات بصيغة واضحة (Sealed Classes / Union Types)**:
   - يفضل استخدام الـ Sealed Classes في Dart لتمثيل الحالات:
   ```dart
   sealed class PlantState {
     const PlantState();
   }
   class PlantInitial extends PlantState { const PlantInitial(); }
   class PlantLoading extends PlantState { const PlantLoading(); }
   class PlantLoaded extends PlantState {
     final List<PlantEntity> plants;
     const PlantLoaded(this.plants);
   }
   class PlantError extends PlantState {
     final String message;
     const PlantError(this.message);
   }
   ```

---

## 4. التعامل مع الصور والأصول (Asset & Image Optimization)
- استخدم مكتبات التخزين المؤقت للصور مثل `cached_network_image` للصور القادمة من الإنترنت.
- وفر أحجاماً مناسبة للصور وتجنب تحميل صور بدقة 4K في مربعات صور مصغرة (Thumbnails)؛ حدد `cacheWidth` و `cacheHeight`.
- استخدم SVG للأيقونات والتصميمات المتجهة.
