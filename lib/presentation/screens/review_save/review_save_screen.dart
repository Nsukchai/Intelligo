import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/animal_entity.dart';
import '../../../domain/entities/region_reading_entity.dart';
import '../../providers/database_providers.dart';
import '../../providers/service_providers.dart';
import '../../providers/session_providers.dart';
import 'review_save_args.dart';

class ReviewSaveScreen extends ConsumerStatefulWidget {
  const ReviewSaveScreen({super.key, required this.args});
  final ReviewSaveArgs args;

  @override
  ConsumerState<ReviewSaveScreen> createState() => _ReviewSaveScreenState();
}

class _ReviewSaveScreenState extends ConsumerState<ReviewSaveScreen> {
  final _notesCtrl = TextEditingController();
  final _ambientCtrl = TextEditingController();

  AnimalEntity? _animal;
  bool _loading = true;
  bool _saving = false;
  String? _savedSessionId;

  static final _dateFmt = DateFormat('yyyy-MM-dd HH:mm');

  @override
  void initState() {
    super.initState();
    _loadAnimal();
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    _ambientCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadAnimal() async {
    final a = await ref.read(animalRepositoryProvider).getById(widget.args.animalId);
    if (!mounted) return;
    setState(() {
      _animal = a;
      _loading = false;
    });
  }

  // ── sorted region readings for display ─────────────────────────────────

  List<MapEntry<String, Color>> get _sortedRegions {
    final order = AppConstants.pigRegions;
    return widget.args.regionColors.entries.toList()
      ..sort((a, b) => order.indexOf(a.key).compareTo(order.indexOf(b.key)));
  }

  // ── save ──────────────────────────────────────────────────────────────────

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      final double? ambient = double.tryParse(_ambientCtrl.text.trim());
      final sid = await ref.read(saveSessionServiceProvider).save(
            widget.args,
            notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
            ambientTemp: ambient,
          );
      // Invalidate providers so home screen refreshes
      ref.invalidate(recentSessionsProvider);
      ref.invalidate(allSessionsProvider);
      if (!mounted) return;
      setState(() => _savedSessionId = sid);
    } catch (e) {
      if (!mounted) return;
      _showError('Save failed: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  // ── export ────────────────────────────────────────────────────────────────

  Future<void> _exportCsv() async {
    if (_savedSessionId == null || _animal == null) return;
    setState(() => _saving = true);
    try {
      final readings = _buildReadings(_savedSessionId!);
      final result = await ref.read(exportServiceProvider).exportCsv(
            sessionId: _savedSessionId!,
            readings: readings,
            animal: _animal!,
            capturedAt: widget.args.capturedAt,
          );
      if (!mounted) return;
      await _showExportDone(result.path, 'CSV');
    } catch (e) {
      if (!mounted) return;
      _showError('CSV export failed: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _exportPdf() async {
    if (_savedSessionId == null || _animal == null) return;
    setState(() => _saving = true);
    try {
      final readings = _buildReadings(_savedSessionId!);
      final result = await ref.read(exportServiceProvider).exportPdf(
            sessionId: _savedSessionId!,
            readings: readings,
            animal: _animal!,
            capturedAt: widget.args.capturedAt,
            irImagePath: widget.args.imagePath,
          );
      if (!mounted) return;
      await _showExportDone(result.path, 'PDF');
    } catch (e) {
      if (!mounted) return;
      _showError('PDF export failed: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  List<RegionReadingEntity> _buildReadings(String sessionId) {
    return widget.args.regionColors.entries.map((e) {
      final level = _colorToLevel(e.value);
      return RegionReadingEntity(
        id: '',
        sessionId: sessionId,
        regionName: e.key,
        tempLevel: level,
        fillColor: _colorToHex(e.value),
      );
    }).toList();
  }

  int _colorToLevel(Color c) {
    for (final entry in AppColors.tempPalette.entries) {
      if (entry.value == c) return entry.key;
    }
    return 0;
  }

  String _colorToHex(Color c) {
    final r = (c.r * 255).round().clamp(0, 255);
    final g = (c.g * 255).round().clamp(0, 255);
    final b = (c.b * 255).round().clamp(0, 255);
    return '#'
        '${r.toRadixString(16).padLeft(2, '0')}'
        '${g.toRadixString(16).padLeft(2, '0')}'
        '${b.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  Future<void> _showExportDone(String path, String type) async {
    final mimeType = type == 'PDF' ? 'application/pdf' : 'text/csv';
    final fileName = path.split(Platform.pathSeparator).last;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('$type Ready'),
        content: Text(fileName),
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.download),
            label: const Text('Save to Downloads'),
            onPressed: () async {
              Navigator.pop(ctx);
              await _saveToDownloads(path, fileName);
            },
          ),
          TextButton.icon(
            icon: const Icon(Icons.share),
            label: const Text('Share'),
            onPressed: () async {
              Navigator.pop(ctx);
              await Share.shareXFiles(
                [XFile(path, mimeType: mimeType)],
                subject: 'INTELLIGO $type Report',
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _saveToDownloads(String srcPath, String fileName) async {
    try {
      final downloadsDir = Directory('/storage/emulated/0/Download');
      if (!await downloadsDir.exists()) {
        await downloadsDir.create(recursive: true);
      }
      final dest = '${downloadsDir.path}/$fileName';
      await File(srcPath).copy(dest);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saved to Downloads/$fileName')),
      );
    } catch (e) {
      if (!mounted) return;
      _showError('Could not save to Downloads: $e');
    }
  }

  // ── build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Review & Save'),
        backgroundColor: AppColors.headerBg,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildAnimalCard(),
          const SizedBox(height: 10),
          _buildSessionCard(),
          const SizedBox(height: 10),
          _buildNotesCard(),
          const SizedBox(height: 10),
          _buildRegionsCard(),
          const SizedBox(height: 16),
          if (_savedSessionId == null) _buildSaveButton() else _buildPostSaveActions(),
          const SizedBox(height: 12),
          _buildBackButton(),
        ],
      ),
    );
  }

  // ── animal card ───────────────────────────────────────────────────────────

  Widget _buildAnimalCard() {
    final a = _animal;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.pets, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    a?.name ?? a?.tagId ?? '—',
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    [
                      if (a != null) 'Tag: ${a.tagId}',
                      if (a != null) a.species,
                      if (a != null) a.sex,
                    ].join(' · '),
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── session info card ──────────────────────────────────────────────────────

  Widget _buildSessionCard() {
    final hasImage =
        widget.args.imagePath != null && widget.args.imagePath!.isNotEmpty;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasImage) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.file(
                  File(widget.args.imagePath!),
                  width: 80,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow('Captured',
                      _dateFmt.format(widget.args.capturedAt)),
                  _infoRow('Template', 'pig_side'),
                  _infoRow('Regions painted',
                      '${widget.args.regionColors.length} / 17'),
                  if (widget.args.csvPath != null)
                    _infoRow('CSV', widget.args.csvPath!
                        .split(Platform.pathSeparator)
                        .last),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 3),
        child: Row(
          children: [
            SizedBox(
              width: 100,
              child: Text('$label:',
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textSecondary)),
            ),
            Expanded(
              child: Text(value,
                  style: const TextStyle(fontSize: 12),
                  overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
      );

  // ── notes card ────────────────────────────────────────────────────────────

  Widget _buildNotesCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Notes & Measurements',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            const SizedBox(height: 8),
            TextField(
              controller: _notesCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'Optional notes…',
                isDense: true,
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: 160,
              child: TextField(
                controller: _ambientCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Ambient Temp (°C)',
                  hintText: 'e.g. 28.5',
                  isDense: true,
                  border: OutlineInputBorder(),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── regions card ──────────────────────────────────────────────────────────

  Widget _buildRegionsCard() {
    final regions = _sortedRegions;
    if (regions.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: AppColors.textSecondary, size: 18),
              const SizedBox(width: 8),
              const Text('No regions painted yet.',
                  style: TextStyle(color: AppColors.textSecondary)),
            ],
          ),
        ),
      );
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Painted Regions (${regions.length})',
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: regions.map((e) {
                final level = _colorToLevel(e.value);
                final label = AppConstants.pigRegionLabels[e.key] ?? e.key;
                final levelStr = level > 0 ? '+$level' : '$level';
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: e.value.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: e.value, width: 1.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: e.value,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '$label  $levelStr',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // ── action buttons ────────────────────────────────────────────────────────

  Widget _buildSaveButton() {
    return ElevatedButton.icon(
      onPressed: _saving ? null : _save,
      icon: _saving
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: Colors.white))
          : const Icon(Icons.save),
      label: Text(_saving ? 'Saving…' : 'Save Session'),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
    );
  }

  Widget _buildPostSaveActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              const Icon(Icons.check_circle,
                  color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Session saved.',
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _saving ? null : _exportCsv,
                icon: const Icon(Icons.table_chart_outlined, size: 16),
                label: const Text('Export CSV'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _saving ? null : _exportPdf,
                icon: const Icon(Icons.picture_as_pdf_outlined, size: 16),
                label: const Text('Export PDF'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => context.goNamed('home'),
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 12)),
          child: const Text('Done'),
        ),
      ],
    );
  }

  Widget _buildBackButton() {
    return OutlinedButton(
      onPressed: () => context.pop(),
      child: const Text('Back to Edit'),
    );
  }
}
