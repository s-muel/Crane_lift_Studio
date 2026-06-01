class RiggingDetails {
  const RiggingDetails({
    required this.slingType,
    required this.slingCapacityTons,
    required this.numberOfSlings,
    required this.shackleCapacityTons,
    required this.spreaderBeamCapacityTons,
  });

  final String slingType;
  final double slingCapacityTons;
  final int numberOfSlings;
  final double shackleCapacityTons;
  final double spreaderBeamCapacityTons;
}
