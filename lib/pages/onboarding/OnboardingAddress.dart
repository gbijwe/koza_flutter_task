import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:koza_sample/widgets/scaffolds/ForYouScaffold.dart';
import 'package:koza_sample/widgets/scaffolds/OnboardingScaffold.dart';

class OnboardingAddress extends StatefulWidget {
  const OnboardingAddress({super.key});

  @override
  State<OnboardingAddress> createState() => _OnboardingAddressState();
}

class _OnboardingAddressState extends State<OnboardingAddress> {
  late TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController(
      text: 'Flat no. 301, Della Street, street no. 390, Dallas, Texas',
    );
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      icon: Icon(Icons.location_on, size: 20),
      backgroundColor: Theme.of(context).colorScheme.secondary,
      totalPages: 3,
      currentPage: 3,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Enter your address",
              style: TextStyle(
                fontFamily: 'Optima',
                fontWeight: FontWeight.w700,
                fontSize: 30,
                // fontWeight: FontWeight.w700,
              )
            ),
            const SizedBox(height: 24),
            
            // Map placeholder
            Container(
              height: 240,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.grey[300],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    // Map background (you can replace with actual map widget)
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                        ),
                        child: Text("Map Placeholder")
                      ),
                    ),
                    
                    // Center marker
                    Center(
                      child: Icon(
                        Icons.location_on,
                        size: 60,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Label
            Text(
              'Enter complete address',
              style: GoogleFonts.ptSans(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 12),
            
            // Address TextField
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: TextField(
                controller: _addressController,
                maxLines: 3,
                style: GoogleFonts.ptSans(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
                decoration: InputDecoration(
                  hintText: 'Enter your complete address...',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            // Confirm button
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => ForYouScaffold())
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Confirm your address",
                style: GoogleFonts.ptSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}