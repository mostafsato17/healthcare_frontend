import 'package:flutter/material.dart';

class DoctorPfpWidget extends StatelessWidget {
  final String img;
  const DoctorPfpWidget({super.key, required this.img});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        img,
        width: 100,
        height: 100,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return SizedBox(
            width: 55,
            height: 53,
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Icon(Icons.broken_image, size: 55);
        },
      ),
    );
  }
}
