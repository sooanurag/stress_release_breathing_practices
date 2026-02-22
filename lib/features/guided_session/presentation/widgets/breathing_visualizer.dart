import 'package:flutter/material.dart';

import '../../../breathing_programs/domain/entities/breathing_program.dart';

class BreathingVisualizer extends StatelessWidget {
  const BreathingVisualizer({
    super.key,
    required this.phase,
    required this.phaseProgress,
    required this.visualScale,
  });

  final BreathingPhase? phase;
  final double phaseProgress;
  final double visualScale;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final phaseLabel = phase?.displayLabel ?? 'Ready';
    final progressLabel = '${(phaseProgress * 100).round()}%';

    return SizedBox(
      height: 260,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: <Color>[
                  colorScheme.primaryContainer.withValues(alpha: 0.18),
                  colorScheme.primary.withValues(alpha: 0.06),
                ],
              ),
            ),
          ),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.42, end: visualScale),
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              final size = 48 + (140 * value);
              return Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[colorScheme.primary, colorScheme.secondary],
                  ),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.25),
                      blurRadius: 28,
                      spreadRadius: 4,
                    ),
                  ],
                ),
              );
            },
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                phaseLabel,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                progressLabel,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
