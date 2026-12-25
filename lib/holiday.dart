class Holiday {
  String name;
  int day;
  String month;

  Holiday(this.name, this.day, this.month);

  static bool inSameMonth(Holiday first, Holiday second) {
    return first.month == second.month;
  }

  static double avgDate(List<Holiday> holidays) {
    if (holidays.isEmpty) {
      return 0;
    }
    int total = 0;
    for (final holiday in holidays) {
      total += holiday.day;
    }
    return total / holidays.length;
  }
}
