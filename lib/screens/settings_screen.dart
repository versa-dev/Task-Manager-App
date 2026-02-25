// CONCEPT: Settings and Preferences Screen
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/task_provider.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final taskProvider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Theme Section
          const ListTile(
            title: Text(
              'Appearance',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          
          // CONCEPT: RadioListTile
          RadioListTile<ThemeMode>(
            title: const Text('Light Mode'),
            value: ThemeMode.light,
            groupValue: themeProvider.themeMode,
            onChanged: (value) {
              themeProvider.setThemeMode(value!);
            },
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Dark Mode'),
            value: ThemeMode.dark,
            groupValue: themeProvider.themeMode,
            onChanged: (value) {
              themeProvider.setThemeMode(value!);
            },
          ),
          RadioListTile<ThemeMode>(
            title: const Text('System Default'),
            value: ThemeMode.system,
            groupValue: themeProvider.themeMode,
            onChanged: (value) {
              themeProvider.setThemeMode(value!);
            },
          ),
          
          const Divider(),
          
          // Data Section
          const ListTile(
            title: Text(
              'Data Management',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Total Tasks'),
            trailing: Text('${taskProvider.totalTasks}'),
          ),
          
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: const Text('Clear All Data'),
            subtitle: const Text('This will delete all tasks'),
            onTap: () => _showClearDataDialog(context),
          ),
          
          const Divider(),
          
          // About Section
          const ListTile(
            title: Text(
              'About',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          
          const ListTile(
            leading: Icon(Icons.info),
            title: Text('Version'),
            trailing: Text('1.0.0'),
          ),
          
          ListTile(
            leading: const Icon(Icons.code),
            title: const Text('Learning Project'),
            subtitle: const Text('Comprehensive Flutter concepts demo'),
            onTap: () {
              // CONCEPT: showAboutDialog
              showAboutDialog(
                context: context,
                applicationName: 'Task Master',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(Icons.task_alt, size: 48),
                children: [
                  const Text(
                    'A comprehensive Flutter desktop application '
                    'demonstrating all major Flutter concepts including:\n\n'
                    '• State Management (Provider)\n'
                    '• Local Storage\n'
                    '• Forms & Validation\n'
                    '• Animations\n'
                    '• Navigation\n'
                    '• Theming\n'
                    '• And much more!',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // CONCEPT: Confirmation Dialog
  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data?'),
        content: const Text(
          'This will permanently delete all your tasks. '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await StorageService.clearAll();
              // Reload tasks
              final taskProvider = Provider.of<TaskProvider>(
                context,
                listen: false,
              );
              // Clear in-memory tasks
              while (taskProvider.totalTasks > 0) {
                final tasks = taskProvider.tasks;
                if (tasks.isNotEmpty) {
                  await taskProvider.deleteTask(tasks.first.id);
                }
              }
              
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('All data cleared')),
                );
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete All'),
          ),
        ],
      ),
    );
  }
}
