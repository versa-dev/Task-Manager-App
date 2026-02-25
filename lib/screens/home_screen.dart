// CONCEPT: StatefulWidget
// Widget that maintains mutable state
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/task_list.dart';
import '../widgets/statistics_card.dart';
import '../widgets/filter_drawer.dart';
import 'add_task_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  // CONCEPT: Controllers
  final TextEditingController _searchController = TextEditingController();
  late AnimationController _fabAnimationController;
  late Animation<double> _fabAnimation;

  @override
  void initState() {
    super.initState();
    
    // CONCEPT: Animation Setup
    _fabAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    
    _fabAnimation = CurvedAnimation(
      parent: _fabAnimationController,
      curve: Curves.easeInOut,
    );
    
    _fabAnimationController.forward();
  }

  @override
  void dispose() {
    // CONCEPT: Resource Cleanup
    // Always dispose controllers to prevent memory leaks
    _searchController.dispose();
    _fabAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // CONCEPT: Provider.of
    // Access provider data
    final taskProvider = Provider.of<TaskProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      // CONCEPT: AppBar
      // Top navigation bar
      appBar: AppBar(
        title: const Text('Task Master'),
        centerTitle: true,
        elevation: 2,
        actions: [
          // CONCEPT: IconButton
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode(context) 
                ? Icons.light_mode 
                : Icons.dark_mode,
            ),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Toggle Theme',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // CONCEPT: Navigation
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
            tooltip: 'Settings',
          ),
        ],
      ),
      
      // CONCEPT: Drawer
      // Side navigation menu
      drawer: const FilterDrawer(),
      
      // CONCEPT: Body with Column Layout
      body: Column(
        children: [
          // Statistics Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: StatisticsCard(
              totalTasks: taskProvider.totalTasks,
              completedTasks: taskProvider.completedTasks,
              pendingTasks: taskProvider.pendingTasks,
              overdueTasks: taskProvider.overdueTasks,
            ),
          ),
          
          // CONCEPT: Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search tasks...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        taskProvider.setSearchQuery('');
                      },
                    )
                  : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                taskProvider.setSearchQuery(value);
              },
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Active Filters Display
          if (taskProvider.filterCategory != null || taskProvider.showCompletedOnly)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  const Text('Filters: '),
                  if (taskProvider.filterCategory != null)
                    Chip(
                      label: Text(taskProvider.filterCategory!.name),
                      onDeleted: () => taskProvider.setFilterCategory(null),
                    ),
                  if (taskProvider.showCompletedOnly)
                    const Chip(label: Text('Completed Only')),
                  TextButton(
                    onPressed: () => taskProvider.clearFilters(),
                    child: const Text('Clear All'),
                  ),
                ],
              ),
            ),
          
          // CONCEPT: Expanded Widget
          // Takes remaining space in Column/Row
          Expanded(
            child: taskProvider.tasks.isEmpty
              ? _buildEmptyState()
              : const TaskList(),
          ),
        ],
      ),
      
      // CONCEPT: FloatingActionButton with Animation
      floatingActionButton: ScaleTransition(
        scale: _fabAnimation,
        child: FloatingActionButton.extended(
          onPressed: () async {
            // Navigate to add task screen
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AddTaskScreen(),
              ),
            );
          },
          icon: const Icon(Icons.add),
          label: const Text('Add Task'),
        ),
      ),
    );
  }

  // CONCEPT: Private Widget Method
  // Reusable UI component
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.task_alt,
            size: 100,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No tasks yet!',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the + button to create your first task',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
