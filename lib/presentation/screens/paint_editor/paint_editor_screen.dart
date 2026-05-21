import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../providers/database_providers.dart';
import '../../widgets/temperature_palette.dart';
import '../../widgets/pig_polygon_canvas.dart';
import '../review_save/review_save_args.dart';

enum _ViewMode { split, paint, ir }

class PaintEditorScreen extends ConsumerStatefulWidget {
  const PaintEditorScreen({
    super.key,
    required this.animalId,
    required this.species,
    this.imagePath,
    this.sessionId,
    this.csvPath,
  });

  final String animalId;
  final String species;
  final String? imagePath;
  final String? sessionId;
  final String? csvPath;

  @override
  ConsumerState<PaintEditorScreen> createState() => _PaintEditorScreenState();
}

class _PaintEditorScreenState extends ConsumerState<PaintEditorScreen> {
  int _selectedTemp = 0;
  String _sex = 'male';
  String _selectedView = 'left';
  bool _alignOn = false;
  _ViewMode _viewMode = _ViewMode.split;

  Map<String, Color> _regionColors = {};
  final List<Map<String, Color>> _undoStack = [];
  final List<Map<String, Color>> _redoStack = [];

  final TransformationController _transformCtrl = TransformationController();

  static const _views = AppConstants.pigViews;

  @override
  void initState() {
    super.initState();
    if (widget.sessionId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadExistingSession());
    }
  }

  @override
  void dispose() {
    _transformCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadExistingSession() async {
    final session =
        await ref.read(sessionRepositoryProvider).getById(widget.sessionId!);
    if (session == null || !mounted) return;
    final colors = <String, Color>{};
    for (final r in session.readings) {
      colors[r.regionName] =
          AppColors.tempPalette[r.tempLevel] ?? AppColors.svgRegionDefault;
    }
    setState(() => _regionColors = colors);
  }

  // ── undo / redo ──────────────────────────────────────────────────────────

  void _tapRegion(String region) {
    final newColor = AppColors.tempPalette[_selectedTemp]!;
    if (_regionColors[region] == newColor) return; // no-op if same color
    setState(() {
      _redoStack.clear();
      _undoStack.add(Map.from(_regionColors));
      _regionColors = Map.from(_regionColors)..[region] = newColor;
    });
  }

  void _clearRegion(String region) {
    if (!_regionColors.containsKey(region)) return;
    setState(() {
      _redoStack.clear();
      _undoStack.add(Map.from(_regionColors));
      _regionColors = Map.from(_regionColors)..remove(region);
    });
  }

  void _undo() {
    if (_undoStack.isEmpty) return;
    setState(() {
      _redoStack.add(Map.from(_regionColors));
      _regionColors = Map.from(_undoStack.removeLast());
    });
  }

  void _redo() {
    if (_redoStack.isEmpty) return;
    setState(() {
      _undoStack.add(Map.from(_regionColors));
      _regionColors = Map.from(_redoStack.removeLast());
    });
  }

  void _resetAll() {
    if (_regionColors.isEmpty) return;
    setState(() {
      _redoStack.clear();
      _undoStack.add(Map.from(_regionColors));
      _regionColors = {};
    });
  }

  // ── zoom helpers ─────────────────────────────────────────────────────────

  void _zoom(double factor) {
    final m = _transformCtrl.value.clone();
    final current = m.getMaxScaleOnAxis();
    final next = (current * factor).clamp(0.5, 5.0);
    // ignore: deprecated_member_use
    m.scale(next / current);
    _transformCtrl.value = m;
  }

  void _resetZoom() => _transformCtrl.value = Matrix4.identity();

  // ── navigation ───────────────────────────────────────────────────────────

  void _save() {
    context.pushNamed(
      'review-save',
      extra: ReviewSaveArgs(
        animalId: widget.animalId,
        imagePath: widget.imagePath,
        csvPath: widget.csvPath,
        regionColors: Map.unmodifiable(_regionColors),
        capturedAt: DateTime.now(),
        sessionId: widget.sessionId,
      ),
    );
  }

  // ── build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            if (_viewMode != _ViewMode.paint) _buildIrSection(),
            Expanded(child: _buildIdentifySection()),
          ],
        ),
      ),
    );
  }

  // ── header ────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      color: AppColors.headerBg,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, size: 20),
            onPressed: () => context.pop(),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 8),
          const Text(
            'INTELLIGO',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          // Undo / redo
          _headerIconBtn(
              Icons.undo,
              _undoStack.isNotEmpty ? _undo : null,
              tooltip: 'Undo'),
          _headerIconBtn(
              Icons.redo,
              _redoStack.isNotEmpty ? _redo : null,
              tooltip: 'Redo'),
        ],
      ),
    );
  }

  Widget _headerIconBtn(IconData icon, VoidCallback? onTap,
      {String? tooltip}) {
    final btn = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon,
            size: 20,
            color: onTap != null
                ? AppColors.textPrimary
                : AppColors.textSecondary),
      ),
    );
    return tooltip != null ? Tooltip(message: tooltip, child: btn) : btn;
  }

  // ── IR preview section ────────────────────────────────────────────────────

  Widget _buildIrSection() {
    final isIrFull = _viewMode == _ViewMode.ir;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      color: AppColors.headerBg,
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      height: isIrFull ? null : 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Preview IR image',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Flexible(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildIrImage()),
                const SizedBox(width: 8),
                _buildAlignControls(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIrImage() {
    return Container(
      constraints: const BoxConstraints(minHeight: 120),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(4),
      ),
      child: widget.imagePath != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.file(File(widget.imagePath!), fit: BoxFit.contain),
            )
          : const Center(
              child: Icon(Icons.thermostat, size: 40, color: Colors.white24)),
    );
  }

  Widget _buildAlignControls() {
    return Container(
      width: 72,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ctrlLabel('Align'),
          _buildToggle(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              minimumSize: const Size(60, 28),
              textStyle: const TextStyle(fontSize: 10),
            ),
            child: const Text('Upload\nIR Image', textAlign: TextAlign.center),
          ),
          const SizedBox(height: 4),
          _ctrlLabel('Zoom'),
          _ctrlIconBtn(Icons.add, () => _zoom(1.2)),
          _ctrlIconBtn(Icons.remove, () => _zoom(1 / 1.2)),
          _ctrlIconBtn(Icons.fit_screen, _resetZoom),
        ],
      ),
    );
  }

  Widget _ctrlLabel(String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Text(text,
            style:
                const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      );

  Widget _buildToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: GestureDetector(
        onTap: () => setState(() => _alignOn = !_alignOn),
        child: Container(
          width: 36,
          height: 18,
          decoration: BoxDecoration(
            color: _alignOn ? AppColors.primary : Colors.grey,
            borderRadius: BorderRadius.circular(9),
          ),
          alignment: _alignOn ? Alignment.centerRight : Alignment.centerLeft,
          padding: const EdgeInsets.all(2),
          child: Container(
            width: 14,
            height: 14,
            decoration: const BoxDecoration(
                color: Colors.white, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }

  Widget _ctrlIconBtn(IconData icon, VoidCallback onTap) => InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Icon(icon, size: 18, color: AppColors.textPrimary),
        ),
      );

  // ── identify (diagram) section ────────────────────────────────────────────

  Widget _buildIdentifySection() {
    return Container(
      margin: const EdgeInsets.fromLTRB(8, 6, 8, 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          _buildIdentifyHeader(),
          _buildViewSelector(),
          Expanded(child: _buildCanvas()),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
            child: TemperaturePalette(
              selected: _selectedTemp,
              onSelect: (v) => setState(() => _selectedTemp = v),
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildIdentifyHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 4),
      child: Row(
        children: [
          _buildSexToggle(),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Identify Thermogram',
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary),
            ),
          ),
          // View mode buttons
          _viewModeBtn(_ViewMode.split, Icons.view_agenda, 'Split'),
          _viewModeBtn(_ViewMode.paint, Icons.brush, 'Paint'),
          _viewModeBtn(_ViewMode.ir, Icons.thermostat, 'IR'),
          const SizedBox(width: 4),
          // Reset all
          Tooltip(
            message: 'Reset all regions',
            child: InkWell(
              onTap: _resetAll,
              borderRadius: BorderRadius.circular(4),
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(Icons.close, size: 18, color: AppColors.textSecondary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _viewModeBtn(_ViewMode mode, IconData icon, String label) {
    final active = _viewMode == mode;
    return Tooltip(
      message: label,
      child: InkWell(
        onTap: () => setState(() => _viewMode = mode),
        borderRadius: BorderRadius.circular(4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            color: active
                ? AppColors.primary.withValues(alpha: 0.15)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
                color: active ? AppColors.primary : Colors.transparent),
          ),
          child: Icon(icon,
              size: 16,
              color: active ? AppColors.primary : AppColors.textSecondary),
        ),
      ),
    );
  }

  Widget _buildSexToggle() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => setState(() => _sex = 'male'),
          child: Text('male',
              style: TextStyle(
                  fontSize: 10,
                  color: _sex == 'male'
                      ? AppColors.primary
                      : AppColors.textSecondary,
                  fontWeight: _sex == 'male'
                      ? FontWeight.bold
                      : FontWeight.normal)),
        ),
        GestureDetector(
          onTap: () => setState(() => _sex = _sex == 'male' ? 'female' : 'male'),
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: Icon(
                _sex == 'male' ? Icons.male : Icons.female,
                size: 16,
                color: AppColors.primary),
          ),
        ),
        GestureDetector(
          onTap: () => setState(() => _sex = 'female'),
          child: Text('female',
              style: TextStyle(
                  fontSize: 10,
                  color: _sex == 'female'
                      ? AppColors.primary
                      : AppColors.textSecondary,
                  fontWeight: _sex == 'female'
                      ? FontWeight.bold
                      : FontWeight.normal)),
        ),
      ],
    );
  }

  Widget _buildViewSelector() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: _views.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final view = _views[i];
          final selected = view == _selectedView;
          return GestureDetector(
            onTap: () => setState(() => _selectedView = view),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 24,
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.primary.withValues(alpha: 0.15)
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                        color:
                            selected ? AppColors.primary : Colors.transparent),
                  ),
                  child: Icon(Icons.pets,
                      size: 14,
                      color: selected
                          ? AppColors.primary
                          : AppColors.textSecondary),
                ),
                const SizedBox(height: 2),
                Text(view,
                    style: TextStyle(
                        fontSize: 9,
                        color: selected
                            ? AppColors.primary
                            : AppColors.textSecondary)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCanvas() {
    if (_viewMode == _ViewMode.ir) {
      return _buildIrImage();
    }
    return InteractiveViewer(
      transformationController: _transformCtrl,
      minScale: 0.5,
      maxScale: 5.0,
      constrained: true,
      child: Center(
        child: PigPolygonCanvas(
          regionColors: _regionColors,
          onTapRegion: _tapRegion,
          onClearRegion: _clearRegion,
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary),
              child: const Text('Save'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton(
              onPressed: () => context.pop(),
              child: const Text('Cancel'),
            ),
          ),
        ],
      ),
    );
  }
}
