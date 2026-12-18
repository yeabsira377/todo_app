# Todo App

A simple and user-friendly Todo List application built with Flutter. This application helps users organize their daily tasks, track completed activities, and manage their tasks easily.

## Features

- **Add Tasks:** Create new tasks with a title and description.
- **Edit Tasks:** Update existing task information.
- **Complete Tasks:** Mark tasks as completed or incomplete using a checkbox.
- **Strikethrough:** Completed tasks display their titles with a strikethrough.
- **Delete Tasks:** Delete tasks with an Undo option to restore them.
- **Undo Timer:** The Undo message automatically disappears after 3 seconds.
- **Theme Setting:** Switch between light and dark themes.
- **Navigation:** Navigate between the Home screen and Task Form screen.
- **Animations:** Smooth visual animations when updating tasks.
- **Task Counter:** View the number of completed tasks.
- **Empty State:** Displays an empty-state message when there are no tasks.

## Technologies Used

- **Flutter:** Cross-platform application development framework.
- **Dart:** Programming language.
- **Riverpod:** State management.
- **GoRouter:** Navigation and routing.

## Project Structure

```text
lib/
├── app/
├── models/
├── providers/
├── screens/
├── widgets/
└── main.dart
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code
- Google Chrome or another supported device

### Installation

1. Clone the repository:

```bash
git clone https://github.com/yeabsira377/todo_app.git
```

2. Navigate to the project folder:

```bash
cd todo_app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application in Chrome:

```bash
flutter run -d chrome
```

## Application Screens

### 1. Todo List Screen (`/`)

- Displays all tasks with their titles and checkboxes.
- Allows users to mark tasks as completed or incomplete.
- Completed tasks show a strikethrough title.
- Tapping a task opens its detail/form screen.
- Users can delete tasks using the delete icon.
- A plus button opens the form to create a new task.
- An empty-state message appears when there are no tasks.

### 2. Todo Form Screen (`/task`)

- Allows users to enter a task title and description.
- Supports creating new tasks and editing existing tasks.
- Saves task information and returns to the task list.

## AI Usage and Justification

I used AI as a development and learning assistant during this project.

### How I Used AI

1. **Learning Flutter:** Understanding Flutter widgets, Dart concepts, and application structure.
2. **State Management:** Learning how Riverpod manages application state and updates the user interface.
3. **Navigation:** Understanding how GoRouter handles navigation between screens.
4. **Troubleshooting:** Identifying and solving technical errors related to Flutter installation, SDK configuration, and application execution.
5. **Animations:** Understanding and implementing animations using Flutter animation widgets.
6. **Code Understanding:** Reviewing code and understanding how different components work together.

### Why I Used AI

I used AI because it helped me understand unfamiliar concepts, solve technical problems, and explore different ways to implement application features.

AI was used as a supporting tool, not as a replacement for my own learning and involvement. I reviewed suggested code, implemented changes, and tested the application to make sure its implemented features worked correctly.

## Testing

The application was manually tested for the following functionalities:

- Adding a task.
- Editing an existing task.
- Marking a task as completed and incomplete.
- Deleting a task and restoring it using Undo.
- Checking that the Undo message disappears after 3 seconds.
- Switching between light and dark themes.
- Checking task animations.
- Navigating between screens.
- Displaying the empty state when there are no tasks.

## Author

**Yeabsira Mitiku**

GitHub: https://github.com/yeabsira377

## Repository

https://github.com/yeabsira377/todo_app
