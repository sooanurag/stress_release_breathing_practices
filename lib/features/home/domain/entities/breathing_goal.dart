enum BreathingGoal { stressRelease, improveFocus }

extension BreathingGoalX on BreathingGoal {
  String get title {
    switch (this) {
      case BreathingGoal.stressRelease:
        return 'Stress Release';
      case BreathingGoal.improveFocus:
        return 'Improve Focus';
    }
  }

  String get description {
    switch (this) {
      case BreathingGoal.stressRelease:
        return 'Calming routines to reduce stress and reset breathing rhythm.';
      case BreathingGoal.improveFocus:
        return 'Structured breathing patterns to improve concentration.';
    }
  }
}
