import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/crane_details.dart';
import '../models/lift_plan.dart';
import '../models/load_details.dart';
import '../models/rigging_details.dart';
import 'drawing_screen.dart';

class NewLiftPlanScreen extends StatefulWidget {
  const NewLiftPlanScreen({super.key});

  @override
  State<NewLiftPlanScreen> createState() => _NewLiftPlanScreenState();
}

class _NewLiftPlanScreenState extends State<NewLiftPlanScreen> {
  final _formKey = GlobalKey<FormState>();

  final _clientName = TextEditingController();
  final _projectName = TextEditingController();
  final _location = TextEditingController();
  final _liftDescription = TextEditingController();
  final _loadName = TextEditingController();
  final _loadWeight = TextEditingController();
  final _loadLength = TextEditingController();
  final _loadWidth = TextEditingController();
  final _loadHeight = TextEditingController();
  final _craneModel = TextEditingController();
  final _craneCapacity = TextEditingController();
  final _boomLength = TextEditingController();
  final _workingRadius = TextEditingController();
  final _hookBlockWeight = TextEditingController();
  final _slingType = TextEditingController();
  final _slingCapacity = TextEditingController();
  final _numberOfSlings = TextEditingController();
  final _shackleCapacity = TextEditingController();
  final _spreaderBeamCapacity = TextEditingController();

  @override
  void dispose() {
    for (final controller in [
      _clientName,
      _projectName,
      _location,
      _liftDescription,
      _loadName,
      _loadWeight,
      _loadLength,
      _loadWidth,
      _loadHeight,
      _craneModel,
      _craneCapacity,
      _boomLength,
      _workingRadius,
      _hookBlockWeight,
      _slingType,
      _slingCapacity,
      _numberOfSlings,
      _shackleCapacity,
      _spreaderBeamCapacity,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Lift Plan')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _FormSection(
                    title: 'Project Details',
                    children: [
                      _TextField(controller: _clientName, label: 'Client name'),
                      _TextField(
                        controller: _projectName,
                        label: 'Project name',
                      ),
                      _TextField(controller: _location, label: 'Location'),
                      _TextField(
                        controller: _liftDescription,
                        label: 'Lift description',
                        maxLines: 3,
                      ),
                    ],
                  ),
                  _FormSection(
                    title: 'Load Details',
                    children: [
                      _TextField(controller: _loadName, label: 'Load name'),
                      _NumberField(
                        controller: _loadWeight,
                        label: 'Load weight in tons',
                      ),
                      _NumberField(
                        controller: _loadLength,
                        label: 'Load length in meters',
                      ),
                      _NumberField(
                        controller: _loadWidth,
                        label: 'Load width in meters',
                      ),
                      _NumberField(
                        controller: _loadHeight,
                        label: 'Load height in meters',
                      ),
                    ],
                  ),
                  _FormSection(
                    title: 'Crane Details',
                    children: [
                      _TextField(controller: _craneModel, label: 'Crane model'),
                      _NumberField(
                        controller: _craneCapacity,
                        label: 'Crane capacity in tons',
                      ),
                      _NumberField(
                        controller: _boomLength,
                        label: 'Boom length in meters',
                      ),
                      _NumberField(
                        controller: _workingRadius,
                        label: 'Working radius in meters',
                      ),
                      _NumberField(
                        controller: _hookBlockWeight,
                        label: 'Hook block weight in tons',
                      ),
                    ],
                  ),
                  _FormSection(
                    title: 'Rigging Details',
                    children: [
                      _TextField(controller: _slingType, label: 'Sling type'),
                      _NumberField(
                        controller: _slingCapacity,
                        label: 'Sling capacity in tons',
                      ),
                      _NumberField(
                        controller: _numberOfSlings,
                        label: 'Number of slings',
                        wholeNumbersOnly: true,
                      ),
                      _NumberField(
                        controller: _shackleCapacity,
                        label: 'Shackle capacity in tons',
                      ),
                      _NumberField(
                        controller: _spreaderBeamCapacity,
                        label: 'Spreader beam capacity in tons',
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.engineering),
                      label: const Text('Generate Lift Drawing'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fix the highlighted fields.')),
      );
      return;
    }

    final plan = LiftPlan(
      clientName: _clientName.text.trim(),
      projectName: _projectName.text.trim(),
      location: _location.text.trim(),
      liftDescription: _liftDescription.text.trim(),
      loadDetails: LoadDetails(
        name: _loadName.text.trim(),
        weightTons: _doubleValue(_loadWeight),
        lengthMeters: _doubleValue(_loadLength),
        widthMeters: _doubleValue(_loadWidth),
        heightMeters: _doubleValue(_loadHeight),
      ),
      craneDetails: CraneDetails(
        model: _craneModel.text.trim(),
        capacityTons: _doubleValue(_craneCapacity),
        boomLengthMeters: _doubleValue(_boomLength),
        workingRadiusMeters: _doubleValue(_workingRadius),
        hookBlockWeightTons: _doubleValue(_hookBlockWeight),
      ),
      riggingDetails: RiggingDetails(
        slingType: _slingType.text.trim(),
        slingCapacityTons: _doubleValue(_slingCapacity),
        numberOfSlings: _doubleValue(_numberOfSlings).round(),
        shackleCapacityTons: _doubleValue(_shackleCapacity),
        spreaderBeamCapacityTons: _doubleValue(_spreaderBeamCapacity),
      ),
    );

    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => DrawingScreen(plan: plan)));
  }

  double _doubleValue(TextEditingController controller) {
    return double.parse(controller.text.trim());
  }
}

class _FormSection extends StatelessWidget {
  const _FormSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 720;
                return Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    for (final child in children)
                      SizedBox(
                        width: isWide
                            ? (constraints.maxWidth - 16) / 2
                            : constraints.maxWidth,
                        child: child,
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TextField extends StatelessWidget {
  const _TextField({
    required this.controller,
    required this.label,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String label;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      maxLines: maxLines,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '$label is required';
        }
        return null;
      },
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.label,
    this.wholeNumbersOnly = false,
  });

  final TextEditingController controller;
  final String label;
  final bool wholeNumbersOnly;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          wholeNumbersOnly ? RegExp(r'[0-9]') : RegExp(r'[0-9.]'),
        ),
      ],
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '$label is required';
        }
        final number = double.tryParse(value.trim());
        if (number == null || number <= 0) {
          return 'Enter a valid positive number';
        }
        if (wholeNumbersOnly && number % 1 != 0) {
          return 'Enter a whole number';
        }
        return null;
      },
    );
  }
}
