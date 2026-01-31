import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../viewModel/auth_view_model.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formGlobalKey = GlobalKey<FormState>();
  TextEditingController emailTextEditingController = TextEditingController();
  TextEditingController passwordTextEditingController = TextEditingController();

  AuthViewModel authViewModel = AuthViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Lottie.asset('assets/lottie/boat.json', width: 450),
              SizedBox(height: 50),

              Text(
                "Xush kelibsiz",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 6),

              Text(
                "marhamat, tizimga kiring",
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),

              Form(
                key: formGlobalKey,
                child: Column(
                  children: [
                    SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        validator: (value) => value!.isEmpty
                            ? "Email maydoni bo'sh bo'lmasin."
                            : null,
                        controller: emailTextEditingController,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text("Email"),
                        ),
                      ),
                    ),

                    SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        validator: (value) => value!.length < 8
                            ? "parol kamida 8 ta belgidan iborat bo'lishi kerak."
                            : null,
                        controller: passwordTextEditingController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text("Password"),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    SizedBox(
                      width: MediaQuery.of(context).size.width * .9,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          if (formGlobalKey.currentState!.validate()) {
                            authViewModel
                                .loginWithEmailAndPassword(
                                  emailTextEditingController.text.trim(),
                                  passwordTextEditingController.text.trim(),
                                  context,
                                )
                                .then((status) {
                                  if (status == "Login Successful") {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "You are Logged-in Successfully.",
                                        ),
                                      ),
                                    );

                                    Navigator.restorablePushNamedAndRemoveUntil(
                                      context,
                                      "/home",
                                      (route) => false,
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(status)),
                                    );
                                  }
                                });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text(
                          "Kirish",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Sizda akkaunt bormi?"),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, "/signup");
                          },
                          child: const Text("Ro'yxatdan o'tish"),
                        ),
                      ],
                    ),

                    SizedBox(height: 30),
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
