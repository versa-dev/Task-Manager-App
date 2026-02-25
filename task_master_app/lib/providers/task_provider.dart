// CONCEPT: State Management with Provider
// Manages app state and notifies listeners of changes
import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../services/storage_service.dart';

// CONCEPT: ChangeNotifier
// Provides change notification to listeners
class TaskProvider extends ChangeNotifier {
  // Private list of tasks
  List<Task> _tasks = [];
  
  // Filter and sort options
  TaskCategory? _filterCategory;
  bool _showCompletedOnly = false;
  String _searchQuery = '';

  // CONCEPT: Getters
  // Expose private data with computed logic
  List<Task> get tasks {
    var filteredTasks = _tasks.where((task) {
      // Apply category filter
      if (_filterCategory != null && task.category != _filterCategory) {
        return false;
      }
      
      // Apply completed filter
      if (_showCompletedOnly && !task.isCompleted) {
        return false;
      }
      
      // Apply search filter
      if (_searchQuery.isNotEmpty) {
        return task.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               task.description.toLowerCase().contains(_searchQuery.toLowerCase());
      }
      
      return true;
    }).toList();
    
    // Sort by priority and due date
    filteredTasks.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      return b.priority.index.compareTo(a.priority.index);
    });
    
    return filteredTasks;
  }

  TaskCategory? get filterCategory => _filterCategory;
  bool get showCompletedOnly => _showCompletedOnly;
  String get searchQuery => _searchQuery;

  // Statistics getters
  int get totalTasks => _tasks.length;
  int get completedTasks => _tasks.where((t) => t.isCompleted).length;
  int get pendingTasks => _tasks.where((t) => !t.isCompleted).length;
  int get overdueTasks => _tasks.where((t) => t.isOverdue).length;

  // CONCEPT: Constructor
  TaskProvider() {
    _loadTasks();
  }

  // CONCEPT: Async/Await
  // Load tasks from local storage
  Future<void> _loadTasks() async {
    _tasks = await StorageService.loadTasks();
    notifyListeners(); // Notify widgets to rebuild
  }

  // Save tasks to local storage
  Future<void> _saveTasks() async {
    await StorageService.saveTasks(_tasks);
  }

  // CONCEPT: CRUD Operations
  // Add a new task
  Future<void> addTask(Task task) async {
    _tasks.add(task);
    await _saveTasks();
    notifyListeners(); // Trigger UI update
  }

  // Update existing task
  Future<void> updateTask(Task updatedTask) async {
    final index = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      await _saveTasks();
      notifyListeners();
    }
  }

  // Delete task
  Future<void> deleteTask(String taskId) async {
    _tasks.removeWhere((t) => t.id == taskId);
    await _saveTasks();
    notifyListeners();
  }

  // Toggle task completion
  Future<void> toggleTaskCompletion(String taskId) async {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
      );
      await _saveTasks();
      notifyListeners();
    }
  }

  // Filter methods
  void setFilterCategory(TaskCategory? category) {
    _filterCategory = category;
    notifyListeners();
  }

  void toggleShowCompletedOnly() {
    _showCompletedOnly = !_showCompletedOnly;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Clear all filters
  void clearFilters() {
    _filterCategory = null;
    _showCompletedOnly = false;
    _searchQuery = '';
    notifyListeners();
  }

  // Get task by ID
  Task? getTaskById(String id) {
    try {
      return _tasks.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }
}
