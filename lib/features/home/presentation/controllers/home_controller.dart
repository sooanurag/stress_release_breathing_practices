import 'package:flutter/foundation.dart';

import '../../../breathing_programs/data/datasources/local_breathing_programs_data_source.dart';
import '../../../breathing_programs/data/repositories/breathing_programs_repository_impl.dart';
import '../../../breathing_programs/domain/entities/breathing_program.dart';
import '../../../breathing_programs/domain/usecases/get_breathing_programs.dart';

class HomeController extends ChangeNotifier {
  HomeController({GetBreathingPrograms? getBreathingPrograms})
    : _getBreathingPrograms =
          getBreathingPrograms ??
          GetBreathingPrograms(
            const BreathingProgramsRepositoryImpl(
              LocalBreathingProgramsDataSourceImpl(),
            ),
          );

  final GetBreathingPrograms _getBreathingPrograms;

  List<BreathingProgram> _programs = const <BreathingProgram>[];
  bool _isLoading = false;
  String? _errorMessage;

  List<BreathingProgram> get programs => _programs;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadPrograms() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _programs = await _getBreathingPrograms();
    } catch (error, stackTrace) {
      debugPrint('HomeController.loadPrograms error: $error');
      debugPrintStack(stackTrace: stackTrace);
      _errorMessage = 'Unable to load breathing programs.';
    }

    _isLoading = false;
    notifyListeners();
  }

  List<BreathingProgram> programsByCategory(BreathingProgramCategory category) {
    return _programs
        .where((program) => program.category == category)
        .toList(growable: false);
  }
}
