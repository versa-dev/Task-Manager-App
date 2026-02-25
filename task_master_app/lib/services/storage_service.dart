// CONCEPT: Local Storage Service
// Handles data persistence using SharedPreferences
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class StorageService {
  static SharedPreferences? _prefs;
  
  // Storage keys
  static const String _tasksKey = 'tasks';
  static const String _themeModeKey = 'theme_mode';

  // CONCEPT: Singleton Pattern
  // Initialize storage service once
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // CONCEPT: JSON Encoding/Decoding
  // Save tasks to local storage
  static Future<void> saveTasks(List<Task> tasks) async {
    try {
      // Convert tasks to JSON
      final tasksJson = tasks.map((task) => task.toJson()).toList();
      // Encode to string
      final tasksString = jsonEncode(tasksJson);
      // Save to SharedPreferences
      await _prefs?.setString(_tasksKey, tasksString);
    } catch (e) {
      debugPrint('Error saving tasks: $e');
    }
  }

  // Load tasks from local storage
  static Future<List<Task>> loadTasks() async {
    try {
      final tasksString = _prefs?.getString(_tasksKey);
      if (tasksString == null) return [];
      
      // Decode JSON string
      final List<dynamic> tasksJson = jsonDecode(tasksString);
      // Convert to Task objects
      return tasksJson.map((json) => Task.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error loading tasks: $e');
      return [];
    }
  }

  // Save theme mode
  static Future<void> saveThemeMode(ThemeMode mode) async {
    await _prefs?.setString(_themeModeKey, mode.toString());
  }

  // Load theme mode
  static Future<ThemeMode> getThemeMode() async {
    final modeString = _prefs?.getString(_themeModeKey);
    if (modeString == null) return ThemeMode.system;
    
    // Parse string to ThemeMode enum
    switch (modeString) {
      case 'ThemeMode.light':
        return ThemeMode.light;
      case 'ThemeMode.dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  // Clear all data
  static Future<void> clearAll() async {
    await _prefs?.clear();
  }
}
