import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttersc2/screens/profile.dart';
import 'package:fluttersc2/screens/signup.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  late String email;
  late String password;
  GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(15.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Center(
                child: Image.asset(
                  "assets/images/logo.png",
                  width: 200.w,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Sign In",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25.sp),
              ),
              SizedBox(height: 20.h),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "email",
                  hintStyle: TextStyle(color: Colors.black26, fontSize: 14.sp),
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) {
                  email = value!;
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return "email cannot be empty";
                  }
                  if (!_isValidEmail(value)) {
                    return "email format is not valid";
                  }
                },
              ),
              SizedBox(height: 20.h),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "password",
                  hintStyle: TextStyle(color: Colors.black26, fontSize: 14.sp),
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) {
                  password = value!;
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return "password cannot be empty";
                  }
                  if (value.length <= 6) {
                    return "password must be more than 6 characters";
                  }
                },
              ),
              SizedBox(height: 20.h),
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
                      // Navigate to MyFilmsListView if email is valid and password > 6 characters
                      if (_isValidEmail(email) && password.length > 6) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileSettings(),
                          ),
                        );
                      }
                    }
                  },
                  child: Text("SIGN IN", style: TextStyle(fontSize: 16.sp)),
                ),
              ),
              SizedBox(height: 10.h),
              SizedBox(
                width: 400.w,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange.shade700,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUp(),
                      ),
                    );
                  },
                  child: Text("CREATE AN ACCOUNT", style: TextStyle(fontSize: 16.sp)),
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      // Clickable but no navigation
                    },
                    child: Row(
                      children: [
                        Text(
                          "Forgot password?",
                          style: TextStyle(color: Colors.black87, fontSize: 14.sp),
                        ),
                        SizedBox(width: 5.w),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.deepOrange,
                          size: 20.sp,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

