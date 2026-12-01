import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../sparky_progress/presentation/sparky_progress_bloc.dart';
import '../../../sparky_progress/presentation/sparky_progress_event.dart';
import '../../../sparky_progress/presentation/sparky_progress_state.dart';
import '../../domain/entities/mascot_accessory_entity.dart';
import '../mascot_wardrobe_bloc.dart';
import '../mascot_wardrobe_event.dart';
import '../mascot_wardrobe_state.dart';

class MascotWardrobeScreen extends StatefulWidget {
  const MascotWardrobeScreen({super.key});

  @override
  State<MascotWardrobeScreen> createState() => _MascotWardrobeScreenState();
}

class _MascotWardrobeScreenState extends State<MascotWardrobeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<MascotWardrobeBloc>().add(const LoadWardrobeEvent());
    try {
      context.read<SparkyProgressBloc>().add(const LoadSparkyProgressEvent());
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('🦊 Гардероб Спарки', '🦊 Sparky Wardrobe')),
          actions: [
            const ImmersionModeToggleButton(),
            const SizedBox(width: 6),
            BlocBuilder<SparkyProgressBloc, SparkyProgressState>(
              builder: (context, sparkyState) {
                final xp = sparkyState is SparkyProgressLoaded
                    ? sparkyState.bundle.stats.xp
                    : 0;
                return Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Chip(
                    avatar: const Icon(Icons.bolt, color: Colors.amber, size: 18),
                    label: Text(
                      '$xp XP',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        body: BlocConsumer<MascotWardrobeBloc, MascotWardrobeState>(
          listener: (context, state) {
            if (state is MascotWardrobeLoaded && state.feedbackMessage != null) {
              if (!state.isErrorFeedback) {
                try {
                  context.read<SparkyProgressBloc>().add(const LoadSparkyProgressEvent());
                } catch (_) {}
              }
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(state.feedbackMessage!),
                    backgroundColor: state.isErrorFeedback
                        ? AppTheme.errorColor
                        : AppTheme.successColor,
                  ),
                );
            }
          },
          builder: (context, state) {
            return switch (state) {
              MascotWardrobeInitial() || MascotWardrobeLoading() =>
                const Center(child: CircularProgressIndicator()),
              MascotWardrobeErrorState(message: final m) => Center(child: Text('${tr('Ошибка', 'Error')}: $m')),
              MascotWardrobeLoaded() => _buildWardrobeBody(context, state, tr),
            };
          },
        ),
      ),
    );
  }

  Widget _buildWardrobeBody(
    BuildContext context,
    MascotWardrobeLoaded state,
    String Function(String, String) tr,
  ) {
    final equipped = state.equippedItem;
    final sparkyState = context.watch<SparkyProgressBloc>().state;
    final currentXp =
        sparkyState is SparkyProgressLoaded ? sparkyState.bundle.stats.xp : 180;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFEEF2FF), Color(0xFFE0E7FF)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF8A00), Color(0xFFE52E71)],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFF8A00).withValues(alpha: 0.35),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text('🦊', style: TextStyle(fontSize: 60)),
                        ),
                      ),
                      if (equipped != null)
                        Positioned(
                          top: 0,
                          right: 8,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Text(equipped.emoji, style: const TextStyle(fontSize: 24)),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    tr('Лисёнок Спарки', 'Sparky the Fox'),
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    equipped != null
                        ? '${tr('Надето', 'Equipped')}: ${equipped.name} ${equipped.emoji}'
                        : tr('Без аксессуаров', 'No accessory equipped'),
                    style: const TextStyle(fontSize: 13, color: AppTheme.primaryColor, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${tr('Доступный баланс', 'Available XP')}: $currentXp XP',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF475569),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            tr(
              'Аксессуары за XP (сохраняются в Drift):',
              'XP Accessories Shop (Saved in Drift):',
            ),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.accessories.length,
            itemBuilder: (context, index) {
              final acc = state.accessories[index];
              return _buildAccessoryTile(context, acc, currentXp, tr);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAccessoryTile(
    BuildContext context,
    MascotAccessoryEntity item,
    int currentXp,
    String Function(String, String) tr,
  ) {
    final canAfford = currentXp >= item.costXp;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: item.isEquipped ? AppTheme.primaryColor : Colors.grey.shade200,
          width: item.isEquipped ? 2 : 1,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(item.emoji, style: const TextStyle(fontSize: 26)),
          ),
        ),
        title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(item.description, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
        trailing: item.isUnlocked
            ? ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: item.isEquipped ? Colors.grey.shade200 : AppTheme.primaryColor,
                  foregroundColor: item.isEquipped ? Colors.grey.shade800 : Colors.white,
                  elevation: item.isEquipped ? 0 : 2,
                ),
                onPressed: () {
                  context.read<MascotWardrobeBloc>().add(EquipAccessoryEvent(item.id));
                },
                child: Text(item.isEquipped ? tr('Снять', 'Remove') : tr('Надеть', 'Equip')),
              )
            : OutlinedButton.icon(
                icon: Icon(
                  canAfford ? Icons.lock_open : Icons.lock_outline,
                  size: 16,
                  color: canAfford ? AppTheme.primaryColor : Colors.grey,
                ),
                label: Text('${item.costXp} XP'),
                onPressed: () {
                  context.read<MascotWardrobeBloc>().add(UnlockAccessoryEvent(item.id));
                },
              ),
      ),
    );
  }
}
