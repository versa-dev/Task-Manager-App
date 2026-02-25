# 📚 Flutter Concepts Reference Guide

This document explains every Flutter concept used in this project with examples.

## 1. Widgets

### StatelessWidget
**What**: Immutable widget that doesn't change over time.
**When**: Use for static content that doesn't need to update.
**Example**: `main.dart` - MyApp widget

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(...);
  }
}
```

### StatefulWidget
**What**: Widget that can change state and rebuild.
**When**: Use for dynamic content that updates.
**Example**: `home_screen.dart` - HomeScreen widget

```dart
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
```

---

## 2. State Management

### Provider
**What**: State management solution using InheritedWidget.
**Why**: Efficiently shares data across widget tree.
**Example**: `providers/task_provider.dart`

```dart
class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  
  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners(); // Triggers rebuild
  }
}
```

### Consumer
**What**: Widget that listens to provider changes.
**When**: Use to rebuild specific parts of UI.
**Example**: `main.dart`

```dart
Consumer<ThemeProvider>(
  builder: (context, themeProvider, child) {
    return MaterialApp(
      themeMode: themeProvider.themeMode,
    );
  },
)
```

---

## 3. Layouts

### Column
**What**: Arranges children vertically.
**Example**: `home_screen.dart`

```dart
Column(
  children: [
    Widget1(),
    Widget2(),
    Widget3(),
  ],
)
```

### Row
**What**: Arranges children horizontally.
**Example**: `task_item.dart`

```dart
Row(
  children: [
    Icon(Icons.check),
    Text('Task'),
  ],
)
```

### ListView.builder
**What**: Efficiently builds scrollable list.
**When**: Use for long lists.
**Example**: `task_list.dart`

```dart
ListView.builder(
  itemCount: tasks.length,
  itemBuilder: (context, index) {
    return TaskItem(task: tasks[index]);
  },
)
```

### Expanded
**What**: Takes remaining space in Column/Row.
**Example**: `home_screen.dart`

```dart
Column(
  children: [
    Text('Header'),
    Expanded(child: ListView(...)), // Takes remaining space
  ],
)
```

---

## 4. Navigation

### Navigator.push
**What**: Navigate to new screen.
**Example**: `home_screen.dart`

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => AddTaskScreen(),
  ),
);
```

### Navigator.pop
**What**: Return to previous screen.
**Example**: `add_task_screen.dart`

```dart
Navigator.pop(context);
```

---

## 5. Forms & Input

### Form with GlobalKey
**What**: Manages form validation.
**Example**: `add_task_screen.dart`

```dart
final _formKey = GlobalKey<FormState>();

Form(
  key: _formKey,
  child: Column(
    children: [
      TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Required field';
          }
          return null;
        },
      ),
    ],
  ),
)

// Validate
if (_formKey.currentState!.validate()) {
  // Form is valid
}
```

### TextEditingController
**What**: Controls text field content.
**Example**: `add_task_screen.dart`

```dart
final _controller = TextEditingController();

TextField(
  controller: _controller,
)

// Get value
String text = _controller.text;

// Don't forget to dispose
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

---

## 6. Data Persistence

### SharedPreferences
**What**: Store simple key-value data locally.
**Example**: `services/storage_service.dart`

```dart
// Save
await prefs.setString('key', 'value');

// Load
String? value = prefs.getString('key');
```

### JSON Serialization
**What**: Convert objects to/from JSON.
**Example**: `models/task.dart`

```dart
@JsonSerializable()
class Task {
  final String title;
  
  // From JSON
  factory Task.fromJson(Map<String, dynamic> json) => 
    _$TaskFromJson(json);
  
  // To JSON
  Map<String, dynamic> toJson() => _$TaskToJson(this);
}
```

---

## 7. Animations

### AnimationController
**What**: Controls animation timing.
**Example**: `home_screen.dart`

```dart
class _HomeScreenState extends State<HomeScreen> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _controller.forward(); // Start animation
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

### Transitions
**What**: Animated widgets.
**Example**: `task_item.dart`

```dart
ScaleTransition(
  scale: _animation,
  child: Widget(),
)
```

---

## 8. Material Design

### Scaffold
**What**: Basic screen structure.
**Example**: All screens

```dart
Scaffold(
  appBar: AppBar(title: Text('Title')),
  body: Content(),
  floatingActionButton: FloatingActionButton(),
  drawer: Drawer(),
)
```

### Card
**What**: Material design card.
**Example**: `task_item.dart`

```dart
Card(
  elevation: 4,
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Content'),
  ),
)
```

---

## 9. Theming

### ThemeData
**What**: Defines app-wide styling.
**Example**: `main.dart`

```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
    ),
    useMaterial3: true,
  ),
  darkTheme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
  ),
  themeMode: ThemeMode.system,
)
```

### Using Theme
**Example**: Throughout the app

```dart
Text(
  'Hello',
  style: Theme.of(context).textTheme.headlineLarge,
)

Container(
  color: Theme.of(context).colorScheme.primary,
)
```

---

## 10. Gestures

### InkWell
**What**: Material ripple effect on tap.
**Example**: `task_item.dart`

```dart
InkWell(
  onTap: () {
    // Handle tap
  },
  child: Container(...),
)
```

### Dismissible
**What**: Swipe to dismiss.
**Example**: `task_list.dart`

```dart
Dismissible(
  key: Key(item.id),
  onDismissed: (direction) {
    // Handle dismiss
  },
  background: Container(color: Colors.red),
  child: ListTile(...),
)
```

---

## 11. Dialogs

### AlertDialog
**Example**: `add_task_screen.dart`

```dart
showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: Text('Title'),
    content: Text('Message'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text('Cancel'),
      ),
      TextButton(
        onPressed: () {
          // Handle action
          Navigator.pop(context);
        },
        child: Text('OK'),
      ),
    ],
  ),
);
```

### DatePicker
**Example**: `add_task_screen.dart`

```dart
final date = await showDatePicker(
  context: context,
  initialDate: DateTime.now(),
  firstDate: DateTime.now(),
  lastDate: DateTime(2025),
);
```

---

## 12. Async Programming

### async/await
**Example**: `providers/task_provider.dart`

```dart
Future<void> loadTasks() async {
  // Wait for async operation
  final tasks = await StorageService.loadTasks();
  _tasks = tasks;
  notifyListeners();
}
```

### Future
**What**: Represents eventual completion of async operation.

```dart
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Data';
}
```

---

## 13. Data Models

### Classes
**Example**: `models/task.dart`

```dart
class Task {
  final String id;
  final String title;
  
  Task({
    required this.id,
    required this.title,
  });
}
```

### Enums
**Example**: `models/task.dart`

```dart
enum TaskPriority {
  low,
  medium,
  high,
}
```

### copyWith Pattern
**What**: Create modified copy (immutability).
**Example**: `models/task.dart`

```dart
Task copyWith({String? title}) {
  return Task(
    id: this.id,
    title: title ?? this.title,
  );
}
```

---

## 14. Utilities

### Extension Methods
**What**: Add methods to existing classes.
**Example**: `utils/constants.dart`

```dart
extension StringExtension on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

// Usage
String name = 'john'.capitalize(); // 'John'
```

### Constants
**Example**: `utils/constants.dart`

```dart
class AppConstants {
  static const double padding = 16.0;
  static const Duration animationDuration = 
    Duration(milliseconds: 300);
}
```

---

## 15. Best Practices

### Resource Cleanup
**Always dispose controllers:**

```dart
@override
void dispose() {
  _controller.dispose();
  _textController.dispose();
  super.dispose();
}
```

### Null Safety
**Use nullable types:**

```dart
String? nullableString;
String nonNullableString = 'value';

// Null check
if (nullableString != null) {
  print(nullableString.length);
}

// Null-aware operator
print(nullableString?.length);

// Default value
String value = nullableString ?? 'default';
```

### Const Constructors
**Use const for performance:**

```dart
const Text('Hello'); // Better than Text('Hello')
const SizedBox(height: 16);
```

---

## 🎯 Quick Reference

| Concept | File | Line/Section |
|---------|------|--------------|
| StatelessWidget | main.dart | MyApp class |
| StatefulWidget | home_screen.dart | HomeScreen class |
| Provider | task_provider.dart | TaskProvider class |
| Consumer | main.dart | Consumer<ThemeProvider> |
| ListView.builder | task_list.dart | TaskList widget |
| Form | add_task_screen.dart | Form widget |
| Navigation | home_screen.dart | Navigator.push |
| Animation | task_item.dart | AnimationController |
| SharedPreferences | storage_service.dart | StorageService class |
| JSON | task.dart | fromJson/toJson |

---

**Pro Tip**: Keep this guide open while reading the code. Cross-reference concepts as you encounter them!
