import '../../domain/entities/breathing_program.dart';

class BreathingProgramModel {
  const BreathingProgramModel({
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

  BreathingProgram toEntity() {
    return BreathingProgram(
      id: id,
      category: category,
      name: name,
      shortDescription: shortDescription,
      phases: phases,
      cycles: cycles,
      evidenceStrength: evidenceStrength,
      evidenceSummary: evidenceSummary,
      evidenceReferences: evidenceReferences,
      cautionNote: cautionNote,
    );
  }
}
