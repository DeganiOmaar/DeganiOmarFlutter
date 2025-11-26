import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  late String email;
  late String username;
  late String password;
  GlobalKey<FormState> _globalKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key:_globalKey ,
        child: Padding(
          padding: EdgeInsets.all(15.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Center(child: Image.asset("assets/images/logo.png",width: 200.w)),
              SizedBox(height: 20.h),
              Text("Sign Up",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25.sp)),
              SizedBox(height: 20.h),

              TextFormField(
                decoration: InputDecoration(
                  hintText: "Username",
                  hintStyle: TextStyle(color: Colors.black26, fontSize: 14.sp),
                  border: OutlineInputBorder()
                ),
                onSaved: (value){
                  username=value!;
                },
                validator: (value){
                  if(value!.isEmpty){
                    return "username cannot be empty";
                  }
                },
              ),
              SizedBox(height: 20.h),

              TextFormField(
                decoration: InputDecoration(
                    hintText: "Email",
                    hintStyle: TextStyle(color: Colors.black26, fontSize: 14.sp),
                    border: OutlineInputBorder()
                ),
                onSaved: (value){
                  email=value!;
                },
                validator: (value){
                  if(value!.isEmpty){
                    return "email cannot be empty";
                  }
                },
              ),
              SizedBox(height: 20.h),

              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                    hintText: "Password",
                    hintStyle: TextStyle(color: Colors.black26, fontSize: 14.sp),
                    border: OutlineInputBorder()
                ),
                onSaved: (value){
                  password=value!;
                },
                validator: (value){
                  if(value!.isEmpty){
                    return "password cannot be empty";
                  }
                },
              ),
              SizedBox(height: 20.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text("Already have an account?", style: TextStyle(fontSize: 14.sp)),
                  SizedBox(width: 10.w),
                  Icon(Icons.arrow_forward_rounded,color: Colors.deepOrange, size: 20.sp)
                ],
              ),
              SizedBox(height: 20.h),

              SizedBox(
                width: 400.w,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white
                  ),
                    onPressed: (){
                    if(_globalKey.currentState!.validate()){
                      _globalKey.currentState!.save();
                      showDialog(context: context, builder: (context){
                        return AlertDialog(
                          title: Text("Informations", style: TextStyle(fontSize: 18.sp)),
                          content: Text("Welcome $username", style: TextStyle(fontSize: 14.sp)),
                        );
                      });
                    }

                    },
                    child: Text("SIGN UP", style: TextStyle(fontSize: 16.sp))),
              )

            ],
          ),
        ),
      ),
    );
  }
}