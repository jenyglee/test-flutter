enum DailySalesRecordType {
  AUTO,
  MANUAL,
}

class DaySalesItem {
  final DateTime day;
  final String dailySalesRecordType;

  DaySalesItem(
    this.day,
    this.dailySalesRecordType,
  );
}

class DayDetailSalesItem {
  final DateTime day;
  final int amount;
  final String dailySalesRecordType;

  DayDetailSalesItem({
    required this.day,
    required this.amount,
    required this.dailySalesRecordType,
  });
}
