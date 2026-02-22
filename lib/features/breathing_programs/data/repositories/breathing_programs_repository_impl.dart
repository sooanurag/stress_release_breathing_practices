import '../../domain/entities/breathing_program.dart';
import '../../domain/repositories/breathing_programs_repository.dart';
import '../datasources/local_breathing_programs_data_source.dart';

class BreathingProgramsRepositoryImpl implements BreathingProgramsRepository {
  const BreathingProgramsRepositoryImpl(this._localDataSource);

  final LocalBreathingProgramsDataSource _localDataSource;

  @override
  Future<List<BreathingProgram>> getPrograms() async {
    final models = _localDataSource.getPrograms();
    return models.map((model) => model.toEntity()).toList(growable: false);
  }
}
