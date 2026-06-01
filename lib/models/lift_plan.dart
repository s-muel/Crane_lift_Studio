import 'crane_details.dart';
import 'load_details.dart';
import 'rigging_details.dart';

class LiftPlan {
  const LiftPlan({
    required this.clientName,
    required this.projectName,
    required this.location,
    required this.liftDescription,
    required this.loadDetails,
    required this.craneDetails,
    required this.riggingDetails,
  });

  final String clientName;
  final String projectName;
  final String location;
  final String liftDescription;
  final LoadDetails loadDetails;
  final CraneDetails craneDetails;
  final RiggingDetails riggingDetails;
}
