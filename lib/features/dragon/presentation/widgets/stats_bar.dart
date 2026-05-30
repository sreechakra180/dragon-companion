import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/dragon_state_updater.dart';
import '../../domain/services/level_calculator.dart';

class StatsBar extends ConsumerWidget {
  const StatsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dragon = ref.watch(dragonStateProvider);
    
    // Calculate progress to next level
    // Next level happens when calculation of total xp bumps the level up
    // level = floor(sqrt(xp / 100)) + 1
    // Therefore, xp required for current level L: xp_min = 100 * (L - 1)^2
    // xp required for next level L+1: xp_max = 100 * L^2
    
    final currentLevel = dragon.level;
    final xpForCurrentLevel = 100 * pow(currentLevel - 1, 2).toInt();
    final xpForNextLevel = 100 * pow(currentLevel, 2).toInt();
    
    final xpProgressInCurrentLevel = dragon.currentXp - xpForCurrentLevel;
    final totalXpNeededForNextLevel = xpForNextLevel - xpForCurrentLevel;
    
    double progress = totalXpNeededForNextLevel == 0 
        ? 1.0 
        : (xpProgressInCurrentLevel / totalXpNeededForNextLevel).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(0.8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Level $currentLevel',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Text(
                'Stage ${dragon.stage}',
                style: const TextStyle(fontSize: 14, color: Colors.amber),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: Colors.grey.shade800,
              color: Colors.greenAccent,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${dragon.currentXp} / $xpForNextLevel XP',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
