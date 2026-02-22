import '../../domain/entities/breathing_program.dart';
import '../models/breathing_program_model.dart';

abstract class LocalBreathingProgramsDataSource {
  List<BreathingProgramModel> getPrograms();
}

class LocalBreathingProgramsDataSourceImpl
    implements LocalBreathingProgramsDataSource {
  const LocalBreathingProgramsDataSourceImpl();

  @override
  List<BreathingProgramModel> getPrograms() {
    return const <BreathingProgramModel>[
      BreathingProgramModel(
        id: 'physiological_sigh_2_1_6',
        category: BreathingProgramCategory.stressRelease,
        name: 'Physiological Sigh',
        shortDescription:
            'Two-step inhale followed by a long exhale. Strong evidence for rapid stress reduction.',
        phases: <BreathingPhase>[
          BreathingPhase(
            type: BreathingPhaseType.inhale,
            seconds: 2,
            label: 'Inhale',
            voicePrompt: 'Inhale',
          ),
          BreathingPhase(
            type: BreathingPhaseType.inhale,
            seconds: 1,
            label: 'Top-up inhale',
            voicePrompt: 'Inhale again',
          ),
          BreathingPhase(
            type: BreathingPhaseType.exhale,
            seconds: 6,
            label: 'Long exhale',
            voicePrompt: 'Long exhale',
          ),
        ],
        cycles: 10,
        evidenceStrength: EvidenceStrength.strong,
        evidenceSummary:
            'Randomized evidence suggests cyclic sighing can reduce negative affect and resting respiratory rate over repeated practice.',
        evidenceReferences: <EvidenceReference>[
          EvidenceReference(
            title:
                'Balban et al. (2023) Brief structured respiration practices enhance mood and reduce physiological arousal',
            url: 'https://pubmed.ncbi.nlm.nih.gov/36630953/',
            summary:
                'Randomized trial comparing breath practices with mindfulness; cyclic sighing showed strong improvement in mood metrics.',
          ),
          EvidenceReference(
            title:
                'Russo et al. (2017) Physiological mechanisms of slow breathing',
            url:
                'https://www.frontiersin.org/articles/10.3389/fnhum.2017.00353/full',
            summary:
                'Mechanistic review describing autonomic and cardiorespiratory regulation pathways relevant to paced breathing.',
          ),
        ],
        cautionNote:
            'Stop if you feel dizzy or uncomfortable. Resume normal breathing.',
      ),
      BreathingProgramModel(
        id: 'extended_exhale_4_4_6',
        category: BreathingProgramCategory.stressRelease,
        name: 'Extended Exhale 4-4-6',
        shortDescription:
            'Classic calming cadence with a longer exhale to support downregulation.',
        phases: <BreathingPhase>[
          BreathingPhase(type: BreathingPhaseType.inhale, seconds: 4),
          BreathingPhase(type: BreathingPhaseType.hold, seconds: 4),
          BreathingPhase(type: BreathingPhaseType.exhale, seconds: 6),
        ],
        cycles: 10,
        evidenceStrength: EvidenceStrength.moderate,
        evidenceSummary:
            'Slow breathing around 4.5-6 breaths/min is associated with improved autonomic balance and reduced stress markers; exact ratios vary by study.',
        evidenceReferences: <EvidenceReference>[
          EvidenceReference(
            title:
                'Russo et al. (2017) The physiological effects of slow breathing in the healthy human',
            url:
                'https://www.frontiersin.org/articles/10.3389/fnhum.2017.00353/full',
            summary:
                'Review of mechanisms and physiological outcomes from slow-paced breathing.',
          ),
          EvidenceReference(
            title:
                'Zaccaro et al. (2018) How breath-control can change your life: systematic review on psychophysiological correlates of slow breathing',
            url: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC6137615/',
            summary:
                'Systematic review linking slow breathing with autonomic, emotional, and cognitive effects.',
          ),
        ],
      ),
      BreathingProgramModel(
        id: 'coherent_breathing_5_5',
        category: BreathingProgramCategory.improveFocus,
        name: 'Coherent Breathing 5-5',
        shortDescription:
            'Even paced breathing at ~6 breaths/min to support calm attention and steadiness.',
        phases: <BreathingPhase>[
          BreathingPhase(type: BreathingPhaseType.inhale, seconds: 5),
          BreathingPhase(type: BreathingPhaseType.exhale, seconds: 5),
        ],
        cycles: 18,
        evidenceStrength: EvidenceStrength.moderate,
        evidenceSummary:
            'Slow, regular breathing is associated with improved vagal regulation and may support attention/executive performance in some studies.',
        evidenceReferences: <EvidenceReference>[
          EvidenceReference(
            title:
                'Zaccaro et al. (2018) Systematic review on slow breathing psychophysiology',
            url: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC6137615/',
            summary:
                'Review reports links between slow breathing, autonomic balance, and cognitive/emotional outcomes.',
          ),
          EvidenceReference(
            title:
                'Laborde et al. (2022) Review on slow-paced breathing and cognition/emotion',
            url: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC9873947/',
            summary:
                'Review discusses mechanisms and evidence for emotion regulation and cognitive performance support.',
          ),
        ],
      ),
      BreathingProgramModel(
        id: 'focus_resonant_4_2_6',
        category: BreathingProgramCategory.improveFocus,
        name: 'Resonant Focus 4-2-6',
        shortDescription:
            'Gentle paced breathing with a brief hold and longer exhale for focused calm.',
        phases: <BreathingPhase>[
          BreathingPhase(type: BreathingPhaseType.inhale, seconds: 4),
          BreathingPhase(type: BreathingPhaseType.hold, seconds: 2),
          BreathingPhase(type: BreathingPhaseType.exhale, seconds: 6),
        ],
        cycles: 15,
        evidenceStrength: EvidenceStrength.emerging,
        evidenceSummary:
            'Built from slow-breathing evidence and clinical pacing ranges. Direct evidence for this exact cadence is limited; benefits are inferred from broader paced-breathing research.',
        evidenceReferences: <EvidenceReference>[
          EvidenceReference(
            title:
                'Russo et al. (2017) Review of physiological effects of slow breathing',
            url:
                'https://www.frontiersin.org/articles/10.3389/fnhum.2017.00353/full',
            summary:
                'Mechanistic review supporting slow breathing for autonomic regulation and cardiorespiratory coordination.',
          ),
          EvidenceReference(
            title:
                'Laborde et al. (2022) Review on slow-paced breathing and psychophysiological outcomes',
            url: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC9873947/',
            summary:
                'Summarizes evidence and implementation considerations for paced breathing in emotion and cognition contexts.',
          ),
        ],
        cautionNote:
            'If holding the breath feels uncomfortable, switch to Coherent Breathing 5-5.',
      ),
    ];
  }
}
