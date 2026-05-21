import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class AnimalSelectScreen extends StatelessWidget {
  const AnimalSelectScreen({super.key});

  static const _species = [
    ('pig', Icons.pest_control_rodent, 'หมู', 'Pig'),
    ('cow', Icons.grass, 'วัว', 'Cow'),
    ('horse', Icons.directions_walk, 'ม้า', 'Horse'),
    ('dog', Icons.pets, 'สุนัข', 'Dog'),
    ('cat', Icons.catching_pokemon, 'แมว', 'Cat'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Select Species'),
        backgroundColor: AppColors.headerBg,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'Choose the type of animal to record',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: _species.map((s) {
                  return _SpeciesCard(
                    key: ValueKey(s.$1),
                    speciesId: s.$1,
                    icon: s.$2,
                    labelTh: s.$3,
                    labelEn: s.$4,
                    onTap: () => context.pushNamed(
                      'animal-list',
                      extra: <String, dynamic>{
                        'species': s.$1,
                        'selectMode': true,
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpeciesCard extends StatelessWidget {
  const _SpeciesCard({
    super.key,
    required this.speciesId,
    required this.icon,
    required this.labelTh,
    required this.labelEn,
    required this.onTap,
  });

  final String speciesId;
  final IconData icon;
  final String labelTh;
  final String labelEn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: AppColors.surface,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 52, color: AppColors.primary),
            const SizedBox(height: 8),
            Text(
              labelTh,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              labelEn,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
