String toIsoDate(DateTime date) => date.toIso8601String().substring(0, 10);

(String, String) monthRangeIso(DateTime month) {
  final start = DateTime(month.year, month.month, 1);
  final end = DateTime(month.year, month.month + 1, 0);
  return (toIsoDate(start), toIsoDate(end));
}
