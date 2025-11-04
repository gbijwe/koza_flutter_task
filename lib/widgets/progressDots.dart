import 'package:flutter/material.dart';

class ProgressDotsWidget extends StatefulWidget {
  const ProgressDotsWidget({required this.totalSteps, required this.currentStep,super.key});

  final int totalSteps;
  final int currentStep;

  @override
  State<ProgressDotsWidget> createState() => _ProgressDotsWidgetState();
}

class _ProgressDotsWidgetState extends State<ProgressDotsWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 1; i <= widget.totalSteps; i++) ...[
          Container(
            margin: EdgeInsets.symmetric(horizontal: 4.0),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: i <= widget.currentStep
                  ? Theme.of(context).colorScheme.onSecondary
                  : Colors.grey.withAlpha(70),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ],
    );
  }
}