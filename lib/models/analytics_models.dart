// Analytics Models

class DailyChartData {
  final String date;
  final double unitsConsumed;
  final double billAmount;
  final String billingTier;

  DailyChartData({
    required this.date,
    required this.unitsConsumed,
    required this.billAmount,
    required this.billingTier,
  });

  factory DailyChartData.fromJson(Map<String, dynamic> json) {
    return DailyChartData(
      date: json['date'] as String,
      unitsConsumed: (json['unitsConsumed'] as num).toDouble(),
      billAmount: (json['billAmount'] as num).toDouble(),
      billingTier: json['billingTier'] as String,
    );
  }
}

class MonthlyChartData {
  final int year;
  final int month;
  final String monthName;
  final double totalUnitsConsumed;
  final double totalBillAmount;
  final String billingTier;

  MonthlyChartData({
    required this.year,
    required this.month,
    required this.monthName,
    required this.totalUnitsConsumed,
    required this.totalBillAmount,
    required this.billingTier,
  });

  factory MonthlyChartData.fromJson(Map<String, dynamic> json) {
    return MonthlyChartData(
      year: json['year'] as int,
      month: json['month'] as int,
      monthName: json['monthName'] as String,
      totalUnitsConsumed: (json['totalUnitsConsumed'] as num).toDouble(),
      totalBillAmount: (json['totalBillAmount'] as num).toDouble(),
      billingTier: json['billingTier'] as String,
    );
  }
}

class BillingTierData {
  final String tierName;
  final double percentage;
  final double amount;
  final String color;

  BillingTierData({
    required this.tierName,
    required this.percentage,
    required this.amount,
    required this.color,
  });

  factory BillingTierData.fromJson(Map<String, dynamic> json) {
    return BillingTierData(
      tierName: json['tierName'] as String,
      percentage: (json['percentage'] as num).toDouble(),
      amount: (json['amount'] as num).toDouble(),
      color: json['color'] as String,
    );
  }
}
