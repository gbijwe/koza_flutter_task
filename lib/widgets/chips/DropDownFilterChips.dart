import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DropDownFilterChipWidget extends StatefulWidget {
  const DropDownFilterChipWidget({required this.label, this.isSelected = false, super.key});

  final String label;
  final bool isSelected;

  @override
  State<DropDownFilterChipWidget> createState() => _DropDownFilterChipWidgetState();
}

class _DropDownFilterChipWidgetState extends State<DropDownFilterChipWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: widget.isSelected ? const Color(0xfff3eadd) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: widget.isSelected
            ? Border.all(color: const Color(0xffc9a87c), width: 1.5)
            : Border.all(color: Colors.grey.withAlpha(70), width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.label,
            style: GoogleFonts.ptSans(
              fontSize: 16,
              fontWeight: widget.isSelected ? FontWeight.w600 : FontWeight.w500,
              color: widget.isSelected ? Colors.black : Colors.black.withAlpha(80),
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}