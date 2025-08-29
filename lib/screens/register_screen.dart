import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    var registerProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Register Screen"), backgroundColor: Colors.blue),
      body: SingleChildScrollView(
        child: Form(
          key: registerProvider.globalKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
            child: Column(
              children: [
                // First Name
                TextFormField(
                  controller: registerProvider.firstNameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: "Enter first name",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) => value == null || value.isEmpty ? "First name is required" : null,
                ),
                SizedBox(height: 20),

                // Last Name
                TextFormField(
                  controller: registerProvider.lastNameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: "Enter last name",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) => value == null || value.isEmpty ? "Last name is required" : null,
                ),
                SizedBox(height: 20),

                // Email
                TextFormField(
                  controller: registerProvider.emailController,
                  decoration: InputDecoration(
                    labelText: "Enter email",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Email is required";
                    if (!value.contains("@")) return "Enter a valid email";
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Password
                TextFormField(
                  controller: registerProvider.passwordController,
                  decoration: InputDecoration(
                    labelText: "Enter password",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Password is required";
                    if (value.length < 3) return "Password must be at least 6 characters";
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Confirm Password
                TextFormField(
                  controller: registerProvider.confirmPasswordController,
                  decoration: InputDecoration(
                    labelText: "Confirm password",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Confirm password is required";
                    if (value != registerProvider.passwordController.text) return "Passwords do not match";
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Number
                TextFormField(
                  controller: registerProvider.numberController,
                  keyboardType: TextInputType.number,
                  maxLength: 10,
                  decoration: InputDecoration(
                    labelText: "Enter number",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Number is required";
                    if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) return "Enter a valid 10-digit number";
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Address
                TextFormField(
                  controller: registerProvider.addressController,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: "Enter address",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) => value == null || value.isEmpty ? "Address is required" : null,
                ),
                SizedBox(height: 20),

                // Gender
                TextFormField(
                  controller: registerProvider.genderController,
                  decoration: InputDecoration(
                    labelText: "Enter gender",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) => value == null || value.isEmpty ? "Gender is required" : null,
                ),
                SizedBox(height: 20),

                // Register Button
                SizedBox(
                  width: widthScreen,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(width: 1),
                      ),
                    ),
                    onPressed: () {
                      if (registerProvider.globalKey.currentState!.validate()) {
                        registerProvider.signupUserProvider(context);
                      }
                    },
                    child: Text("Register"),
                  ),
                ),

                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("You have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                      },
                      child: Text("Login", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
