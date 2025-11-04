import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:koza_sample/widgets/progressDots.dart';

class OnboardingScaffold extends StatefulWidget {
  const OnboardingScaffold({this.appbar, required this.child, this.fab, required this.totalPages, required this.currentPage, this.bottomNavigationBar, this.backgroundColor, this.icon, super.key});

  final Widget child;
  final AppBar? appbar;
  final FloatingActionButton? fab;
  final int totalPages;
  final int currentPage;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;
  final Icon? icon;

  @override
  State<OnboardingScaffold> createState() => _OnboardingScaffoldState();
}

class _OnboardingScaffoldState extends State<OnboardingScaffold> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: widget.appbar,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: BoxBorder.all(
                      color: Theme.of(context).colorScheme.onSecondary,
                      width: 3,
                    ),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: widget.icon ?? Icon(OctIcons.goal, size: 20),
                  ),
                ),
                SizedBox(width: 10),
                ProgressDotsWidget(totalSteps: widget.totalPages, currentStep: widget.currentPage),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(child: widget.child),
          ],
        ),
      ),
      floatingActionButton: widget.fab,
      bottomNavigationBar: widget.bottomNavigationBar,
    );
  }
}
