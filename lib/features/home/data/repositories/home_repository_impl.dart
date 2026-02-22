import '../../domain/entities/breathing_goal.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_local_data_source.dart';
import '../models/breathing_goal_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._localDataSource);

  final HomeLocalDataSource _localDataSource;

  @override
  Future<List<BreathingGoal>> getBreathingGoals() async {
    final keys = _localDataSource.getGoalKeys();
    return keys
        .map((key) => BreathingGoalModel(key: key).toEntity())
        .toList(growable: false);
  }
}
