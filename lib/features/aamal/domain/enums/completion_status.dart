enum CompletionStatus {
  pending(0),
  completed(1),
  skipped(2);

  final int value;
  const CompletionStatus(this.value);

  static CompletionStatus fromInt(int value) {
    return CompletionStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => CompletionStatus.pending,
    );
  }
}
