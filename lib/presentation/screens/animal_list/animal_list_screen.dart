import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/animal_entity.dart';
import '../../providers/database_providers.dart';
import '../../providers/session_providers.dart';

class AnimalListScreen extends ConsumerWidget {
  const AnimalListScreen({super.key, required this.species, this.selectMode = false});

  /// 'all' = management mode, specific species = selection mode
  final String species;

  /// true = picking an animal to start a new session
  final bool selectMode;

  static const Map<String, IconData> _icons = {
    'pig': Icons.pest_control_rodent,
    'cow': Icons.grass,
    'horse': Icons.directions_walk,
    'dog': Icons.pets,
    'cat': Icons.catching_pokemon,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAll = species == 'all';
    final animalsAsync = isAll
        ? ref.watch(allAnimalsProvider)
        : ref.watch(animalsBySpeciesProvider(species));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(isAll ? 'Animals' : 'Select Animal'),
        backgroundColor: AppColors.headerBg,
      ),
      body: animalsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (animals) => animals.isEmpty
            ? _buildEmptyState(context, species)
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: animals.length,
                itemBuilder: (context, i) => _AnimalTile(
                  animal: animals[i],
                  icon: _icons[animals[i].species] ?? Icons.pets,
                  selectMode: selectMode,
                  onSelect: () => _onSelect(context, ref, animals[i]),
                  onDelete: isAll
                      ? () => _onDelete(context, ref, animals[i])
                      : null,
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(
          'animal-form',
          extra: <String, dynamic>{
            'animalId': null,
            'species': isAll ? 'pig' : species,
            'selectMode': selectMode,
          },
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _onSelect(BuildContext context, WidgetRef ref, AnimalEntity animal) {
    if (selectMode) {
      context.pushNamed(
        'image-upload',
        extra: <String, dynamic>{
          'animalId': animal.id,
          'species': animal.species,
          'tagId': animal.tagId,
        },
      );
    } else {
      context.pushNamed(
        'animal-form',
        extra: <String, dynamic>{
          'animalId': animal.id,
          'species': animal.species,
          'selectMode': false,
        },
      );
    }
  }

  Future<void> _onDelete(
      BuildContext context, WidgetRef ref, AnimalEntity animal) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Animal'),
        content: Text('Delete ${animal.tagId}? All sessions will be removed.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete',
                  style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (confirm == true) {
      await ref.read(animalRepositoryProvider).delete(animal.id);
      ref.invalidate(allAnimalsProvider);
      ref.invalidate(recentSessionsProvider);
    }
  }

  Widget _buildEmptyState(BuildContext context, String sp) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icons[sp] ?? Icons.pets, size: 64, color: AppColors.textSecondary),
          const SizedBox(height: 12),
          Text('No ${sp == 'all' ? 'animals' : '${sp}s'} yet',
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 15)),
          const SizedBox(height: 6),
          const Text('Tap + to add one',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }
}

class _AnimalTile extends StatelessWidget {
  const _AnimalTile({
    required this.animal,
    required this.icon,
    required this.selectMode,
    required this.onSelect,
    this.onDelete,
  });

  final AnimalEntity animal;
  final IconData icon;
  final bool selectMode;
  final VoidCallback onSelect;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withValues(alpha: 0.12),
          child: Icon(icon, color: AppColors.primary, size: 22),
        ),
        title: Text(
          animal.tagId,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          [
            if (animal.name != null) animal.name!,
            animal.species,
            animal.sex,
          ].join(' · '),
          style: const TextStyle(fontSize: 12),
        ),
        trailing: selectMode
            ? const Icon(Icons.chevron_right, color: AppColors.primary)
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    onPressed: onSelect,
                    color: AppColors.textSecondary,
                  ),
                  if (onDelete != null)
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20),
                      onPressed: onDelete,
                      color: Colors.red.shade300,
                    ),
                ],
              ),
        onTap: onSelect,
      ),
    );
  }
}
