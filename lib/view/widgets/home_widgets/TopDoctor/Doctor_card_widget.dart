import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';

class DoctorCardWidget extends StatelessWidget {
  final String name;
  final String spec;
  final int rating;
  final String location;
  final String image;

  const DoctorCardWidget({
    super.key,
    required this.name,
    required this.spec,
    required this.rating,
    required this.location,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 114,
      width: GetWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          SizedBox(width: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              image,

              width: 100,
              height: 100,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return SizedBox(
                  width: 55,
                  height: 53,
                  child: Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.broken_image, size: 55);
              },
            ),
          ),
          SizedBox(width: 20),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(),
              Text(
                name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Text(
                spec,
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
                    Icon(Icons.star, color: Color(0xff407ce2), size: 15),
                    Text(
                      '${rating.toString()}.0',
                      style: TextStyle(
                        color: Color(0xff407ce2),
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
                    location,

                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(),
            ],
          ),
        ],
      ),
    );
  }
}
