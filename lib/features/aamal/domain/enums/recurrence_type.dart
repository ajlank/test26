enum RecurrenceType {
  daily(0),
  weekly(1),
  specificDays(2),
  oneTime(3);

  final int value;
  const RecurrenceType(this.value);

  static RecurrenceType fromInt(int value) {
    return RecurrenceType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => RecurrenceType.daily,
    );
  }
}
