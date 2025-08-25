import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class DoctorDeatilsHouresfreeWidget extends StatelessWidget {
  const DoctorDeatilsHouresfreeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        TimeSlot(time: '09:00 AM'),
        TimeSlot(time: '10:00 AM'),
        TimeSlot(time: '11:00 AM'),
        TimeSlot(time: '01:00 PM'),
        TimeSlot(time: '02:00 PM', isSelected: true),
        TimeSlot(time: '03:00 PM'),
        TimeSlot(time: '04:00 PM'),
        TimeSlot(time: '07:00 PM'),
        TimeSlot(time: '08:00 PM'),
      ],
    );
  }
}

class TimeSlot extends StatelessWidget {
  final String time;
  final bool isSelected;

  const TimeSlot({Key? key, required this.time, this.isSelected = false})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Appcolor.Blue : Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: isSelected ? null : Border.all(color: Colors.grey[300]!),
      ),
      child: Text(
        time,
        style: TextStyle(
          fontSize: 14,
          color: isSelected ? Colors.white : Colors.grey[600],
        ),
      ),
    );
  }
}
