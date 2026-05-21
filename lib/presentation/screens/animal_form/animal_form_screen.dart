import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/animal_entity.dart';
import '../../providers/database_providers.dart';
import '../../providers/session_providers.dart';

class AnimalFormScreen extends ConsumerStatefulWidget {
  const AnimalFormScreen({
    super.key,
    this.animalId,
    required this.species,
    this.selectMode = false,
  });

  final String? animalId;
  final String species;
  final bool selectMode;

  @override
  ConsumerState<AnimalFormScreen> createState() => _AnimalFormScreenState();
}

class _AnimalFormScreenState extends ConsumerState<AnimalFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _tagCtrl = TextEditingController();
  final _breedCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  late String _species;
  String _sex = 'male';
  bool _loading = true;
  bool _saving = false;

  static const _speciesList = ['pig', 'cow', 'horse', 'dog', 'cat'];
  static const _sexList = ['male', 'female'];

  @override
  void initState() {
    super.initState();
    _species = widget.species;
    _loadAnimal();
  }

  Future<void> _loadAnimal() async {
    if (widget.animalId != null) {
      final animal = await ref
          .read(animalRepositoryProvider)
          .getById(widget.animalId!);
      if (animal != null && mounted) {
        setState(() {
          _nameCtrl.text = animal.name ?? '';
          _tagCtrl.text = animal.tagId;
          _breedCtrl.text = animal.breed ?? '';
          _notesCtrl.text = animal.notes ?? '';
          _species = animal.species;
          _sex = animal.sex;
        });
      }
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _tagCtrl.dispose();
    _breedCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    try {
      final repo = ref.read(animalRepositoryProvider);
      final String animalId;

      if (widget.animalId == null) {
        // Check for duplicate tag
        final existing = await repo.getByTagId(_tagCtrl.text.trim());
        if (existing != null && mounted) {
          setState(() => _saving = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Tag ID "${_tagCtrl.text.trim()}" already exists')),
          );
          return;
        }
        animalId = await repo.save(AnimalEntity(
          id: '',
          name: _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
          tagId: _tagCtrl.text.trim(),
          species: _species,
          sex: _sex,
          breed: _breedCtrl.text.trim().isEmpty ? null : _breedCtrl.text.trim(),
          notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ));
      } else {
        animalId = widget.animalId!;
        final current = (await repo.getById(animalId))!;
        await repo.update(current.copyWith(
          name: _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
          tagId: _tagCtrl.text.trim(),
          species: _species,
          sex: _sex,
          breed: _breedCtrl.text.trim().isEmpty ? null : _breedCtrl.text.trim(),
          notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
        ));
      }

      ref.invalidate(allAnimalsProvider);
      ref.invalidate(animalsBySpeciesProvider(_species));

      if (!mounted) return;

      if (widget.selectMode || widget.animalId == null) {
        context.pushNamed(
          'image-upload',
          extra: <String, dynamic>{
            'animalId': animalId,
            'species': _species,
            'tagId': _tagCtrl.text.trim(),
          },
        );
      } else {
        context.pop();
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.animalId != null;

    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Animal' : 'New Animal'),
        backgroundColor: AppColors.headerBg,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextField(_tagCtrl, 'Tag ID (e.g. P-2341)',
                        required: true),
                    const SizedBox(height: 12),
                    _buildTextField(_nameCtrl, 'Name (optional)'),
                    const SizedBox(height: 12),
                    _buildDropdown('Species', _species, _speciesList,
                        (v) => setState(() => _species = v!)),
                    const SizedBox(height: 12),
                    _buildDropdown('Sex', _sex, _sexList,
                        (v) => setState(() => _sex = v!)),
                    const SizedBox(height: 12),
                    _buildTextField(_breedCtrl, 'Breed (optional)'),
                    const SizedBox(height: 12),
                    _buildTextField(_notesCtrl, 'Notes (optional)',
                        maxLines: 2),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              child: _saving
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : Text(widget.selectMode || !isEdit
                      ? 'Save & Continue'
                      : 'Save Changes'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController ctrl,
    String label, {
    bool required = false,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: ctrl,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      validator: required
          ? (v) => (v == null || v.trim().isEmpty) ? 'Required' : null
          : null,
    );
  }

  Widget _buildDropdown(
    String label,
    String value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }
}
