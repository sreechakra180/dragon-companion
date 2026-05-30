import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/services/evolution_manager_service.dart';
import '../providers/dragon_state_updater.dart';

class DragonEvolutionView extends ConsumerWidget {
  const DragonEvolutionView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the reactive dragon state
    final dragon = ref.watch(dragonStateProvider);
    final assetPath = EvolutionManagerService.getAssetPathForStage(dragon.stage);

    return AnimatedSwitcher(
      duration: const Duration(seconds: 1),
      switchInCurve: Curves.easeOutBack,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (Widget child, Animation<double> animation) {
        // Dramatic scale and fade transition on evolution
        return ScaleTransition(
          scale: animation,
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      child: Image.asset(
        assetPath,
        // The ValueKey ensures AnimatedSwitcher treats stages as distinct widgets to trigger the animation.
        key: ValueKey<int>(dragon.stage),
        width: 250,
        height: 250,
        fit: BoxFit.contain,
        // Provide a robust fallback if image files aren't created in the filesystem yet during scaffolding.
        errorBuilder: (context, error, stackTrace) {
          return Container(
            key: ValueKey<int>(dragon.stage),
            width: 250,
            height: 250,
            decoration: const BoxDecoration(
              color: Colors.black45,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                  const SizedBox(height: 8),
                  Text(
                    'Stage ${dragon.stage}\n(Missing Asset)',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
