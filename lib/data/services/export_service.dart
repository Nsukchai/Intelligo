import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../core/constants/app_constants.dart';
import '../../domain/entities/animal_entity.dart';
import '../../domain/entities/region_reading_entity.dart';

class ExportResult {
  const ExportResult({required this.path, required this.type});
  final String path;
  final String type; // 'csv' | 'pdf'
}

class ExportService {
  const ExportService();

  // ── CSV ──────────────────────────────────────────────────────────────────

  Future<ExportResult> exportCsv({
    required String sessionId,
    required List<RegionReadingEntity> readings,
    required AnimalEntity animal,
    required DateTime capturedAt,
  }) async {
    final rows = <List<dynamic>>[
      ['tag_id', 'session_id', 'region', 'en_label', 'temp_level', 'fill_color_hex', 'actual_temp_c'],
      ...readings.map((r) => [
            animal.tagId,
            sessionId,
            r.regionName,
            _englishLabel(r.regionName),
            r.tempLevel,
            r.fillColor,
            r.actualTemp ?? '',
          ]),
    ];

    final csv = const ListToCsvConverter().convert(rows);
    final path = await _docPath(animal.tagId, capturedAt, sessionId, 'csv');
    await File(path).writeAsString(csv);
    return ExportResult(path: path, type: 'csv');
  }

  // ── PDF ──────────────────────────────────────────────────────────────────

  Future<ExportResult> exportPdf({
    required String sessionId,
    required List<RegionReadingEntity> readings,
    required AnimalEntity animal,
    required DateTime capturedAt,
    String? irImagePath,
  }) async {
    final doc = pw.Document();

    // Temperature level descriptions
    const levelDesc = {
      -3: 'Very Cold',
      -2: 'Cold',
      -1: 'Slightly Cold',
       0: 'Normal',
       1: 'Slightly Warm',
       2: 'Warm',
       3: 'Hot',
    };

    // Palette colors for PDF swatches
    const paletteRgb = {
      -3: PdfColor.fromInt(0xFF185FA5),
      -2: PdfColor.fromInt(0xFF378ADD),
      -1: PdfColor.fromInt(0xFF85B7EB),
       0: PdfColor.fromInt(0xFFB5D4F4),
       1: PdfColor.fromInt(0xFFFAC775),
       2: PdfColor.fromInt(0xFFEF9F27),
       3: PdfColor.fromInt(0xFFBA7517),
    };

    doc.addPage(pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(32),
      build: (pw.Context ctx) => [
        // ── Header ──────────────────────────────────────────────
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text('INTELLIGO',
                style: pw.TextStyle(
                    fontSize: 22, fontWeight: pw.FontWeight.bold)),
            pw.Text('Thermal Imaging Report',
                style: pw.TextStyle(
                    fontSize: 14, color: PdfColors.grey700)),
          ],
        ),
        pw.Divider(thickness: 1.5),
        pw.SizedBox(height: 8),

        // ── Animal info ──────────────────────────────────────────
        pw.Container(
          padding: const pw.EdgeInsets.all(10),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey400),
            borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
          ),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('Animal',
                        style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold, fontSize: 11)),
                    pw.SizedBox(height: 4),
                    _infoRow('Tag ID', animal.tagId),
                    if (animal.name != null) _infoRow('Name', animal.name!),
                    _infoRow('Species', animal.species),
                    _infoRow('Sex', animal.sex),
                    if (animal.breed != null) _infoRow('Breed', animal.breed!),
                  ],
                ),
              ),
              pw.SizedBox(width: 20),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('Session',
                        style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold, fontSize: 11)),
                    pw.SizedBox(height: 4),
                    _infoRow('Session ID', sessionId.substring(0, 8)),
                    _infoRow('Captured', _fmtDate(capturedAt)),
                    _infoRow('Template', 'pig_side'),
                    _infoRow('Regions painted', '${readings.length} / 17'),
                  ],
                ),
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 12),

        // ── Readings table ────────────────────────────────────────
        pw.Text('Region Readings',
            style:
                pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 13)),
        pw.SizedBox(height: 6),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
          columnWidths: {
            0: const pw.FlexColumnWidth(2.5), // Region
            1: const pw.FlexColumnWidth(1.2), // Level
            2: const pw.FlexColumnWidth(1.5), // Color
            3: const pw.FlexColumnWidth(2.5), // Description
            4: const pw.FlexColumnWidth(1.5), // Actual °C
          },
          children: [
            // header row
            pw.TableRow(
              decoration: const pw.BoxDecoration(color: PdfColors.grey200),
              children: [
                _cell('Region', bold: true),
                _cell('Level', bold: true),
                _cell('Colour', bold: true),
                _cell('Status', bold: true),
                _cell('Actual °C', bold: true),
              ],
            ),
            // data rows
            ...readings.map((r) {
              final rgb = paletteRgb[r.tempLevel] ?? PdfColors.grey300;
              return pw.TableRow(children: [
                _cell(_englishLabel(r.regionName)),
                _cell(r.tempLevel > 0 ? '+${r.tempLevel}' : '${r.tempLevel}'),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(4),
                  child: pw.Container(
                    width: 24,
                    height: 12,
                    decoration: pw.BoxDecoration(
                      color: rgb,
                      border: pw.Border.all(color: PdfColors.grey500, width: 0.5),
                    ),
                  ),
                ),
                _cell(levelDesc[r.tempLevel] ?? '-'),
                _cell(r.actualTemp != null
                    ? r.actualTemp!.toStringAsFixed(1)
                    : '-'),
              ]);
            }),
          ],
        ),
        pw.SizedBox(height: 12),

        // ── Palette legend ────────────────────────────────────────
        pw.Text('Temperature Scale',
            style:
                pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11)),
        pw.SizedBox(height: 4),
        pw.Row(
          children: [-3, -2, -1, 0, 1, 2, 3].map((level) {
            final rgb = paletteRgb[level]!;
            final label =
                level == 0 ? 'N' : (level > 0 ? '+$level' : '$level');
            return pw.Expanded(
              child: pw.Column(
                children: [
                  pw.Container(
                    height: 14,
                    decoration: pw.BoxDecoration(
                      color: rgb,
                      border: pw.Border.all(
                          color: PdfColors.grey600, width: 0.3),
                    ),
                  ),
                  pw.Text(label,
                      style: const pw.TextStyle(fontSize: 8),
                      textAlign: pw.TextAlign.center),
                ],
              ),
            );
          }).toList(),
        ),

        pw.SizedBox(height: 20),
        pw.Divider(thickness: 0.5),
        pw.Text('Generated by INTELLIGO',
            style: const pw.TextStyle(
                fontSize: 8, color: PdfColors.grey600)),
      ],
    ));

    final path = await _docPath(animal.tagId, capturedAt, sessionId, 'pdf');
    await File(path).writeAsBytes(await doc.save());
    return ExportResult(path: path, type: 'pdf');
  }

  // ── helpers ───────────────────────────────────────────────────────────────

  pw.Widget _infoRow(String label, String value) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 2),
        child: pw.Row(
          children: [
            pw.SizedBox(
              width: 70,
              child: pw.Text('$label:',
                  style: const pw.TextStyle(
                      fontSize: 9, color: PdfColors.grey700)),
            ),
            pw.Text(value, style: const pw.TextStyle(fontSize: 9)),
          ],
        ),
      );

  pw.Widget _cell(String text, {bool bold = false}) => pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 3),
        child: pw.Text(
          text,
          style: pw.TextStyle(
              fontSize: 9,
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal),
        ),
      );

  String _englishLabel(String regionName) {
    final full = AppConstants.pigRegionLabels[regionName] ?? regionName;
    final m = RegExp(r'\(([^)]+)\)').firstMatch(full);
    return m?.group(1) ?? full;
  }

  String _fmtDate(DateTime dt) =>
      '${dt.year}-${_p(dt.month)}-${_p(dt.day)} '
      '${_p(dt.hour)}:${_p(dt.minute)}';

  String _p(int n) => n.toString().padLeft(2, '0');

  Future<String> _docPath(
      String tagId, DateTime dt, String sessionId, String ext) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final base = AppConstants.fileNaming(tagId, dt, sessionId);
    return '${docsDir.path}/$base.$ext';
  }
}
