import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class DoctorDeatilsDaysWidget extends StatelessWidget {
  const DoctorDeatilsDaysWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 24),
      height: 80,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          DateCard(day: 'Mon', date: '21'),
          DateCard(day: 'Tue', date: '22'),
          DateCard(day: 'Wed', date: '23', isSelected: true),
          DateCard(day: 'Thu', date: '24'),
          DateCard(day: 'Fri', date: '25'),
          DateCard(day: 'Sat', date: '26'),
        ],
      ),
    );
  }
}

class DateCard extends StatelessWidget {
  final String day;
  final String date;
  final bool isSelected;

  const DateCard({
    Key? key,
    required this.day,
    required this.date,
    this.isSelected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 70,
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: isSelected ? Appcolor.Blue : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: isSelected ? null : Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? Colors.white : Colors.grey[600],
            ),
          ),
          SizedBox(height: 4),
          Text(
            date,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
