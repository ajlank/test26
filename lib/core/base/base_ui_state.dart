import 'package:equatable/equatable.dart';

/// Base class for all UI states in the application
/// Provides common properties like loading state and user messages
abstract class BaseUiState extends Equatable {
  final bool isLoading;
  final String? userMessage;

  const BaseUiState({this.isLoading = false, this.userMessage});

  /// Creates a copy of this state with the given fields replaced with new values
  BaseUiState copyWith({bool? isLoading, String? userMessage});

  @override
  List<Object?> get props => [isLoading, userMessage];
}
