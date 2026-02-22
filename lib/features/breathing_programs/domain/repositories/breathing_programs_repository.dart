import '../entities/breathing_program.dart';

abstract class BreathingProgramsRepository {
  Future<List<BreathingProgram>> getPrograms();
}
