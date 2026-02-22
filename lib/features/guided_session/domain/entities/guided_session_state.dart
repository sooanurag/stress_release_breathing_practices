import '../../../breathing_programs/domain/entities/breathing_program.dart';

enum GuidedSessionStatus { ready, running, paused, completed, stopped }

class GuidedSessionState {
  const GuidedSessionState({
    required this.program,
    required this.status,
    required this.currentCycleIndex,
    required this.currentPhaseIndex,
    required this.elapsedSession,
    required this.elapsedPhase,
    required this.voicePromptsEnabled,
    this.completedCycles = 0,
  });

  final BreathingProgram program;
  final GuidedSessionStatus status;
  final int currentCycleIndex;
  final int currentPhaseIndex;
  final int completedCycles;
  final Duration elapsedSession;
  final Duration elapsedPhase;
  final bool voicePromptsEnabled;

  BreathingPhase? get currentPhase {
    if (currentPhaseIndex < 0 || currentPhaseIndex >= program.phases.length) {
      return null;
    }
    return program.phases[currentPhaseIndex];
  }

  Duration get totalDuration => program.totalDuration;

  double get totalProgress {
    final totalMs = totalDuration.inMilliseconds;
    if (totalMs == 0) {
      return 0;
    }
    return (elapsedSession.inMilliseconds / totalMs).clamp(0.0, 1.0);
  }

  double get phaseProgress {
    final phase = currentPhase;
    if (phase == null || phase.seconds == 0) {
      return 0;
    }
    final phaseMs = phase.seconds * 1000;
    return (elapsedPhase.inMilliseconds / phaseMs).clamp(0.0, 1.0);
  }

  int get currentPhaseRemainingSeconds {
    final phase = currentPhase;
    if (phase == null) {
      return 0;
    }
    final remainingMs =
        (phase.seconds * 1000) - elapsedPhase.inMilliseconds.clamp(0, 1 << 30);
    final safeRemainingMs = remainingMs < 0 ? 0 : remainingMs;
    return (safeRemainingMs / 1000).ceil();
  }

  String get sessionProgressLabel =>
      '${elapsedSession.inSeconds}s / ${totalDuration.inSeconds}s';

  GuidedSessionState copyWith({
    GuidedSessionStatus? status,
    int? currentCycleIndex,
    int? currentPhaseIndex,
    int? completedCycles,
    Duration? elapsedSession,
    Duration? elapsedPhase,
    bool? voicePromptsEnabled,
  }) {
    return GuidedSessionState(
      program: program,
      status: status ?? this.status,
      currentCycleIndex: currentCycleIndex ?? this.currentCycleIndex,
      currentPhaseIndex: currentPhaseIndex ?? this.currentPhaseIndex,
      completedCycles: completedCycles ?? this.completedCycles,
      elapsedSession: elapsedSession ?? this.elapsedSession,
      elapsedPhase: elapsedPhase ?? this.elapsedPhase,
      voicePromptsEnabled: voicePromptsEnabled ?? this.voicePromptsEnabled,
    );
  }
}
