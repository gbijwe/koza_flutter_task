import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:koza_sample/pages/onboarding/OnboardingAddress.dart';
import 'package:koza_sample/widgets/scaffolds/ForYouScaffold.dart';
import 'package:koza_sample/widgets/scaffolds/OnboardingScaffold.dart';

class OnboardingBio extends StatefulWidget {
  const OnboardingBio({super.key});

  @override
  State<OnboardingBio> createState() => _OnboardingBioState();
}

class _OnboardingBioState extends State<OnboardingBio> {
  late TextEditingController _bioController;
  late TextEditingController _customHobbyController;
  int _wordCount = 0;

  final List<String> _allHobbies = [
    'Listening to music',
    'Outdoor games',
    'Singing',
    'Dancing',
    'Swimming',
    'Workout',
    'Gaming',
    'Trekking',
  ];

  final Set<String> _selectedHobbies = {};

  String _selectedLanguage = 'English';
  final List<String> _languages = ['English', 'Hindi', 'Marathi'];

  final String _sampleBio =
      "A compassionate and dedicated caregiver with a strong background in providing personalized care. Skilled in patience, empathy, communication, and time management, with basic medical knowledge and the ability to remain calm under pressure.";
  @override
  void initState() {
    super.initState();
    _bioController = TextEditingController(text: _sampleBio);
    _customHobbyController = TextEditingController();
    _wordCount = _sampleBio.split(' ').length;
    _bioController.addListener(_updateWordCount);
  }

  @override
  void dispose() {
    _bioController.removeListener(_updateWordCount);
    _bioController.dispose();
    _customHobbyController.dispose();
    super.dispose();
  }

  void _updateWordCount() {
    setState(() {
      _wordCount = _bioController.text.split(' ').length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      totalPages: 3,
      currentPage: 2,
      appbar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0.0,
        leading: BackButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Write about your bio",
              style: TextStyle(
                fontFamily: 'Optima',
                fontSize: 30,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            // intro section here
            const Text(
              'Write about your intro',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Color(0xFFE0E0E0)),
              ),
              child: TextField(
                controller: _bioController,
                maxLines: 7,
                maxLength: 500,
                style: TextStyle(color: Colors.grey[700]),
                decoration: InputDecoration(
                  hintText: 'Tell us about yourself...',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  counterText: "",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${500-_wordCount} words left',
                style: TextStyle(color: Colors.grey[500], fontSize: 12),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Hobbies',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 8),
            // Hobbies chips
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Color(0xFFE0E0E0)),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4.0,
                      vertical: 12.0,
                    ),
                    child: Wrap(
                      spacing: 8.0, 
                      runSpacing: 8.0,
                      children: _allHobbies.map((hobby) {
                        final bool isSelected = _selectedHobbies.contains(
                          hobby,
                        );
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                _selectedHobbies.remove(hobby);
                                if (!_allHobbies.contains(hobby)) {
                                  _allHobbies.remove(hobby);
                                }
                              } else {
                                _selectedHobbies.add(hobby);
                              }
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xfff3eadd)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: Colors.grey, width: 1),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  hobby,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  isSelected ? Icons.remove : Icons.add,
                                  size: 16,
                                  color: Colors.black,
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  TextField(
                    controller: _customHobbyController,
                    onSubmitted: (value) {
                      if (value.trim().isNotEmpty) {
                        setState(() {
                          _allHobbies.add(value.trim());
                          _selectedHobbies.add(value.trim());
                          _customHobbyController.clear();
                        });
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Write your own...',
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Your comfortable language',
              style: GoogleFonts.ptSans(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _selectedLanguage,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
              icon: const Icon(Icons.keyboard_arrow_down),
              items: _languages.map((String language) {
                return DropdownMenuItem<String>(
                  value: language,
                  child: Text(
                    language,
                    style: GoogleFonts.ptSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedLanguage = newValue!;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => OnboardingAddress()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                minimumSize: Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text("Done", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
