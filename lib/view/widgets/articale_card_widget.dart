import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/favorite_controller.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/links.dart';

class ArticaleCardWidget extends StatelessWidget {
  final String title;
  final String date;
  // final int articalId;
  final String image;
  final Widget icon;
  const ArticaleCardWidget({
    super.key,
    required this.title,
    required this.date,
    // required this.articalId,
    required this.image,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      height: 67,
      width: GetWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Expanded( 
        child: Row(
          children: [
            SizedBox(width: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                'http://10.0.2.2:8000/storage/$image',
                width: 55,
                height: 53,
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 5),

                Expanded(
                  child: SizedBox(
                    width: 200,
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Text(date, style: TextStyle(fontSize: 10)),
                SizedBox(height: 7),
              ],
            ),
            Spacer(),
            icon,
            SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}
