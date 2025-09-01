import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class DoctorNameInfoWidegt extends StatelessWidget {
  final String name;
  final String specialty;
  final String rating;
  const DoctorNameInfoWidegt({
    super.key,
    required this.name,
    required this.specialty,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(),
        Text(
          name,
          // controller.doctorDetails[0]['doctor_name'],
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Text(
          specialty,

          // controller.doctorDetails[0]['specialty'],
          style: TextStyle(
            fontWeight: FontWeight.normal,
            color: Colors.grey,
            fontSize: 15,
          ),
        ),
        Container(
          height: 18,
          width: 40,
          color: Color(0xffdfe9fa),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.star, color: Appcolor.Blue, size: 15),
              Text(
                rating,
                // controller.doctorDetails[0]['rating'].toStringAsFixed(1),
                style: TextStyle(
                  color: Appcolor.Blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),

        Row(
          children: [
            Icon(Icons.location_on, size: 15, color: Colors.grey),
            Text(
              "800m away",

              style: TextStyle(
                fontWeight: FontWeight.normal,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        SizedBox(),
      ],
    );
  }
}
