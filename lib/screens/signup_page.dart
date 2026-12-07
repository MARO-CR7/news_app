import 'package:flutter/material.dart';
import 'package:news_app/providers/auth_provider.dart';
import 'package:news_app/screens/login_page.dart';
import 'package:news_app/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Text("Sign Up"),

              CustomTextField(
                controller: nameController,
                label: "Name",
                hint: "User Name",
                prefixIcon: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Chaeck Your Name";
                  }
                },
              ),

              CustomTextField(
                controller: phoneController,
                label: "Phone Number",
                hint: "your Number",
                prefixIcon: Icons.phone,
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      value.length > 11 ||
                      value.length < 11) {
                    return "Chaeck Your Phone";
                  }
                },
              ),

              CustomTextField(
                controller: emailController,
                label: "Email",
                hint: "...@gmail.com",
                prefixIcon: Icons.email,
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      !value.contains("@gmail.com")) {
                    return "Chaeck Your Email";
                  }
                },
              ),

              CustomTextField(
                controller: passwordController,
                label: "Password",
                hint: "User Name",
                prefixIcon: Icons.lock,
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 8) {
                    return "Chaeck Your Password";
                  }
                },
              ),

              ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    final success = await context
                        .read<AuthProvider>()
                        .signUpProvider(
                          name: nameController.text,
                          phone: phoneController.text,
                          email: emailController.text,
                          password: passwordController.text,
                        );

                        if(success) {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
                        }
                  }
                },
                child: Text("Sign Up"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
