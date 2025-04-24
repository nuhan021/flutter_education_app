import 'package:flutter/material.dart';

import '../../../../core/resources/colours.dart';
import '../views/login_screen.dart';

class StudentSignup extends StatefulWidget {
  const StudentSignup({super.key});

  @override
  State<StudentSignup> createState() => _StudentSignupState();
}

class _StudentSignupState extends State<StudentSignup> {
  final _formKey = GlobalKey<FormState>();

  bool isObscure1 = true;
  bool isObscure2 = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 20),
        
                  // name
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Name',
        
                      fillColor: Colours.elevation,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
        
                  const SizedBox(height: 20),
        
                  // email
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Email',
        
                      fillColor: Colours.elevation,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
        
                  const SizedBox(height: 20),
        
                  // password
                  TextFormField(
                    obscureText: isObscure1 ? true : false,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      fillColor: Colours.elevation,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
        
                      suffix: InkWell(
                        onTap: () {
                          setState(() {
                            isObscure1 = !isObscure1;
                          });
                        },
                        child: Icon(
                          isObscure1
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
        
                  // password
                  TextFormField(
                    obscureText: isObscure2 ? true : false,
                    decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      fillColor: Colours.elevation,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
        
                      suffix: InkWell(
                        onTap: () {
                          setState(() {
                            isObscure2 = !isObscure2;
                          });
                        },
                        child: Icon(
                          isObscure2
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),
                    ),
                  ),
        
                  const SizedBox(height: 20),
        
                  // login button
                  Container(
                    height: 56,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colours.primary,
                    ),
        
                    child: Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
        
                  const SizedBox(height: 20),
        
                  // Already have an account?
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(width: 5),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, LoginScreen.routeName);
                        },
                        child: Text(
                          'Log In',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colours.secondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
