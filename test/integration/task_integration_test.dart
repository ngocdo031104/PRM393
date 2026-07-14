import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab11_new/main.dart'; // import the main app

void main() {
  testWidgets('Full flow: Add task, open detail, edit, save, verify', (WidgetTester tester) async {
    // 2. Simulate full flow:
    await tester.pumpWidget(const TasklyApp());

    // Add "Original title"
    await tester.enterText(find.byType(TextField), 'Original title');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify it is added
    expect(find.text('Original title'), findsOneWidget);

    // Tap task -> open detail
    await tester.tap(find.text('Original title'));
    await tester.pumpAndSettle();

    // Edit -> "Updated title"
    final detailFieldFinder = find.byKey(const Key('detailTitleField'));
    expect(detailFieldFinder, findsOneWidget);
    
    // Clear and enter new text
    await tester.enterText(detailFieldFinder, 'Updated title');
    await tester.pump();

    // Save
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // Verify updated title appears in list
    expect(find.text('Updated title'), findsOneWidget);
    expect(find.text('Original title'), findsNothing);
  });
}
