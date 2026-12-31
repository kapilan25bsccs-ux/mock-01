import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:study_circle/app.dart';
import 'package:study_circle/core/constants/app_constants.dart';

void main() {
  testWidgets('StudyCircleApp shows splash then navigates to home', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: StudyCircleApp(),
      ),
    );

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.tagline), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Your Study Circles'), findsOneWidget);
  });
}
