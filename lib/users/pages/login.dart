import 'package:ecommerce_app/users/pages/register_page.dart';
import 'package:ecommerce_app/users/controllers/login_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginProvider>(
      builder: (context, loginProvider, _) {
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
                        'Sign in',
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
                        top: 100.0, left: 12, right: 12, bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Email', style: TextStyle(fontSize: 18)),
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
                                labelText: 'Email',
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: 14),
                                border: InputBorder.none,
                              ),
                              keyboardType: TextInputType.emailAddress,
                              onChanged: (value) {
                                loginProvider.getEmail(value);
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
                                loginProvider.getPassword(value);
                              },
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {},
                              child: const Text('Forget password'),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 65,
                                child: ElevatedButton(
                                  onPressed: () => loginProvider.login(context),
                                  child: Text(
                                    'Login',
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
                        SizedBox(height: 45),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 100.0),
                              child: Container(
                                width: 55,
                                height: 1,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(width: 7),
                            Text(
                              'Sign in with',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xff1C1555),
                              ),
                            ),
                            SizedBox(width: 7),
                            Container(
                              width: 55,
                              height: 1,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            SizedBox(width: 8),
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            SizedBox(width: 8),
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 90.0, top: 100),
                          child: Row(
                            children: [
                              Text('Don\'t have any account?'),
                              TextButton(
                                  onPressed: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => RegisterPage(),
                                        ),
                                      ),
                                  child: Text('Sign up'))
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
      },
    );
  }
}
