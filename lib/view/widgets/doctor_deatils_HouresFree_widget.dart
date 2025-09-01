import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class TimeSlotWidget extends StatelessWidget {
  final String time;
  final bool isSelected;
  final bool isLocked;

  const TimeSlotWidget({
    Key? key,
    required this.time,
    this.isSelected = false,
    this.isLocked = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Appcolor.Blue : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isSelected ? Appcolor.Blue : Appcolor.IightBlue,
          width: 1.5,
        ),
      ),
      child: Text(
        time,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color:
              isLocked
                  ? Appcolor.IightBlue
                  : (isSelected ? Colors.white : Colors.black),
        ),
      ),
    );
  }
}
