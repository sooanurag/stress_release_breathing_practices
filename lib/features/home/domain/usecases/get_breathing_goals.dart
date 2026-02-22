import '../entities/breathing_goal.dart';
import '../repositories/home_repository.dart';

class GetBreathingGoals {
  const GetBreathingGoals(this._repository);

  final HomeRepository _repository;

  Future<List<BreathingGoal>> call() {
    return _repository.getBreathingGoals();
  }
}
