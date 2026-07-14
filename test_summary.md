# Test Summary Document

## Overview
This document summarizes the testing suite implemented for the Taskly App (Lab 11).

## Number of Tests
- **Unit Tests**: 4 tests (2 for Task model, 2 for TaskRepository - though repository has 3 tests, total unit tests = 5)
- **Widget Tests**: 3 tests (for TaskListScreen)
- **Navigation Tests**: 1 test
- **Integration Tests**: 1 test
- **Total Tests Run**: 10 tests

## Types of Tests
1. **Unit Tests**: Validated the core Dart logic without any Flutter dependencies. Used to ensure the `Task` model's default values and toggling work correctly, and that the `TaskRepository` properly handles adding, updating, and removing tasks.
2. **Widget Tests**: Validated the UI components in isolation. Ensured that empty states render correctly, and that adding tasks updates the UI instantly.
3. **Navigation Tests**: Verified the routing mechanism. Ensured that tapping a task correctly pushes the `TaskDetailScreen` onto the navigation stack with the expected widgets.
4. **Integration Tests**: End-to-end tests simulating a user's full flow. Used to verify that adding a task, opening its details, editing it, saving, and returning to the updated list works seamlessly in a real app environment.

## Behaviors Validated
- Task model defaults and toggle status correctly.
- TaskRepository adds, deletes, and updates tasks in its internal list.
- TaskListScreen displays "No tasks yet. Add one!" when empty.
- User can input text and tap the add icon to create a new task.
- Multiple tasks display correctly in the list.
- Tapping a task navigates to the TaskDetailScreen, showing the app bar and text field.
- The full end-to-end flow of creating a task, editing its title, saving, and seeing the new title in the list functions correctly.

## Known Limitations
- The integration test currently only tests the happy path. It does not test edge cases like saving a task with an empty title.
- There are no tests for accessibility features (e.g., ensuring `Semantics` are correct).
- The state management is basic `setState`, so tests regarding advanced state management solutions (like Provider or Bloc) are not applicable here.
- The repository data is not persisted across app restarts, meaning integration tests start with an empty slate every time.
