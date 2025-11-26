import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class itemGridView extends StatelessWidget {
  final String image;
  final String title ;
  const itemGridView({super.key,required this.image,required this.title});

  @override
  Widget build(BuildContext context) {
    return  Card(
      elevation: 6,
      child: Padding(
        padding: EdgeInsets.all(10.0.w),
        child: Column(
          children: [
            Image.asset("$image"),
           SizedBox(height: 5.h),
           Text("$title", style: TextStyle(fontSize: 14.sp))
          ],
        ),
      ),
    );
  }
}