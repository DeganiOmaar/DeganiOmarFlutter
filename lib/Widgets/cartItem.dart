import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  const CardWidget({super.key, required this.imagePath, required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          // add border radius to the image
          
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0.r),
            child: Image.asset(
              imagePath,
              width: 100.w,
              height: 100.h,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 10.w),
        
          Text(
            title,
            style: TextStyle(fontSize: 14.sp, color: Colors.black, fontWeight: FontWeight.bold, ),
          ),
         Spacer(),
         IconButton(onPressed: (){}, icon: Icon(Icons.delete, color: Colors.red, size: 24.sp))
        ],
      ),
    );
  }
}