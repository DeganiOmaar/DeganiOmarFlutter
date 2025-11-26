import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("House Of Dead", style: TextStyle(fontSize: 18.sp)),
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back, size: 24.sp)),
      ),
      body: Padding(
        padding: EdgeInsets.all(10.0.w),
        child: Column(
          children: [
            Image.asset("assets/images/HouseOfDead.jpg"),
            SizedBox(height: 20.h),
            Text("Le lorem ipsum (également appelé faux-texte, lipsum, ou bolo bolo[1]) est, en imprimerie, une suite de mots sans signification utilisée à titre provisoire pour calibrer une mise en page, le texte définitif venant remplacer le faux-texte dès qu'il est prêt ou que la mise en page est achevée.", style: TextStyle(fontSize: 14.sp)),
            SizedBox(height: 20.h),

            Text("300 DT",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40.sp)),
            SizedBox(height: 40.h),

            Container(
              width: 130.w,
              height: 50.h,
              child: ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.shopping_basket, size: 20.sp),
                      Text("Acheter", style: TextStyle(fontSize: 14.sp))
                    ],
                  )),
            )
          ],
        ),
      ),
    );
  }
}