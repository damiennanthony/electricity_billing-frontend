// Billing calculation helper based on tiered pricing model

class BillingHelper {
  
  static const Map<String, Map<String, dynamic>> tiers = {
    'TIER_1': {'min': 0, 'max': 30, 'rate': 20, 'name': 'Tier 1 (0-30 kWh)'},
    'TIER_2': {'min': 31, 'max': 60, 'rate': 30, 'name': 'Tier 2 (31-60 kWh)'},
    'TIER_3': {'min': 61, 'max': 90, 'rate': 40, 'name': 'Tier 3 (61-90 kWh)'},
    'TIER_4': {'min': 91, 'max': 120, 'rate': 80, 'name': 'Tier 4 (91-120 kWh)'},
    'TIER_5': {'min': 121, 'max': double.infinity, 'rate': 120, 'name': 'Tier 5 (>120 kWh)'},
  };

  // Calculate bill amount 
  static double calculateBill(double unitsConsumed) {
    if (unitsConsumed <= 0) return 0;

    String tier = getTier(unitsConsumed);
    int rate = tiers[tier]!['rate'] as int;

    return unitsConsumed * rate;
  }

  
  static String getTier(double unitsConsumed) {
    if (unitsConsumed <= 30) return 'TIER_1';
    if (unitsConsumed <= 60) return 'TIER_2';
    if (unitsConsumed <= 90) return 'TIER_3';
    if (unitsConsumed <= 120) return 'TIER_4';
    return 'TIER_5';
  }

  
  static String getTierDisplayName(String tier) {
    return tiers[tier]?['name'] ?? tier;
  }

  
  static int getRate(String tier) {
    return tiers[tier]?['rate'] ?? 0;
  }

  
  static String getTierColor(String tier) {
    switch (tier) {
      case 'TIER_1':
        return '#4CAF50'; 
      case 'TIER_2':
        return '#8BC34A'; 
      case 'TIER_3':
        return '#FF9800'; 
      case 'TIER_4':
        return '#FF5722'; 
      case 'TIER_5':
        return '#F44336'; 
      default:
        return '#9E9E9E'; 
    }
  }

  
  static String formatCurrency(double amount) {
    return 'LKR ${amount.toStringAsFixed(2)}';
  }

  
  static String formatUnits(double units) {
    return '${units.toStringAsFixed(2)} kWh';
  }
}
