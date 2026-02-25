// MAIN ENTRY POINT
// This is where your Flutter app starts execution
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/task_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/home_screen.dart';
import 'services/storage_service.dart';

// Main function: Entry point of the application
void main() async {
  // CONCEPT: WidgetsFlutterBinding
  // Ensures Flutter is initialized before running async operations
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize local storage service
  await StorageService.init();
  
  // Run the app
  runApp(const MyApp());
}

// CONCEPT: StatelessWidget
// Immutable widget that doesn't maintain state
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // CONCEPT: MultiProvider
    // Provides multiple state management objects to the widget tree
    return MultiProvider(
      providers: [
        // ChangeNotifierProvider: Listens to changes and rebuilds widgets
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      // CONCEPT: Consumer
      // Rebuilds when the provided value changes
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          // CONCEPT: MaterialApp
          // Root widget that provides Material Design structure
          return MaterialApp(
            // App metadata
            title: 'Task Master - Learn Flutter',
            
            // CONCEPT: Theme
            // Defines app-wide visual properties
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.light,
              ),
              useMaterial3: true,
              
              // Custom text theme
              textTheme: const TextTheme(
                headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                bodyLarge: TextStyle(fontSize: 16),
              ),
              
              // Card theme
              cardTheme: CardThemeData(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            
            // Dark theme
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
            
            // Theme mode (light/dark/system)
            themeMode: themeProvider.themeMode,
            
            // Remove debug banner
            debugShowCheckedModeBanner: false,
            
            // Initial route
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
