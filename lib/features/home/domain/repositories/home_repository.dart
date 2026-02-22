import '../entities/breathing_goal.dart';

abstract class HomeRepository {
  Future<List<BreathingGoal>> getBreathingGoals();
}
