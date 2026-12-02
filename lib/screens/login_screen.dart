import 'package:flutter/material.dart';
import 'package:flutter_demo/providers/auth_provider.dart';
import 'package:flutter_demo/screens/home_screen.dart';
import 'package:flutter_demo/screens/signup_screen.dart';
import 'package:flutter_demo/widgets/custom_form_field.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: Text("Sign In"), centerTitle: true),
      body: Container(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 10,
          children: [
            CircleAvatar(
              child: Icon(
                Icons.person,
                size: 70,
                color: Color.fromARGB(255, 16, 65, 105),
              ),
              radius: 50,
            ),
            Text("Login", style: TextStyle(fontSize: 20, fontWeight: .bold)),
            Text(
              "Please Sign in to continue",
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
            Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  spacing: 5,
                  children: [
                    CustomFormField(
                      hint: "Email",
                      icon: Icons.email,
                      controller: emailController,
                    ),
                    CustomFormField(
                      hint: "Password",
                      icon: Icons.lock,
                      controller: passwordController,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      provider.RequestLogIn(
                        email: emailController.text,
                        password: passwordController.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(provider.auth!.message)),
                      );
                    }
                    if (provider.auth!.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );
                    }
                  },
                  child: Text(
                    "Sign In",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: .bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 16, 65, 105),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: .center,
              spacing: 5,
              children: [
                Text(
                  "Don't have account?",
                  style: TextStyle(color: Colors.grey),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  },
                  child: Text(
                    "Sign Up",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 30, 117, 188),
                      fontSize: 10,
                      fontWeight: .bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
