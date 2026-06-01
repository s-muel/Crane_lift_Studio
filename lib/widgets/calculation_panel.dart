import 'package:flutter/material.dart';

import '../models/lift_plan.dart';
import '../services/lift_calculation_service.dart';

class CalculationPanel extends StatelessWidget {
  CalculationPanel({super.key, required this.plan})
    : summary = const LiftCalculationService().calculate(plan);

  final LiftPlan plan;
  final LiftCalculationSummary summary;

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (summary.status) {
      LiftStatus.safe => const Color(0xFF15803D),
      LiftStatus.warning => const Color(0xFFB7791F),
      LiftStatus.danger => const Color(0xFFB91C1C),
    };

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Calculation Summary',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 12),
            _CalcRow(
              label: 'Load weight',
              value: '${summary.loadWeightTons.toStringAsFixed(2)} t',
            ),
            _CalcRow(
              label: 'Hook block weight',
              value: '${summary.hookBlockWeightTons.toStringAsFixed(2)} t',
            ),
            _CalcRow(
              label: 'Total lift weight',
              value: '${summary.totalLiftWeightTons.toStringAsFixed(2)} t',
            ),
            _CalcRow(
              label: 'Crane capacity',
              value: '${summary.craneCapacityTons.toStringAsFixed(2)} t',
            ),
            _CalcRow(
              label: 'Capacity used',
              value: '${summary.percentageOfCapacity.toStringAsFixed(1)}%',
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.10),
                border: Border.all(color: statusColor),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Status: ${summary.status.label}',
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CalcRow extends StatelessWidget {
  const _CalcRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
