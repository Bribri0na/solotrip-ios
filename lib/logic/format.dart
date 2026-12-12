const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];


String formatDateRange(DateTime start, DateTime end) {
  final startText = '${_months[start.month - 1]} ${start.day}';


  if (start.month == end.month) {
    return '$startText – ${end.day}';
  }

  return '$startText – ${_months[end.month - 1]} ${end.day}';
}