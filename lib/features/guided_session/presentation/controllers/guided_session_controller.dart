import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../../../breathing_programs/domain/entities/breathing_program.dart';
import '../../data/datasources/flutter_tts_voice_prompt_service.dart';
import '../../domain/entities/guided_session_state.dart';
import '../../domain/services/voice_prompt_service.dart';

class GuidedSessionController extends ChangeNotifier {
  GuidedSessionController({
    required BreathingProgram program,
    VoicePromptService? voicePromptService,
  }) : _voicePromptService =
           voicePromptService ?? FlutterTtsVoicePromptService(),
       _state = GuidedSessionState(
         program: program,
         status: GuidedSessionStatus.ready,
         currentCycleIndex: 0,
         currentPhaseIndex: 0,
         completedCycles: 0,
         elapsedSession: Duration.zero,
         elapsedPhase: Duration.zero,
         voicePromptsEnabled: true,
       );

  final VoicePromptService _voicePromptService;
  GuidedSessionState _state;
  Timer? _ticker;
  DateTime? _lastTickAt;

  GuidedSessionState get state => _state;

  BreathingProgram get program => _state.program;

  double get visualScale {
    final phase = _state.currentPhase;
    if (phase == null) {
      return 0.5;
    }
    final progress = _state.phaseProgress;
    switch (phase.type) {
      case BreathingPhaseType.inhale:
        return 0.42 + (0.58 * progress);
      case BreathingPhaseType.hold:
        return 1.0;
      case BreathingPhaseType.exhale:
        return 1.0 - (0.58 * progress);
    }
  }

  Future<void> start() async {
    await _voicePromptService.initialize();
    _resetState(status: GuidedSessionStatus.running);
    await _announce('Session starting');
    await _announceCurrentPhase();
    _startTicker();
  }

  void pause() {
    if (_state.status != GuidedSessionStatus.running) {
      return;
    }
    _ticker?.cancel();
    _ticker = null;
    _lastTickAt = null;
    _state = _state.copyWith(status: GuidedSessionStatus.paused);
    notifyListeners();
  }

  Future<void> resume() async {
    if (_state.status != GuidedSessionStatus.paused) {
      return;
    }
    _state = _state.copyWith(status: GuidedSessionStatus.running);
    notifyListeners();
    await _announceCurrentPhase();
    _startTicker();
  }

  Future<void> stop() async {
    _ticker?.cancel();
    _ticker = null;
    _lastTickAt = null;
    _state = _state.copyWith(status: GuidedSessionStatus.stopped);
    notifyListeners();
    await _voicePromptService.stop();
  }

  Future<void> restart() async {
    await stop();
    await start();
  }

  Future<void> toggleVoicePrompts(bool enabled) async {
    _state = _state.copyWith(voicePromptsEnabled: enabled);
    notifyListeners();
    if (!enabled) {
      await _voicePromptService.stop();
    }
  }

  void _resetState({required GuidedSessionStatus status}) {
    _ticker?.cancel();
    _ticker = null;
    _lastTickAt = null;
    _state = GuidedSessionState(
      program: program,
      status: status,
      currentCycleIndex: 0,
      currentPhaseIndex: 0,
      completedCycles: 0,
      elapsedSession: Duration.zero,
      elapsedPhase: Duration.zero,
      voicePromptsEnabled: _state.voicePromptsEnabled,
    );
    notifyListeners();
  }

  void _startTicker() {
    _ticker?.cancel();
    _lastTickAt = DateTime.now();
    _ticker = Timer.periodic(const Duration(milliseconds: 100), (_) {
      final now = DateTime.now();
      final previous = _lastTickAt ?? now;
      _lastTickAt = now;
      _advance(now.difference(previous));
    });
  }

  void _advance(Duration delta) {
    if (_state.status != GuidedSessionStatus.running ||
        delta <= Duration.zero) {
      return;
    }

    final phases = program.phases;
    if (phases.isEmpty || program.cycles <= 0) {
      _completeSession();
      return;
    }

    var remainingDelta = delta;
    var nextState = _state;

    while (remainingDelta > Duration.zero &&
        nextState.status == GuidedSessionStatus.running) {
      final currentPhase = phases[nextState.currentPhaseIndex];
      final phaseDuration = Duration(seconds: currentPhase.seconds);
      final phaseRemaining = phaseDuration - nextState.elapsedPhase;
      final consume = remainingDelta < phaseRemaining
          ? remainingDelta
          : phaseRemaining;

      nextState = nextState.copyWith(
        elapsedSession: nextState.elapsedSession + consume,
        elapsedPhase: nextState.elapsedPhase + consume,
      );
      remainingDelta -= consume;

      if (nextState.elapsedPhase >= phaseDuration) {
        final advancedState = _advanceToNextPhase(nextState);
        if (advancedState.status == GuidedSessionStatus.completed) {
          nextState = advancedState;
          break;
        }
        nextState = advancedState;
      }
    }

    _state = nextState;
    notifyListeners();
  }

  GuidedSessionState _advanceToNextPhase(GuidedSessionState state) {
    final phaseCount = state.program.phases.length;
    final isLastPhaseInCycle = state.currentPhaseIndex >= phaseCount - 1;

    if (!isLastPhaseInCycle) {
      final next = state.copyWith(
        currentPhaseIndex: state.currentPhaseIndex + 1,
        elapsedPhase: Duration.zero,
      );
      unawaited(_announcePhaseForState(next));
      return next;
    }

    final completedCycles = state.completedCycles + 1;
    final nextCycleIndex = state.currentCycleIndex + 1;

    if (completedCycles >= state.program.cycles) {
      return _completeSessionState(
        state.copyWith(
          completedCycles: completedCycles,
          currentCycleIndex: nextCycleIndex,
          elapsedPhase: Duration.zero,
          status: GuidedSessionStatus.completed,
          elapsedSession: state.program.totalDuration,
        ),
      );
    }

    final next = state.copyWith(
      completedCycles: completedCycles,
      currentCycleIndex: nextCycleIndex,
      currentPhaseIndex: 0,
      elapsedPhase: Duration.zero,
    );
    unawaited(_announcePhaseForState(next));
    return next;
  }

  GuidedSessionState _completeSessionState(GuidedSessionState completedState) {
    _ticker?.cancel();
    _ticker = null;
    _lastTickAt = null;
    unawaited(_announce('Session complete'));
    return completedState;
  }

  void _completeSession() {
    _state = _completeSessionState(
      _state.copyWith(status: GuidedSessionStatus.completed),
    );
    notifyListeners();
  }

  Future<void> _announceCurrentPhase() => _announcePhaseForState(_state);

  Future<void> _announcePhaseForState(GuidedSessionState state) async {
    final phase = state.currentPhase;
    if (phase == null) {
      return;
    }
    await _announce(phase.prompt);
  }

  Future<void> _announce(String text) async {
    if (!_state.voicePromptsEnabled) {
      return;
    }
    await _voicePromptService.speak(text);
  }

  String get cycleLabel {
    final completed = math.min(_state.completedCycles + 1, program.cycles);
    return 'Cycle $completed of ${program.cycles}';
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _voicePromptService.dispose();
    super.dispose();
  }
}
