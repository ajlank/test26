// ignore_for_file: avoid_print
/// ARB Merge Script
///
/// This script merges chunked ARB files into single app_en.arb and app_bn.arb files.
///
/// Usage: dart run lib/l10n/merge_arb.dart
///
/// The chunked files in lib/l10n/chunks/ will be merged into:
/// - lib/l10n/app_en.arb
/// - lib/l10n/app_bn.arb
library;

import 'dart:convert';
import 'dart:io';

void main() async {
  final chunksDir = Directory('lib/l10n/chunks');

  if (!chunksDir.existsSync()) {
    print('Error: chunks directory not found at ${chunksDir.path}');
    exit(1);
  }

  // Define chunk order for consistent output
  final chunkOrder = [
    'common',
    'quran',
    'hadith',
    'dua',
    'salah',
    'settings',
    'tajweed',
    'calendar',
    'onboarding',
    'collection',
    'tasbih',
    'schedule',
    'ramadan',
    'masayel',
  ];

  // Merge English files
  await mergeArbFiles(
    chunksDir: chunksDir,
    chunkOrder: chunkOrder,
    locale: 'en',
    outputPath: 'lib/l10n/app_en.arb',
  );

  // Merge Bengali files
  await mergeArbFiles(
    chunksDir: chunksDir,
    chunkOrder: chunkOrder,
    locale: 'bn',
    outputPath: 'lib/l10n/app_bn.arb',
  );

  print('\n✅ ARB files merged successfully!');
  print('   - lib/l10n/app_en.arb');
  print('   - lib/l10n/app_bn.arb');
  print('\nRun "flutter gen-l10n" to regenerate localizations.');
}

Future<void> mergeArbFiles({
  required Directory chunksDir,
  required List<String> chunkOrder,
  required String locale,
  required String outputPath,
}) async {
  print('\nMerging $locale files...');

  final merged = <String, dynamic>{'@@locale': locale};

  for (final chunkName in chunkOrder) {
    final chunkFile = File('${chunksDir.path}/${chunkName}_$locale.arb');

    if (!chunkFile.existsSync()) {
      print('  ⚠️  Skipping missing chunk: ${chunkFile.path}');
      continue;
    }

    try {
      final content = await chunkFile.readAsString();
      final json = jsonDecode(content) as Map<String, dynamic>;

      // Remove @@locale from chunk (we set it once at the top)
      json.remove('@@locale');

      // Add section comment
      merged['@_${chunkName.toUpperCase()}_SECTION'] =
          '${_capitalize(chunkName)} strings';

      // Merge all keys
      json.forEach((key, value) {
        if (!key.startsWith('@_')) {
          // Skip section comments from chunks
          merged[key] = value;
        }
      });

      print('  ✓ Merged: $chunkName ($locale)');
    } catch (e) {
      print('  ✗ Error reading ${chunkFile.path}: $e');
    }
  }

  // Write merged file
  final outputFile = File(outputPath);
  final encoder = JsonEncoder.withIndent('  ');
  await outputFile.writeAsString('${encoder.convert(merged)}\n');

  // print('  → Wrote: $outputPath (${merged.length} keys)');
}

String _capitalize(String s) {
  if (s.isEmpty) return s;
  return s[0].toUpperCase() + s.substring(1);
}
