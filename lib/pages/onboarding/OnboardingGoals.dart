import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:koza_sample/pages/onboarding/OnboardingBio.dart';
import 'package:koza_sample/widgets/scaffolds/OnboardingScaffold.dart';

class OnboardingGoals extends StatefulWidget {
  const OnboardingGoals({super.key});

  @override
  State<OnboardingGoals> createState() => _OnboardingGoalsState();
}

class _OnboardingGoalsState extends State<OnboardingGoals> {
  List<String> items = [
    "Housekeeping and Laundry",
    "Improve Mobility",
    "Companionship",
    "Bathing, Dressing and Hygiene",
    "Meal Prep and Eating",
    "Basic Petcare",
    "Basic medical help",
    "Others",
  ];

  // Set to store selected items
  Set<String> selectedItems = {};

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      totalPages: 3,
      currentPage: 1,
      appbar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0.0,
        leading: BackButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      fab: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => OnboardingBio(),
            ),
          );
        },
        shape: CircleBorder(),
        child: Icon(Icons.chevron_right, size: 24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "What goals do you want to achieve with your home care aid?",
            style: TextStyle(fontFamily:'Optima', fontSize: 30, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          for (String item in items) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              shape: Border(bottom: BorderSide(color: Color(0x1610051A))),
              selectedColor: Theme.of(context).colorScheme.primary,
              trailing: Checkbox(
                value: selectedItems.contains(item),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      selectedItems.add(item);
                    } else {
                      selectedItems.remove(item);
                    }
                  });
                },
              ),
              title: Text(
                item,
                style: GoogleFonts.ptSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
