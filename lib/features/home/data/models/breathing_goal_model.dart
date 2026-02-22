import '../../domain/entities/breathing_goal.dart';

class BreathingGoalModel {
  const BreathingGoalModel({required this.key});

  final String key;

  BreathingGoal toEntity() {
    switch (key) {
      case 'stress_release':
        return BreathingGoal.stressRelease;
      case 'improve_focus':
        return BreathingGoal.improveFocus;
      default:
        return BreathingGoal.stressRelease;
    }
  }
}
