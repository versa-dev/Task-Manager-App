// CONCEPT: Drawer Navigation
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import '../utils/constants.dart';

class FilterDrawer extends StatelessWidget {
  const FilterDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // CONCEPT: DrawerHeader
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(
                  Icons.filter_list,
                  size: 48,
                  color: Colors.white,
                ),
                const SizedBox(height: 8),
                Text(
                  'Filters',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          
          // Category Filters
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Category',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          
          // CONCEPT: ListTile for navigation items
          ListTile(
            leading: const Icon(Icons.all_inclusive),
            title: const Text('All Categories'),
            selected: taskProvider.filterCategory == null,
            onTap: () {
              taskProvider.setFilterCategory(null);
              Navigator.pop(context);
            },
          ),
          
          ...TaskCategory.values.map((category) {
            return ListTile(
              leading: Icon(AppHelpers.getCategoryIcon(category.name)),
              title: Text(category.name.capitalize()),
              selected: taskProvider.filterCategory == category,
              onTap: () {
                taskProvider.setFilterCategory(category);
                Navigator.pop(context);
              },
            );
          }),
          
          const Divider(),
          
          // Status Filter
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Status',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          
          // CONCEPT: SwitchListTile
          SwitchListTile(
            title: const Text('Show Completed Only'),
            value: taskProvider.showCompletedOnly,
            onChanged: (value) {
              taskProvider.toggleShowCompletedOnly();
            },
            secondary: const Icon(Icons.check_circle),
          ),
          
          const Divider(),
          
          // Clear Filters
          ListTile(
            leading: const Icon(Icons.clear_all),
            title: const Text('Clear All Filters'),
            onTap: () {
              taskProvider.clearFilters();
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
