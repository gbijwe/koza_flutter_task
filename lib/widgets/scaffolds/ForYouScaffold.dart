import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:koza_sample/widgets/cards/caregiverCard.dart';
import 'package:koza_sample/widgets/chips/DropDownFilterChips.dart';
import 'package:koza_sample/widgets/chips/categoryChips.dart';

class ForYouScaffold extends StatefulWidget {
  const ForYouScaffold({super.key});

  @override
  State<ForYouScaffold> createState() => _ForYouScaffoldState();
}

class _ForYouScaffoldState extends State<ForYouScaffold> {
  int _selectedCategoryIndex = 2;

  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.people_outline, 'label': 'Companionship'},
    {'icon': Icons.cleaning_services_outlined, 'label': 'Cleaning'},
    {'icon': Icons.soup_kitchen_outlined, 'label': 'Cooking'},
    {'icon': Icons.family_restroom_outlined, 'label': 'Childcare'},
    {'icon': Icons.local_hospital_outlined, 'label': 'Medical'},
    {'icon': Icons.person_outline, 'label': 'Personal'},
  ];

  final List<Map<String, dynamic>> _caregivers = [
    {
      'name': 'Jill Took',
      'location': 'Boston, MA',
      'rate': '\$20/hr',
      'image':
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400',
      'verified': true,
    },
  ];

  int _currentCardIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Hello, ',
                            style: TextStyle(
                              fontFamily: 'Optima',
                              fontSize: 22,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            'Gitesh',
                            style: TextStyle(
                              fontFamily: 'Optima',
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Welcome to Koza',
                        style: GoogleFonts.ptSans(
                          fontSize: 16,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    DropDownFilterChipWidget(label: 'Budget', isSelected: true),
                    const SizedBox(width: 12),
                    DropDownFilterChipWidget(
                      label: 'Location',
                      isSelected: false,
                    ),
                    const SizedBox(width: 12),
                    DropDownFilterChipWidget(
                      label: 'Gender',
                      isSelected: false,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Category Icons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_categories.length, (index) {
                  final category = _categories[index];
                  final isSelected = index == _selectedCategoryIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategoryIndex = index;
                      });
                    },
                    child: CategoryChipWidget(
                      isSelected: isSelected,
                      category: category,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),

              // Card Stack
              Expanded(
                child: Stack(
                  children: [
                    if (_currentCardIndex < _caregivers.length)
                      CaregiverCard(caregiver: _caregivers[_currentCardIndex]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(color: Colors.black),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const SizedBox(width: 10),
          _buildNavItem(Icons.home_outlined, true),
          _buildNavItem(Bootstrap.heart, false),
          _buildNavItem(Bootstrap.calendar, false),
          _buildNavItem(Icons.person_outline, false),
          const SizedBox(width: 10),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, bool isSelected) {
    return Icon(
      icon,
      color: isSelected
          ? Theme.of(context).colorScheme.primary
          : Colors.grey[400],
      size: 28,
    );
  }
}
