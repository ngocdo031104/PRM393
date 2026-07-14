import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab11_new/repositories/task_repository.dart';
import 'package:lab11_new/screens/task_list_screen.dart';

void main() {
  Widget createWidgetUnderTest(TaskRepository repository) {
    return MaterialApp(
      home: TaskListScreen(repository: repository),
    );
  }

  testWidgets('Empty State: "No tasks yet. Add one!" is shown', (WidgetTester tester) async {
    final repository = TaskRepository();
    await tester.pumpWidget(createWidgetUnderTest(repository));

    expect(find.text('No tasks yet. Add one!'), findsOneWidget);
  });

  testWidgets('Add Task: enter text -> tap add -> verify UI updates', (WidgetTester tester) async {
    final repository = TaskRepository();
    await tester.pumpWidget(createWidgetUnderTest(repository));

    // Enter text
    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.pump();

    // Tap add
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify UI updates
    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('No tasks yet. Add one!'), findsNothing);
  });

  testWidgets('Multiple Tasks: add two tasks -> verify both visible', (WidgetTester tester) async {
    final repository = TaskRepository();
    await tester.pumpWidget(createWidgetUnderTest(repository));

    // Add task 1
    await tester.enterText(find.byType(TextField), 'Task A');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Add task 2
    await tester.enterText(find.byType(TextField), 'Task B');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify both are visible
    expect(find.text('Task A'), findsOneWidget);
    expect(find.text('Task B'), findsOneWidget);
  });
}
