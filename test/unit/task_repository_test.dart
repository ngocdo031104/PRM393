import 'package:flutter_test/flutter_test.dart';
import 'package:lab11_new/models/task_model.dart';
import 'package:lab11_new/repositories/task_repository.dart';

void main() {
  group('Task Repository Tests', () {
    late TaskRepository repository;

    setUp(() {
      repository = TaskRepository();
    });

    test('addTask() should add a task to the list', () {
      // Arrange
      final task = Task(id: '1', title: 'Task 1');

      // Act
      repository.addTask(task);

      // Assert
      expect(repository.tasks.length, 1);
      expect(repository.tasks.first.title, 'Task 1');
    });

    test('deleteTask() should remove a task from the list', () {
      // Arrange
      final task1 = Task(id: '1', title: 'Task 1');
      final task2 = Task(id: '2', title: 'Task 2');
      repository.addTask(task1);
      repository.addTask(task2);

      // Act
      repository.deleteTask('1');

      // Assert
      expect(repository.tasks.length, 1);
      expect(repository.tasks.first.id, '2');
    });

    test('updateTask() should update an existing task', () {
      // Arrange
      final task = Task(id: '1', title: 'Old Title');
      repository.addTask(task);

      // Act
      final updatedTask = Task(id: '1', title: 'New Title', completed: true);
      repository.updateTask(updatedTask);

      // Assert
      expect(repository.tasks.length, 1);
      expect(repository.tasks.first.title, 'New Title');
      expect(repository.tasks.first.completed, isTrue);
    });
  });
}
