import 'package:firebase_core/firebase_core.dart';
import 'package:fitness_buddy_mobile/seeder/fitness_seeder.dart';
import 'package:fitness_buddy_mobile/seeder/user_seeder.dart';
import 'package:fitness_buddy_mobile/seeder/workout_seeder.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/routes.dart';
import 'core/app_theme.dart';


void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  // Check if Firebase is already initialized
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp();
  } else {
    Firebase.app(); // Use the existing initialized app
  }
  //final userSeeder = UserSeeder();
  //final workoutSeeder = WorkoutSeeder();
  //final progressSeeder = ProgressSeeder();
  //await userSeeder.seedUsers();
  //await workoutSeeder.seedWorkout();
  //await progressSeeder.seedProgress();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness Buddy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: Routes.initial,
      routes: Routes.getRoutes(),
    );
  }
}
