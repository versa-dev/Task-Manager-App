// CONCEPT: Complex Custom Widget with Gestures
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import '../screens/add_task_screen.dart';
import '../utils/constants.dart';

class TaskItem extends StatefulWidget {
  final Task task;

  const TaskItem({super.key, required this.task});

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    // CONCEPT: Implicit Animations
    _controller = AnimationController(
      duration: AppConstants.animationFast,
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);

    return ScaleTransition(
      scale: _scaleAnimation,
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: InkWell(
          // CONCEPT: InkWell - Material ripple effect
          onTap: () {
            // Navigate to edit screen
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddTaskScreen(taskToEdit: widget.task),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // CONCEPT: Row Layout
                Row(
                  children: [
                    // CONCEPT: Checkbox
                    Checkbox(
                      value: widget.task.isCompleted,
                      onChanged: (value) {
                        taskProvider.toggleTaskCompletion(widget.task.id);
                      },
                    ),
                    
                    // CONCEPT: Expanded - Takes remaining space
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Task title with strikethrough if completed
                          Text(
                            widget.task.title,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              decoration: widget.task.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                              color: widget.task.isCompleted
                                ? Colors.grey
                                : null,
                            ),
                          ),
                          
                          if (widget.task.description.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                widget.task.description,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.grey,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                      ),
                    ),
                    
                    // Priority indicator
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppHelpers.getPriorityColor(widget.task.priority.name),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 8),
                
                // CONCEPT: Wrap - Flexible row that wraps
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    // Category chip
                    Chip(
                      avatar: Icon(
                        AppHelpers.getCategoryIcon(widget.task.category.name),
                        size: 16,
                      ),
                      label: Text(
                        widget.task.category.name.capitalize(),
                        style: const TextStyle(fontSize: 12),
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                    
                    // Due date chip
                    if (widget.task.dueDate != null)
                      Chip(
                        avatar: Icon(
                          widget.task.isOverdue ? Icons.warning : Icons.calendar_today,
                          size: 16,
                          color: widget.task.isOverdue ? Colors.red : null,
                        ),
                        label: Text(
                          widget.task.dueDate!.toReadableString(),
                          style: TextStyle(
                            fontSize: 12,
                            color: widget.task.isOverdue ? Colors.red : null,
                          ),
                        ),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                    
                    // Tags
                    ...widget.task.tags.map((tag) => Chip(
                      label: Text(
                        tag,
                        style: const TextStyle(fontSize: 12),
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    )),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
