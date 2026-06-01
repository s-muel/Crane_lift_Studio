class CraneDetails {
  const CraneDetails({
    required this.model,
    required this.capacityTons,
    required this.boomLengthMeters,
    required this.workingRadiusMeters,
    required this.hookBlockWeightTons,
  });

  final String model;
  final double capacityTons;
  final double boomLengthMeters;
  final double workingRadiusMeters;
  final double hookBlockWeightTons;
}
