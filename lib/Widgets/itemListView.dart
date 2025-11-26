import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class itemListView extends StatelessWidget {
  final String image;
  final String title ;
  const itemListView({super.key,required this.image,required this.title});

  @override
  Widget build(BuildContext context) {
    return  Card(
      elevation: 6,
      child: Padding(
        padding: EdgeInsets.all(10.0.w),
        child: Column(
          children: [
            Image.asset("$image"),
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("$title",style: TextStyle(
                      fontSize: 25.sp,
                      fontWeight: FontWeight.bold
                  ),),
                  Icon(Icons.star,color: Colors.amber, size: 24.sp)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}