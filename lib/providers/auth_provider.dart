import 'package:auth_sign_log_api/screens/home_screen.dart';
import 'package:auth_sign_log_api/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/login_screen.dart';

class AuthProvider with ChangeNotifier {
  /// Login controller and globalKey
  final loginGlobalKey = GlobalKey<FormState>();
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();

  /// Current user login firstName and lastName
  String firstName = "";
  String lastName = "";

  /// Register controller and globalKey
  final globalKey = GlobalKey<FormState>();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  /// Signup user
  Future<void> signupUserProvider(BuildContext context) async {
    var signUpData = {
      "first_name": firstNameController.text.trim(),
      "last_name": lastNameController.text.trim(),
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "number": numberController.text.trim(),
      "address": addressController.text.trim(),
      "gender": genderController.text.trim().toLowerCase(),
    };

    var response = await ApiService.signupUserFromApi(signUpData);

    if (response != null) {
      if (response.status == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('first_name', response.firstName ?? "");
        await prefs.setString('last_name', response.lastName ?? "");
        await currentUserDetails();
        // notifyListeners();
        // Success
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(response.message!)));

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      } else {
        // API returned errors
        if (response.errors != null) {
          if (response.errors!.containsKey('email')) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(response.errors!['email']!.join(", "))),
            );
          } else {
            // baki errors
            response.errors!.forEach((field, messages) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(messages.join(", "))));
            });
          }
        }
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Network error, please try again.")),
      );
    }
  }

  /// Login user
  Future<void> loginUserProvider(BuildContext context) async {
    var loginUser = {
      "email": loginEmailController.text.toString().trim(),
      "password": loginPasswordController.text.toString().trim(),
    };

    var response = await ApiService.loginUserFromApi(loginUser);
    if(response != null){
      if(response.status == true){
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('first_name', response.firstName ?? "");
        await prefs.setString('last_name', response.lastName ?? "");
        await prefs.setString('email', response.email ?? "");
        await prefs.setString('token', response.accessToken ?? "");
        await loginStatus(true);
        await currentUserDetails();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message!)),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      } else {
        // 👇 yaha pe direct API ka message dikhayenge
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message ?? "Invalid email or password")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Network error, please try again.")),
      );
    }
  }

  /// Current user login and signup data show at homePage
  Future<void> currentUserDetails() async {
    final prefs = await SharedPreferences.getInstance();
    firstName = prefs.getString('first_name') ?? "";
    lastName = prefs.getString('last_name') ?? "";
    notifyListeners();
  }
  /// User login and logout status ki user abhi login kiya hai ya logout
  Future<void> loginStatus(bool status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('loginStatus', status );
    notifyListeners();
  }
  /// Splash screen check user ko login karna hai kya logout
  Future<void> checkApplicationUserLoginAndLogout(BuildContext context) async {
    await currentUserDetails();
    final prefs = await SharedPreferences.getInstance();
    bool status = prefs.getBool('loginStatus') ?? false;
    if(status){
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => HomeScreen(),), (route) => false,);
    }else{
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen(),), (route) => false,);
    }
  }

}
