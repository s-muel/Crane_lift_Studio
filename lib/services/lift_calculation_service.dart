import '../models/lift_plan.dart';

enum LiftStatus {
  safe,
  warning,
  danger;

  String get label {
    switch (this) {
      case LiftStatus.safe:
        return 'SAFE';
      case LiftStatus.warning:
        return 'WARNING';
      case LiftStatus.danger:
        return 'DANGER';
    }
  }
}

class LiftCalculationSummary {
  const LiftCalculationSummary({
    required this.loadWeightTons,
    required this.hookBlockWeightTons,
    required this.totalLiftWeightTons,
    required this.craneCapacityTons,
    required this.percentageOfCapacity,
    required this.status,
  });

  final double loadWeightTons;
  final double hookBlockWeightTons;
  final double totalLiftWeightTons;
  final double craneCapacityTons;
  final double percentageOfCapacity;
  final LiftStatus status;
}

class LiftCalculationService {
  const LiftCalculationService();

  LiftCalculationSummary calculate(LiftPlan plan) {
    final loadWeight = plan.loadDetails.weightTons;
    final hookBlockWeight = plan.craneDetails.hookBlockWeightTons;
    final craneCapacity = plan.craneDetails.capacityTons;
    final totalLiftWeight = loadWeight + hookBlockWeight;
    final percentageOfCapacity = totalLiftWeight / craneCapacity * 100;

    return LiftCalculationSummary(
      loadWeightTons: loadWeight,
      hookBlockWeightTons: hookBlockWeight,
      totalLiftWeightTons: totalLiftWeight,
      craneCapacityTons: craneCapacity,
      percentageOfCapacity: percentageOfCapacity,
      status: _statusFor(percentageOfCapacity),
    );
  }

  LiftStatus _statusFor(double percentageOfCapacity) {
    if (percentageOfCapacity > 100) {
      return LiftStatus.danger;
    }
    if (percentageOfCapacity > 90) {
      return LiftStatus.warning;
    }
    return LiftStatus.safe;
  }
}
