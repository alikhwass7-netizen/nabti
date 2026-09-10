import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nabti/core/widgets/app_badge.dart';
import 'package:nabti/core/widgets/app_button.dart';

void main() {
  group('Core Widgets Smoke Tests', () {
    testWidgets('AppButton renders label and handles tap', (tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppButton(
              label: 'حفظ النبتة',
              onPressed: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      expect(find.text('حفظ النبتة'), findsOneWidget);

      await tester.tap(find.text('حفظ النبتة'));
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('AppBadge displays correct text and icon', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppBadge(
              label: 'آمن للحيوانات',
              variant: AppBadgeVariant.petFriendly,
              icon: Icon(Icons.pets),
            ),
          ),
        ),
      );

      expect(find.text('آمن للحيوانات'), findsOneWidget);
      expect(find.byIcon(Icons.pets), findsOneWidget);
    });
  });
}
