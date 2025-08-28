import 'package:ecommerce_app/users/pages/login.dart';
import 'package:ecommerce_app/users/controllers/register_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Register = Provider.of<RegisterProvider>(context);
    return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Padding(
              padding: const EdgeInsets.only(left: 4.0, right: 4.0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 100.0),
                    child: Center(
                      child: Text(
                        'Sign up',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 40.0, left: 12, right: 12, bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Full Name', style: TextStyle(fontSize: 18)),
                        SizedBox(height: 3),
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffDFDEE0).withOpacity(0.55),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Full Name',
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: 14),
                                border: InputBorder.none,
                              ),
                              keyboardType: TextInputType.emailAddress,
                              onChanged: (value) {
                                Register.getName(value);
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 30),
                        Text('email', style: TextStyle(fontSize: 18)),
                        SizedBox(height: 3),
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffDFDEE0).withOpacity(0.55),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'email',
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: 14),
                                border: InputBorder.none,
                              ),
                              onChanged: (value) {
                                Register.getEmail(value);
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 30),
                         Container(
                          decoration: BoxDecoration(
                            color: Color(0xffDFDEE0).withOpacity(0.55),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'phone',
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: 14),
                                border: InputBorder.none,
                              ),
                              onChanged: (value) {
                                Register.getPhone(value);
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 30),
                        Text('Password', style: TextStyle(fontSize: 18)),
                        SizedBox(height: 3),
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffDFDEE0).withOpacity(0.55),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: TextFormField(
                              obscureText: true,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: 14),
                                border: InputBorder.none,
                              ),
                              onChanged: (value) {
                                Register.getPassword(value);
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 30,),
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 65,
                                child: ElevatedButton(
                                  onPressed: () => Register.register(context),
                                  child: Text(
                                    'Register',
                                    style: TextStyle(fontSize: 20,color: Colors.white),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xff1C1555),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    elevation: 0,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                       
                        Padding(
                          padding: const EdgeInsets.only(left: 90.0, top: 70),
                          child: Row(
                            children: [
                              Text('already have an account?'),
                              TextButton(
                                  onPressed: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Loginpage(),
                                        ),
                                      ),
                                  child: Text('Sign in'))
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      
    
  }
}
