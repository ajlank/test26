import 'package:one_ummah/core/services/firebase/backend_as_a_service.dart';
import 'package:one_ummah/features/home/domain/entities/update_info_entity.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Use case to fetch app update information from Firebase
/// and determine if a force update is required
class GetUpdateInfoUseCase {
  final BackendAsAService _backendService;

  GetUpdateInfoUseCase({required BackendAsAService backendService})
    : _backendService = backendService;

  /// Fetches update info and determines if update is needed
  /// Returns UpdateInfoEntity with askToUpdate set based on version comparison
  Future<UpdateInfoEntity> call() async {
    try {
      // Fetch update info from Firebase
      final json = await _backendService.getAppUpdateInfo();

      if (json.isEmpty) {
        return UpdateInfoEntity.empty();
      }

      // Parse the update info
      final updateInfo = UpdateInfoEntity.fromJson(json);

      // Get current app version
      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version;

      // Update askToUpdate based on version comparison
      return updateInfo.updateAskToUpdate(currentVersion: currentVersion);
    } catch (e) {
      // Return empty entity on error - don't block app usage
      return UpdateInfoEntity.empty();
    }
  }
}
