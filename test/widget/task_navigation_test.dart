import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab11_new/models/task_model.dart';
import 'package:lab11_new/repositories/task_repository.dart';
import 'package:lab11_new/screens/task_list_screen.dart';

void main() {
  testWidgets('Navigation: Task List -> Task Detail', (WidgetTester tester) async {
    // 1. Seed repository with at least one task.
    final repository = TaskRepository();
    repository.addTask(Task(id: '1', title: 'Seeded Task'));

    // 2. Pump TaskListScreen.
    await tester.pumpWidget(MaterialApp(
      home: TaskListScreen(repository: repository),
    ));

    // Verify task is present in list
    expect(find.text('Seeded Task'), findsOneWidget);

    // 3. Tap seeded task
    await tester.tap(find.text('Seeded Task'));
    
    // 4. call pumpAndSettle()
    await tester.pumpAndSettle();

    // 5. Validate:
    // AppBar title: "Task Detail"
    expect(find.descendant(
      of: find.byType(AppBar),
      matching: find.text('Task Detail'),
    ), findsOneWidget);

    // TextField key: detailTitleField
    expect(find.byKey(const Key('detailTitleField')), findsOneWidget);
  });
}
