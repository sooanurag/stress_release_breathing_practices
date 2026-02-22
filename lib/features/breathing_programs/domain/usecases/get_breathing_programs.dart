import '../entities/breathing_program.dart';
import '../repositories/breathing_programs_repository.dart';

class GetBreathingPrograms {
  const GetBreathingPrograms(this._repository);

  final BreathingProgramsRepository _repository;

  Future<List<BreathingProgram>> call() => _repository.getPrograms();
}

class GetBreathingProgramsByCategory {
  const GetBreathingProgramsByCategory(this._repository);

  final BreathingProgramsRepository _repository;

  Future<List<BreathingProgram>> call(BreathingProgramCategory category) async {
    final programs = await _repository.getPrograms();
    return programs
        .where((program) => program.category == category)
        .toList(growable: false);
  }
}
