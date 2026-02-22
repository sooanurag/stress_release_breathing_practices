enum BreathingProgramCategory { stressRelease, improveFocus }

extension BreathingProgramCategoryX on BreathingProgramCategory {
  String get title {
    switch (this) {
      case BreathingProgramCategory.stressRelease:
        return 'Stress Release';
      case BreathingProgramCategory.improveFocus:
        return 'Improve Focus';
    }
  }

  String get description {
    switch (this) {
      case BreathingProgramCategory.stressRelease:
        return 'Calming routines designed to downshift stress response.';
      case BreathingProgramCategory.improveFocus:
        return 'Steady breathing routines that support attention and regulation.';
    }
  }
}

enum BreathingPhaseType { inhale, hold, exhale }

extension BreathingPhaseTypeX on BreathingPhaseType {
  String get label {
    switch (this) {
      case BreathingPhaseType.inhale:
        return 'Inhale';
      case BreathingPhaseType.hold:
        return 'Hold';
      case BreathingPhaseType.exhale:
        return 'Exhale';
    }
  }
}

class BreathingPhase {
  const BreathingPhase({
    required this.type,
    required this.seconds,
    String? label,
    String? voicePrompt,
  }) : label = label ?? '',
       voicePrompt = voicePrompt ?? '';

  final BreathingPhaseType type;
  final int seconds;
  final String label;
  final String voicePrompt;

  String get displayLabel => label.isEmpty ? type.label : label;
  String get prompt => voicePrompt.isEmpty ? displayLabel : voicePrompt;
}

enum EvidenceStrength { strong, moderate, emerging }

extension EvidenceStrengthX on EvidenceStrength {
  String get label {
    switch (this) {
      case EvidenceStrength.strong:
        return 'Strong';
      case EvidenceStrength.moderate:
        return 'Moderate';
      case EvidenceStrength.emerging:
        return 'Emerging';
    }
  }
}

class EvidenceReference {
  const EvidenceReference({
    required this.title,
    required this.url,
    required this.summary,
  });

  final String title;
  final String url;
  final String summary;
}

class BreathingProgram {
  const BreathingProgram({
    required this.id,
    required this.category,
    required this.name,
    required this.shortDescription,
    required this.phases,
    required this.cycles,
    required this.evidenceStrength,
    required this.evidenceSummary,
    required this.evidenceReferences,
    this.cautionNote,
  });

  final String id;
  final BreathingProgramCategory category;
  final String name;
  final String shortDescription;
  final List<BreathingPhase> phases;
  final int cycles;
  final EvidenceStrength evidenceStrength;
  final String evidenceSummary;
  final List<EvidenceReference> evidenceReferences;
  final String? cautionNote;

  Duration get cycleDuration => Duration(
    seconds: phases.fold<int>(0, (sum, phase) => sum + phase.seconds),
  );

  Duration get totalDuration => cycleDuration * cycles;

  String get cadenceLabel => phases
      .map((phase) => '${phase.displayLabel} ${phase.seconds}s')
      .join(' • ');

  String get totalDurationLabel {
    final totalSeconds = totalDuration.inSeconds;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    if (minutes == 0) {
      return '${seconds}s';
    }
    if (seconds == 0) {
      return '${minutes}m';
    }
    return '${minutes}m ${seconds}s';
  }
}
