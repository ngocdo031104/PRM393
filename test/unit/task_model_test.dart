import 'package:flutter_test/flutter_test.dart';
import 'package:lab11_new/models/task_model.dart';

void main() {
  group('Task Model Tests', () {
    test('Default completed value should be false', () {
      // Arrange
      final task = Task(id: '1', title: 'Test Task');

      // Assert
      expect(task.completed, isFalse);
    });

    test('toggle() should switch true to false and vice versa', () {
      // Arrange
      final task = Task(id: '2', title: 'Test Toggle');

      // Act
      task.toggle();

      // Assert
      expect(task.completed, isTrue);

      // Act again
      task.toggle();

      // Assert again
      expect(task.completed, isFalse);
    });
  });
}
