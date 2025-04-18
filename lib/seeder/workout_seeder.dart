import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/workout_model.dart';

class WorkoutSeeder {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Seeder function
  Future<void> seedWorkouts() async {
    try {
      // Define the workouts with different fitness levels
      List<WorkoutModel> workouts = [
        // Beginner Level Workouts
        WorkoutModel(
          id: '1',
          name: 'Beginner Full Body Workout',
          category: 'Strength',
          duration: 45,
          caloriesBurned: 300,
          exercises: [
            {
              'name': 'Push Up',
              'image': 'push_up_image_url',
              'duration': {'minutes': 2, 'seconds': 0},
            },
            {
              'name': 'Squats',
              'image': 'squats_image_url',
              'duration': {'minutes': 3, 'seconds': 0},
            },
            {
              'name': 'Jumping Jacks',
              'image': 'jumping_jacks_image_url',
              'duration': {'minutes': 2, 'seconds': 30},
            },
            {
              'name': 'Plank',
              'image': 'plank_image_url',
              'duration': {'minutes': 1, 'seconds': 30},
            },
            {
              'name': 'Lunges',
              'image': 'lunges_image_url',
              'duration': {'minutes': 3, 'seconds': 0},
            },
            {
              'name': 'Mountain Climbers',
              'image': 'mountain_climbers_image_url',
              'duration': {'minutes': 2, 'seconds': 30},
            },
          ],
          fitnessLevel: 'Beginner',
        ),

        // Intermediate Level Workouts
        WorkoutModel(
          id: '2',
          name: 'Intermediate Strength Workout',
          category: 'Strength',
          duration: 60,
          caloriesBurned: 500,
          exercises: [
            {
              'name': 'Push Up',
              'image': 'push_up_image_url',
              'duration': {'minutes': 3, 'seconds': 0},
            },
            {
              'name': 'Burpees',
              'image': 'burpees_image_url',
              'duration': {'minutes': 4, 'seconds': 0},
            },
            {
              'name': 'Squats',
              'image': 'squats_image_url',
              'duration': {'minutes': 3, 'seconds': 0},
            },
            {
              'name': 'Plank',
              'image': 'plank_image_url',
              'duration': {'minutes': 2, 'seconds': 0},
            },
            {
              'name': 'Lunges',
              'image': 'lunges_image_url',
              'duration': {'minutes': 3, 'seconds': 0},
            },
            {
              'name': 'Jumping Jacks',
              'image': 'jumping_jacks_image_url',
              'duration': {'minutes': 3, 'seconds': 0},
            },
          ],
          fitnessLevel: 'Intermediate',
        ),

        // Hard Level Workouts
        WorkoutModel(
          id: '3',
          name: 'Advanced HIIT Workout',
          category: 'HIIT',
          duration: 75,
          caloriesBurned: 700,
          exercises: [
            {
              'name': 'Burpees',
              'image': 'burpees_image_url',
              'duration': {'minutes': 4, 'seconds': 0},
            },
            {
              'name': 'High Knees',
              'image': 'high_knees_image_url',
              'duration': {'minutes': 3, 'seconds': 30},
            },
            {
              'name': 'Push Up',
              'image': 'push_up_image_url',
              'duration': {'minutes': 4, 'seconds': 0},
            },
            {
              'name': 'Mountain Climbers',
              'image': 'mountain_climbers_image_url',
              'duration': {'minutes': 4, 'seconds': 0},
            },
            {
              'name': 'Squats',
              'image': 'squats_image_url',
              'duration': {'minutes': 4, 'seconds': 0},
            },
            {
              'name': 'Plank',
              'image': 'plank_image_url',
              'duration': {'minutes': 3, 'seconds': 0},
            },
          ],
          fitnessLevel: 'Hard',
        ),
      ];

      // Loop through each workout and add it to Firestore
      for (WorkoutModel workout in workouts) {
        await _firestore.collection('workouts').doc(workout.id).set(workout.toMap());
      }

      print('Workouts seeded successfully!');
    } catch (e) {
      print('Error seeding workouts: $e');
    }
  }
}
