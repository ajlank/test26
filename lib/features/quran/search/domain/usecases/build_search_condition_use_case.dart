import '../entities/search_enums.dart';

/// Result containing the SQL WHERE condition and arguments
class SearchConditionResult {
  /// The SQL WHERE clause (without the WHERE keyword)
  final String whereCondition;

  /// The list of arguments to be used with the WHERE clause
  final List<String> args;

  const SearchConditionResult({
    required this.whereCondition,
    required this.args,
  });
}

/// Use case for building SQL WHERE conditions based on search type
///
/// Generates appropriate SQL conditions for different search modes:
/// - **Normal**: All words must match (AND logic)
/// - **Exact**: Exact phrase match
/// - **Partial**: Any word matches (OR logic)
class BuildSearchConditionUseCase {
  /// Execute the use case to build SQL conditions
  ///
  /// [query] - The normalized search query
  /// [searchType] - The type of search matching to use
  /// [fieldName] - The database field/column name to search in
  ///
  /// Returns [SearchConditionResult] with WHERE condition and arguments
  SearchConditionResult execute({
    required String query,
    required SearchType searchType,
    required String fieldName,
  }) {
    switch (searchType) {
      case SearchType.normal:
        return _buildNormalCondition(query, fieldName);
      case SearchType.exact:
        return _buildExactCondition(query, fieldName);
      case SearchType.partial:
        return _buildPartialCondition(query, fieldName);
    }
  }

  /// Build condition where ALL words must match (AND logic)
  ///
  /// Example: "word1 word2" becomes:
  /// WHERE field LIKE ? AND field LIKE ?
  /// args: ['%word1%', '%word2%']
  SearchConditionResult _buildNormalCondition(String query, String fieldName) {
    final words = _splitQueryIntoWords(query);

    if (words.isEmpty) {
      return SearchConditionResult(
        whereCondition: '$fieldName LIKE ?',
        args: ['%$query%'],
      );
    }

    final conditions = words.map((word) => '$fieldName LIKE ?').join(' AND ');
    final args = words.map((word) => '%$word%').toList();

    return SearchConditionResult(whereCondition: conditions, args: args);
  }

  /// Build condition for exact phrase match
  ///
  /// Example: "exact phrase" becomes:
  /// WHERE field LIKE ?
  /// args: ['%exact phrase%']
  SearchConditionResult _buildExactCondition(String query, String fieldName) {
    return SearchConditionResult(
      whereCondition: '$fieldName LIKE ?',
      args: ['%$query%'],
    );
  }

  /// Build condition where ANY word matches (OR logic)
  ///
  /// Example: "word1 word2" becomes:
  /// WHERE field LIKE ? OR field LIKE ?
  /// args: ['%word1%', '%word2%']
  SearchConditionResult _buildPartialCondition(String query, String fieldName) {
    final words = _splitQueryIntoWords(query);

    if (words.isEmpty) {
      return SearchConditionResult(
        whereCondition: '$fieldName LIKE ?',
        args: ['%$query%'],
      );
    }

    final conditions = words.map((word) => '$fieldName LIKE ?').join(' OR ');
    final args = words.map((word) => '%$word%').toList();

    return SearchConditionResult(whereCondition: conditions, args: args);
  }

  /// Split the query into individual words, filtering out empty strings
  List<String> _splitQueryIntoWords(String query) {
    return query
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
  }
}
