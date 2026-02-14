/// Result of search query validation
class SearchValidationResult {
  /// Whether the query is valid
  final bool isValid;

  /// Error message if validation failed, null otherwise
  final String? errorMessage;

  /// The normalized query string if valid, null otherwise
  final String? normalizedQuery;

  const SearchValidationResult._({
    required this.isValid,
    this.errorMessage,
    this.normalizedQuery,
  });

  /// Create a valid result with normalized query
  factory SearchValidationResult.valid(String normalizedQuery) {
    return SearchValidationResult._(
      isValid: true,
      normalizedQuery: normalizedQuery,
    );
  }

  /// Create an invalid result with error message
  factory SearchValidationResult.invalid(String errorMessage) {
    return SearchValidationResult._(isValid: false, errorMessage: errorMessage);
  }
}

/// Use case for validating and normalizing search queries
///
/// Business rules:
/// - Minimum 3 characters required
/// - Maximum 100 characters allowed
/// - Whitespace is normalized (trimmed and multiple spaces collapsed)
class ValidateSearchQueryUseCase {
  static const int _minCharacters = 3;
  static const int _maxCharacters = 100;

  /// Execute the validation on the given query
  ///
  /// Returns [SearchValidationResult] containing:
  /// - [isValid]: true if query passes all validations
  /// - [errorMessage]: description of the error if invalid
  /// - [normalizedQuery]: the cleaned up query if valid
  SearchValidationResult execute(String query) {
    // Trim the query
    final trimmedQuery = query.trim();

    // Check if query is empty
    if (trimmedQuery.isEmpty) {
      return SearchValidationResult.invalid('Please enter text to search');
    }

    // Check minimum length
    if (trimmedQuery.length < _minCharacters) {
      return SearchValidationResult.invalid(
        'Please enter at least $_minCharacters characters',
      );
    }

    // Check maximum length
    if (trimmedQuery.length > _maxCharacters) {
      return SearchValidationResult.invalid(
        'Search query too long (max $_maxCharacters characters)',
      );
    }

    // Normalize the query
    final normalizedQuery = _normalizeQuery(trimmedQuery);

    return SearchValidationResult.valid(normalizedQuery);
  }

  /// Normalize the search query by:
  /// - Collapsing multiple whitespace characters into single spaces
  /// - Trimming leading and trailing whitespace
  String _normalizeQuery(String query) {
    return query.replaceAll(RegExp(r'\s+'), ' ').trim();
  }
}
