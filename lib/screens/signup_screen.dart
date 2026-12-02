import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_demo/providers/auth_provider.dart';
import 'package:flutter_demo/screens/login_screen.dart';
import 'package:flutter_demo/widgets/custom_form_field.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: Text("Sign Up"), centerTitle: true),
      body: Container(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 10,
          children: [
            CircleAvatar(
              child: Icon(
                Icons.person,
                size: 70,
                color: const Color.fromARGB(255, 16, 65, 105),
                
              ),
              radius: 50,
            ),
            Text("Register", style: TextStyle(fontSize: 20, fontWeight: .bold)),
            Text(
              "Please register to Login",
              style: TextStyle(
                fontSize: 10,
                color: CupertinoColors.inactiveGray,
              ),
            ),
            Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  spacing: 5,
                  children: [
                    CustomFormField(
                      hint: "UserName",
                      icon: Icons.person,
                      controller: nameController,
                    ),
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
                    CustomFormField(
                      hint: "Phone",
                      icon: Icons.phone,
                      controller: phoneController,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: SizedBox(
                height: 40,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      provider.RequestSignUp(
                        name: nameController.text,
                        email: emailController.text,
                        password: passwordController.text,
                        phone: phoneController.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(provider.auth!.message)),
                      );
                    }
                    if (provider.auth!.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    }
                  },
                  child: Text(
                    "Sign Up",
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
                  "Already have an account",
                  style: TextStyle(color: CupertinoColors.inactiveGray),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Text(
                    "Sign in",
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
