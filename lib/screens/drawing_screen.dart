import 'package:flutter/material.dart';

import '../models/lift_plan.dart';
import '../widgets/calculation_panel.dart';
import '../widgets/input_panel.dart';
import '../widgets/side_view_canvas.dart';
import '../widgets/top_view_canvas.dart';

class DrawingScreen extends StatelessWidget {
  const DrawingScreen({super.key, required this.plan});

  final LiftPlan plan;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(plan.projectName),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Export preview prepared for future PDF export.',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.picture_as_pdf_outlined),
                label: const Text('Export Preview'),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 360,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      InputPanel(plan: plan),
                      const SizedBox(height: 14),
                      CalculationPanel(plan: plan),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Card(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                        ),
                        child: const TabBar(
                          labelColor: Color(0xFF1E5AA8),
                          unselectedLabelColor: Color(0xFF475569),
                          indicatorColor: Color(0xFF1E5AA8),
                          tabs: [
                            Tab(text: 'Top View'),
                            Tab(text: 'Side View'),
                          ],
                        ),
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            TopViewCanvas(plan: plan),
                            SideViewCanvas(plan: plan),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
