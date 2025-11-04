import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:icons_plus/icons_plus.dart';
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
                      _buildCaregiverCard(_caregivers[_currentCardIndex]),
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

  Widget _buildCaregiverCard(Map<String, dynamic> caregiver) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(caregiver['image']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
            
                // Gradient Overlay
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                      stops: const [0.5, 1.0],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content
          Column(
            children: [
              // Top Actions
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (caregiver['verified'] == true)
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: null,
                          ),
                          Icon(
                            Icons.verified,
                            color: Colors.green,
                            fill: 1,
                            size: 40,
                          ),
                        ],
                      )
                    else
                      const SizedBox(width: 44),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1),
                        // borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Icon(
                        Icons.favorite_border,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Bottom Info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // close button
                  Transform.translate(
                    offset: Offset(-16, 16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xfff5f0e8),
                        shape: BoxShape.circle,
                        // border: Border.all(color: Colors.black, width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            offset: Offset(0, 4),
                            blurRadius: 4,
                            // spreadRadius: 10
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.black,
                        size: 32,
                      ),
                    ),
                  ),
                  // booking details
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          caregiver['name'],
                          style: TextStyle(
                            fontFamily: 'Optima',
                            fontSize: 22,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          caregiver['location'],
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          caregiver['rate'],
                          style: TextStyle(
                            fontFamily: 'Optima',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.calendar_today, size: 20),
                          label: const Text(
                            'Book',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Close Button
          // Positioned(
          //   left: -16,
          //   bottom: -16,
          //   child: GestureDetector(
          //     onTap: () {
          //       // setState(() {
          //       //   if (_currentCardIndex < _caregivers.length - 1) {
          //       //     _currentCardIndex++;
          //       //   }
          //       // });
          //     },
          //     child: null,
          //   ),
          // ),
        ],
      ),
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
