import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileSettings extends StatefulWidget {
  const ProfileSettings({super.key});

  @override
  State<ProfileSettings> createState() => _ProfileSettingsState();
}

class _ProfileSettingsState extends State<ProfileSettings> {
  late String currentPassword;
  late String newPassword;
  late String address;
  GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(15.0.w),
          child: Column(
            children: [
              SizedBox(height: 40.h),
              Center(
                child: Text(
                  "Profile settings",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25.sp,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              Center(
                child: CircleAvatar(
                  radius: 140.r,
                  backgroundImage: AssetImage("assets/images/profil.png",),
                  backgroundColor: Colors.transparent,
                ),
              ),
              SizedBox(height: 30.h),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Current password",
                  hintStyle: TextStyle(color: Colors.black26, fontSize: 14.sp),
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) {
                  currentPassword = value!;
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Current password cannot be empty";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.h),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "New password",
                  hintStyle: TextStyle(color: Colors.black26, fontSize: 14.sp),
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) {
                  newPassword = value!;
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return "New password cannot be empty";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.h),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Address",
                  hintStyle: TextStyle(color: Colors.black26, fontSize: 14.sp),
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) {
                  address = value!;
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Address cannot be empty";
                  }
                  return null;
                },
              ),
              SizedBox(height: 30.h),
              SizedBox(
                width: 400.w,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (_globalKey.currentState!.validate()) {
                      _globalKey.currentState!.save();
                      // Don't save information, just validate
                    }
                  },
                  child: Text("SAVE", style: TextStyle(fontSize: 16.sp)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

