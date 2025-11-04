import 'package:flutter/material.dart';

class CategoryChipWidget extends StatefulWidget {
  const CategoryChipWidget({required this.isSelected, required this.category, super.key});

  final bool isSelected;
  final Map<String, dynamic> category;
  @override
  State<CategoryChipWidget> createState() => _CategoryChipWidgetState();
}

class _CategoryChipWidgetState extends State<CategoryChipWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: widget.isSelected ? Colors.white : Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(
          color: widget.isSelected
              ? const Color(0xffc9a87c)
              : Colors.grey[400]!,
          width: widget.isSelected ? 2 : 1.5,
        ),
      ),
      child: Icon(
        widget.category['icon'],
        color: widget.isSelected ? const Color(0xffc9a87c) : Colors.grey[600],
        size: 28,
      ),
    );
  }
}
