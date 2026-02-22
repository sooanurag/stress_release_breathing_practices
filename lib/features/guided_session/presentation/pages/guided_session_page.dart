import 'package:flutter/material.dart';

import '../../../breathing_programs/domain/entities/breathing_program.dart';
import '../../domain/entities/guided_session_state.dart';
import '../controllers/guided_session_controller.dart';
import '../widgets/breathing_visualizer.dart';

class GuidedSessionPage extends StatefulWidget {
  const GuidedSessionPage({super.key, required this.program});

  final BreathingProgram program;

  @override
  State<GuidedSessionPage> createState() => _GuidedSessionPageState();
}

class _GuidedSessionPageState extends State<GuidedSessionPage> {
  late final GuidedSessionController _controller;

  @override
  void initState() {
    super.initState();
    _controller = GuidedSessionController(program: widget.program);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final state = _controller.state;
        final phase = state.currentPhase;

        return Scaffold(
          appBar: AppBar(title: Text(widget.program.name)),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              _ProgramSummaryCard(program: widget.program),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text(
                        _statusLabel(state.status),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        phase == null
                            ? 'Tap Start to begin.'
                            : phase.displayLabel,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Remaining: ${state.currentPhaseRemainingSeconds}s • ${_controller.cycleLabel}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      BreathingVisualizer(
                        phase: phase,
                        phaseProgress: state.phaseProgress,
                        visualScale: _controller.visualScale,
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(value: state.totalProgress),
                      const SizedBox(height: 6),
                      Text(
                        state.sessionProgressLabel,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Voice prompts'),
                        subtitle: const Text(
                          'On-device TTS (free, offline-capable on supported devices)',
                        ),
                        value: state.voicePromptsEnabled,
                        onChanged: (value) =>
                            _controller.toggleVoicePrompts(value),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _buildControls(state),
                      ),
                    ],
                  ),
                ),
              ),
              if (widget.program.cautionNote != null) ...<Widget>[
                const SizedBox(height: 12),
                Card(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(widget.program.cautionNote!),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildControls(GuidedSessionState state) {
    final status = state.status;
    final canStart =
        status == GuidedSessionStatus.ready ||
        status == GuidedSessionStatus.stopped;
    final canPause = status == GuidedSessionStatus.running;
    final canResume = status == GuidedSessionStatus.paused;
    final canStop =
        status == GuidedSessionStatus.running ||
        status == GuidedSessionStatus.paused;
    final canRestart =
        status == GuidedSessionStatus.completed ||
        status == GuidedSessionStatus.stopped;

    return <Widget>[
      FilledButton.icon(
        onPressed: canStart ? _controller.start : null,
        icon: const Icon(Icons.play_arrow),
        label: const Text('Start'),
      ),
      FilledButton.tonalIcon(
        onPressed: canPause ? _controller.pause : null,
        icon: const Icon(Icons.pause),
        label: const Text('Pause'),
      ),
      FilledButton.tonalIcon(
        onPressed: canResume ? _controller.resume : null,
        icon: const Icon(Icons.play_circle),
        label: const Text('Resume'),
      ),
      OutlinedButton.icon(
        onPressed: canStop ? _controller.stop : null,
        icon: const Icon(Icons.stop),
        label: const Text('Stop'),
      ),
      OutlinedButton.icon(
        onPressed: canRestart ? _controller.restart : null,
        icon: const Icon(Icons.replay),
        label: const Text('Restart'),
      ),
    ];
  }

  String _statusLabel(GuidedSessionStatus status) {
    switch (status) {
      case GuidedSessionStatus.ready:
        return 'Ready';
      case GuidedSessionStatus.running:
        return 'In session';
      case GuidedSessionStatus.paused:
        return 'Paused';
      case GuidedSessionStatus.completed:
        return 'Completed';
      case GuidedSessionStatus.stopped:
        return 'Stopped';
    }
  }
}

class _ProgramSummaryCard extends StatelessWidget {
  const _ProgramSummaryCard({required this.program});

  final BreathingProgram program;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(program.shortDescription, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            Text('Cadence: ${program.cadenceLabel}'),
            Text('Session length: ${program.totalDurationLabel}'),
            Text('Evidence level: ${program.evidenceStrength.label}'),
          ],
        ),
      ),
    );
  }
}
