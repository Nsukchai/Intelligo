import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/database_providers.dart';
import '../../providers/session_providers.dart';
import '../../widgets/session_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionsAsync = ref.watch(recentSessionsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('INTELLIGO'),
        backgroundColor: AppColors.headerBg,
        actions: [
          IconButton(
            icon: const Icon(Icons.pets),
            tooltip: 'Animals',
            onPressed: () => context.pushNamed('animal-list',
                extra: <String, dynamic>{'species': 'all'}),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Recent Sessions',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: sessionsAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e')),
                data: (sessions) => sessions.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        itemCount: sessions.length,
                        itemBuilder: (context, i) {
                          final sw = sessions[i];
                          return SessionCard(
                            session: sw.session,
                            animal: sw.animal,
                            onTap: () => context.pushNamed(
                              'paint-editor',
                              extra: {
                                'animalId': sw.session.animalId,
                                'species': sw.animal?.species ?? 'pig',
                                'imagePath': sw.session.irImagePath,
                                'sessionId': sw.session.id,
                              },
                            ),
                            onDelete: () async {
                              await ref
                                  .read(sessionRepositoryProvider)
                                  .delete(sw.session.id);
                              ref.invalidate(recentSessionsProvider);
                            },
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.pushNamed('animal-select'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Reading'),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.camera_enhance_outlined,
              size: 64, color: AppColors.textSecondary),
          SizedBox(height: 12),
          Text('No sessions yet',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 15)),
          SizedBox(height: 6),
          Text('Tap + to add your first reading',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }
}
