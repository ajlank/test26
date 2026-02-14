import 'package:share_plus/share_plus.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_sharing_service.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

/// Exception thrown when a share dua operation fails
class ShareDuaException implements Exception {
  final String message;
  const ShareDuaException(this.message);

  @override
  String toString() => message;
}

/// Use case for sharing dua content
class ShareDuaUseCase {
  const ShareDuaUseCase();

  /// Share a single dua with the specified content scope
  Future<void> shareDua(DuaEntity dua, FormattedDuaContentScope scope) async {
    try {
      final formattedText = DuaSharingService.formatDuas(
        duas: [dua],
        scope: scope,
      );
      await SharePlus.instance.share(ShareParams(text: formattedText));
    } catch (e) {
      throw ShareDuaException('Failed to share dua: $e');
    }
  }

  /// Share multiple duas with the specified content scope
  Future<void> shareDuas(
    List<DuaEntity> duas,
    FormattedDuaContentScope scope,
  ) async {
    try {
      final formattedText = DuaSharingService.formatDuas(
        duas: duas,
        scope: scope,
      );
      await SharePlus.instance.share(ShareParams(text: formattedText));
    } catch (e) {
      throw ShareDuaException('Failed to share duas: $e');
    }
  }
}
