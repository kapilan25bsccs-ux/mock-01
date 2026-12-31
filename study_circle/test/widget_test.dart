import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:study_circle/app.dart';
import 'package:study_circle/core/constants/app_constants.dart';

void main() {
  testWidgets('StudyCircleApp renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: StudyCircleApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text('Your Study Circles'), findsOneWidget);
  });
}
