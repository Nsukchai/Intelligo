import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/animal_entity.dart';
import '../../domain/entities/session_entity.dart';

class SessionCard extends StatelessWidget {
  const SessionCard({
    super.key,
    required this.session,
    this.animal,
    required this.onTap,
    required this.onDelete,
  });

  final SessionEntity session;
  final AnimalEntity? animal;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  static final _dateFmt = DateFormat('dd MMM yyyy  HH:mm');

  static const Map<String, IconData> _speciesIcons = {
    'pig': Icons.pest_control_rodent,
    'cow': Icons.grass,
    'horse': Icons.directions_walk,
    'dog': Icons.pets,
    'cat': Icons.catching_pokemon,
  };

  @override
  Widget build(BuildContext context) {
    final species = animal?.species ?? 'pig';
    final tagId = animal?.tagId ?? '—';
    final name = animal?.name;

    return Dismissible(
      key: ValueKey(session.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
      ),
      confirmDismiss: (_) async {
        return await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Delete Session'),
            content: Text('Delete session for $tagId?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child:
                    const Text('Delete', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) => onDelete(),
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _buildThumbnail(session.irImagePath),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _speciesIcons[species] ??
                                Icons.pest_control_rodent,
                            size: 16,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            tagId,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          if (name != null) ...[
                            const SizedBox(width: 6),
                            Text(
                              name,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _dateFmt.format(session.capturedAt.toLocal()),
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      _buildRegionChips(),
                    ],
                  ),
                ),
                _buildStatusBadge(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThumbnail(String path) {
    final file = File(path);
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        width: 60,
        height: 60,
        child: file.existsSync()
            ? Image.file(file, fit: BoxFit.cover)
            : Container(
                color: Colors.black87,
                child: const Icon(Icons.thermostat,
                    size: 28, color: Colors.white38),
              ),
      ),
    );
  }

  Widget _buildRegionChips() {
    final count = session.readings.length;
    if (count == 0) return const SizedBox.shrink();
    return Text(
      '$count region${count > 1 ? 's' : ''} painted',
      style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
    );
  }

  Widget _buildStatusBadge() {
    final isDraft = session.status == 'draft';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isDraft
            ? Colors.orange.shade50
            : Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDraft ? Colors.orange.shade200 : Colors.green.shade200,
        ),
      ),
      child: Text(
        isDraft ? 'Draft' : 'Done',
        style: TextStyle(
          fontSize: 11,
          color: isDraft ? Colors.orange.shade700 : Colors.green.shade700,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
