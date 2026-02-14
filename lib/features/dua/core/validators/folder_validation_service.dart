/// A utility class for validating bookmark folder names.
///
/// This service provides centralized validation logic for folder names
/// used in bookmark and pin folder operations. It ensures consistent
/// validation rules are applied across the application.
///
/// ## Validation Rules
/// The following validation rules are applied in order:
/// 1. **Empty check**: Folder name cannot be empty after trimming
/// 2. **Leading space check**: Folder name cannot start with a space
/// 3. **Minimum length**: Folder name must be at least 2 characters
/// 4. **Maximum length**: Folder name cannot exceed 50 characters
/// 5. **Duplicate check**: Folder name must be unique (case-insensitive)
///
/// ## Example Usage
/// ```dart
/// // Basic validation
/// final error = FolderValidationService.validateName('My Folder');
/// if (error != null) {
///   print('Validation failed: $error');
/// }
///
/// // With duplicate check
/// final existingFolders = ['Favorites', 'Important'];
/// final error = FolderValidationService.validateName(
///   'favorites', // Will fail - duplicate (case-insensitive)
///   existingNames: existingFolders,
/// );
///
/// // With exclusion for editing
/// final error = FolderValidationService.validateName(
///   'Favorites',
///   existingNames: existingFolders,
///   excludeName: 'Favorites', // Exclude current name when editing
/// );
/// ```
class FolderValidationService {
  /// Minimum allowed length for folder names.
  static const int minNameLength = 2;

  /// Maximum allowed length for folder names.
  static const int maxNameLength = 50;

  /// Error message for empty folder names.
  static const String emptyNameError = 'Folder name cannot be empty';

  /// Error message for folder names starting with a space.
  static const String leadingSpaceError = 'Folder name cannot start with space';

  /// Error message for folder names that are too short.
  static const String tooShortError =
      'Folder name is too short (minimum $minNameLength characters)';

  /// Error message for folder names that are too long.
  static const String tooLongError =
      'Folder name is too long (maximum $maxNameLength characters)';

  /// Error message for duplicate folder names.
  static const String duplicateNameError = 'Folder name already exists';

  /// Private constructor to prevent instantiation.
  FolderValidationService._();

  /// Validates a folder name and returns an error message if invalid.
  ///
  /// Returns `null` if the name is valid, otherwise returns an error message
  /// describing why the validation failed.
  ///
  /// ## Parameters
  /// - [name]: The folder name to validate.
  /// - [existingNames]: Optional list of existing folder names for duplicate
  ///   checking. If provided, the name will be checked against this list
  ///   (case-insensitive comparison).
  /// - [excludeName]: Optional name to exclude from duplicate checking.
  ///   Useful when editing an existing folder to allow keeping the same name.
  ///
  /// ## Returns
  /// - `null` if the folder name is valid.
  /// - An error message string if validation fails.
  ///
  /// ## Example
  /// ```dart
  /// final error = FolderValidationService.validateName('My Folder');
  /// if (error == null) {
  ///   // Name is valid, proceed with creation
  /// } else {
  ///   // Show error to user
  ///   showError(error);
  /// }
  /// ```
  static String? validateName(
    String name, {
    List<String>? existingNames,
    String? excludeName,
  }) {
    final String trimmedName = name.trim();

    // Check for empty name
    if (trimmedName.isEmpty) {
      return emptyNameError;
    }

    // Check for leading space (before trimming, the original value)
    if (name.startsWith(' ')) {
      return leadingSpaceError;
    }

    // Check minimum length
    if (trimmedName.length < minNameLength) {
      return tooShortError;
    }

    // Check maximum length
    if (trimmedName.length > maxNameLength) {
      return tooLongError;
    }

    // Check for duplicates if existing names are provided
    if (existingNames != null) {
      final String normalizedName = trimmedName.toLowerCase();
      final String? normalizedExclude = excludeName?.trim().toLowerCase();

      final bool isDuplicate = existingNames.any((existingName) {
        final String normalizedExisting = existingName.trim().toLowerCase();

        // Skip the excluded name (for edit mode)
        if (normalizedExclude != null &&
            normalizedExisting == normalizedExclude) {
          return false;
        }

        return normalizedExisting == normalizedName;
      });

      if (isDuplicate) {
        return duplicateNameError;
      }
    }

    return null;
  }

  /// Checks if a folder name is valid without checking for duplicates.
  ///
  /// This is a convenience method equivalent to calling [validateName]
  /// without the [existingNames] parameter.
  ///
  /// Returns `true` if the name passes all validation rules except
  /// duplicate checking.
  static bool isValidName(String name) {
    return validateName(name) == null;
  }

  /// Checks if a folder name would be a duplicate.
  ///
  /// Performs a case-insensitive comparison against the list of existing names.
  ///
  /// ## Parameters
  /// - [name]: The folder name to check.
  /// - [existingNames]: List of existing folder names.
  /// - [excludeName]: Optional name to exclude from the check.
  ///
  /// Returns `true` if the name is a duplicate, `false` otherwise.
  static bool isDuplicateName(
    String name,
    List<String> existingNames, {
    String? excludeName,
  }) {
    final String normalizedName = name.trim().toLowerCase();
    final String? normalizedExclude = excludeName?.trim().toLowerCase();

    return existingNames.any((existingName) {
      final String normalizedExisting = existingName.trim().toLowerCase();

      // Skip the excluded name (for edit mode)
      if (normalizedExclude != null &&
          normalizedExisting == normalizedExclude) {
        return false;
      }

      return normalizedExisting == normalizedName;
    });
  }
}
