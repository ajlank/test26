import 'package:one_ummah/features/dua/dua_details/domain/services/dua_sharing_service.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

/// Exception thrown when a copy dua operation fails
class CopyDuaException implements Exception {
  final String message;
  const CopyDuaException(this.message);

  @override
  String toString() => message;
}

/// Use case for copying dua content to clipboard
class CopyDuaUseCase {
  const CopyDuaUseCase();

  /// Copy a single dua to clipboard with the specified content scope
  Future<void> copyDua(DuaEntity dua, FormattedDuaContentScope scope) async {
    try {
      await DuaSharingService.copyDua(duas: [dua], scope: scope);
    } catch (e) {
      throw CopyDuaException('Failed to copy dua: $e');
    }
  }

  /// Copy multiple duas to clipboard with the specified content scope
  Future<void> copyDuas(
    List<DuaEntity> duas,
    FormattedDuaContentScope scope,
  ) async {
    try {
      await DuaSharingService.copyDua(duas: duas, scope: scope);
    } catch (e) {
      throw CopyDuaException('Failed to copy duas: $e');
    }
  }

  /// Check if dua has Arabic or translation content
  bool hasArabicOrTranslation(DuaEntity dua) {
    return DuaSharingService.hasArabicOrTranslation(dua);
  }
}
