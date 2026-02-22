import 'package:flutter/material.dart';

import '../../../../app/router/app_router.dart';
import '../../../breathing_programs/domain/entities/breathing_program.dart';
import '../controllers/home_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HomeController()..loadPrograms();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: BreathingProgramCategory.values.length,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Breathing Practices'),
              bottom: TabBar(
                tabs: BreathingProgramCategory.values
                    .map((category) => Tab(text: category.title))
                    .toList(growable: false),
              ),
            ),
            body: Column(
              children: <Widget>[
                const _EvidenceBanner(),
                Expanded(child: _buildBody(context)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_controller.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(_controller.errorMessage!),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _controller.loadPrograms,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return TabBarView(
      children: BreathingProgramCategory.values
          .map(
            (category) => _ProgramsList(
              category: category,
              programs: _controller.programsByCategory(category),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _EvidenceBanner extends StatelessWidget {
  const _EvidenceBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Evidence-based presets with scientific references. This app supports self-guided practice and is not a medical device.',
        style: theme.textTheme.bodyMedium,
      ),
    );
  }
}

class _ProgramsList extends StatelessWidget {
  const _ProgramsList({required this.category, required this.programs});

  final BreathingProgramCategory category;
  final List<BreathingProgram> programs;

  @override
  Widget build(BuildContext context) {
    if (programs.isEmpty) {
      return Center(
        child: Text('No programs available for ${category.title}.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      itemCount: programs.length,
      itemBuilder: (context, index) => _ProgramCard(program: programs[index]),
    );
  }
}

class _ProgramCard extends StatelessWidget {
  const _ProgramCard({required this.program});

  final BreathingProgram program;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    program.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                _EvidenceChip(level: program.evidenceStrength),
              ],
            ),
            const SizedBox(height: 6),
            Text(program.shortDescription),
            const SizedBox(height: 8),
            Text(
              program.cadenceLabel,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Session: ${program.totalDurationLabel} • ${program.cycles} cycles',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                FilledButton.icon(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushNamed(AppRouter.guidedSession, arguments: program);
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Start Session'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _showEvidenceSheet(context),
                  icon: const Icon(Icons.science_outlined),
                  label: const Text('Evidence'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showEvidenceSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '${program.name} • ${program.evidenceStrength.label} evidence',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(program.evidenceSummary),
                const SizedBox(height: 12),
                ...program.evidenceReferences.map(
                  (reference) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          reference.title,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 2),
                        Text(reference.summary),
                        const SizedBox(height: 4),
                        SelectableText(
                          reference.url,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                if (program.cautionNote != null)
                  Text(
                    'Caution: ${program.cautionNote!}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EvidenceChip extends StatelessWidget {
  const _EvidenceChip({required this.level});

  final EvidenceStrength level;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = switch (level) {
      EvidenceStrength.strong => Colors.green,
      EvidenceStrength.moderate => Colors.orange,
      EvidenceStrength.emerging => Colors.blueGrey,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.science_outlined,
            size: 14,
            color: theme.colorScheme.onSurface,
          ),
          const SizedBox(width: 4),
          Text(level.label, style: theme.textTheme.labelMedium),
        ],
      ),
    );
  }
}
