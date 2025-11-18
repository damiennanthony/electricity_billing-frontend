// Usage Tracking Models

class UsageRecordRequest {
  final String usageDate;
  final double unitsConsumed;
  final String? accountNumber; // For admin endpoints

  UsageRecordRequest({
    required this.usageDate,
    required this.unitsConsumed,
    this.accountNumber,
  });

  Map<String, dynamic> toJson() {
    final json = {
      'usageDate': usageDate,
      'unitsConsumed': unitsConsumed,
    };

    if (accountNumber != null) {
      json['accountNumber'] = accountNumber!;
    }

    return json;
  }
}

class UsageRecordResponse {
  final int id;
  final String usageDate;
  final double unitsConsumed;
  final double billAmount;
  final String billingTier;
  final String createdAt;
  final String updatedAt;

  UsageRecordResponse({
    required this.id,
    required this.usageDate,
    required this.unitsConsumed,
    required this.billAmount,
    required this.billingTier,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UsageRecordResponse.fromJson(Map<String, dynamic> json) {
    return UsageRecordResponse(
      id: json['id'] as int,
      usageDate: json['usageDate'] as String,
      unitsConsumed: (json['unitsConsumed'] as num).toDouble(),
      billAmount: (json['billAmount'] as num).toDouble(),
      billingTier: json['billingTier'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );
  }
}

class DashboardSummary {
  final double totalUnitsConsumed;
  final double totalBillAmount;
  final String billingTier;
  final double currentRate;
  final int month;
  final int year;

  DashboardSummary({
    required this.totalUnitsConsumed,
    required this.totalBillAmount,
    required this.billingTier,
    required this.currentRate,
    required this.month,
    required this.year,
  });

  factory DashboardSummary.fromJson(Map<String, dynamic> json) {
    return DashboardSummary(
      totalUnitsConsumed: (json['totalUnitsConsumed'] as num).toDouble(),
      totalBillAmount: (json['totalBillAmount'] as num).toDouble(),
      billingTier: json['billingTier'] as String,
      currentRate: (json['currentRate'] as num).toDouble(),
      month: json['month'] as int,
      year: json['year'] as int,
    );
  }
}
