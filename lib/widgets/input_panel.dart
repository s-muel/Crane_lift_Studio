import 'package:flutter/material.dart';

import '../models/lift_plan.dart';

class InputPanel extends StatelessWidget {
  const InputPanel({super.key, required this.plan});

  final LiftPlan plan;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Heading(title: 'Lift Plan Details'),
            _DetailRow(label: 'Client', value: plan.clientName),
            _DetailRow(label: 'Project', value: plan.projectName),
            _DetailRow(label: 'Location', value: plan.location),
            _DetailRow(label: 'Description', value: plan.liftDescription),
            const Divider(height: 28),
            _Heading(title: 'Load'),
            _DetailRow(label: 'Name', value: plan.loadDetails.name),
            _DetailRow(
              label: 'Weight',
              value: '${plan.loadDetails.weightTons.toStringAsFixed(2)} t',
            ),
            _DetailRow(
              label: 'Dimensions',
              value:
                  '${plan.loadDetails.lengthMeters} x ${plan.loadDetails.widthMeters} x ${plan.loadDetails.heightMeters} m',
            ),
            const Divider(height: 28),
            _Heading(title: 'Crane'),
            _DetailRow(label: 'Model', value: plan.craneDetails.model),
            _DetailRow(
              label: 'Capacity',
              value: '${plan.craneDetails.capacityTons.toStringAsFixed(2)} t',
            ),
            _DetailRow(
              label: 'Boom length',
              value:
                  '${plan.craneDetails.boomLengthMeters.toStringAsFixed(2)} m',
            ),
            _DetailRow(
              label: 'Radius',
              value:
                  '${plan.craneDetails.workingRadiusMeters.toStringAsFixed(2)} m',
            ),
            const Divider(height: 28),
            _Heading(title: 'Rigging'),
            _DetailRow(
              label: 'Sling type',
              value: plan.riggingDetails.slingType,
            ),
            _DetailRow(
              label: 'Slings',
              value:
                  '${plan.riggingDetails.numberOfSlings} x ${plan.riggingDetails.slingCapacityTons.toStringAsFixed(2)} t',
            ),
            _DetailRow(
              label: 'Shackle',
              value:
                  '${plan.riggingDetails.shackleCapacityTons.toStringAsFixed(2)} t',
            ),
            _DetailRow(
              label: 'Spreader',
              value:
                  '${plan.riggingDetails.spreaderBeamCapacityTons.toStringAsFixed(2)} t',
            ),
          ],
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: const Color(0xFF1E293B),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 102,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Color(0xFF1E293B)),
            ),
          ),
        ],
      ),
    );
  }
}
