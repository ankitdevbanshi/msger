import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/theme.dart';
import '../../../core/utils.dart';
import '../../../data/providers/auth_provider.dart';
import '../../ui/button.dart';
import '../../ui/input.dart';
import '../../widget/bottom_nav.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  void _signUp() async {
    setState(() {
      _isLoading = true;
    });

    final String name = _nameController.text.trim();
    final String email = _emailController.text.trim();
    final String password = _passwordController.text.trim();

    // Field Validation
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      showToast("Please fill in all fields!");
      setState(() {
        _isLoading = false;
      });
      return;
    }

    if (!validateEmail(email)) {
      showToast("Please enter a valid email address.");
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      // Call the signUp method from AuthProvider
      await Provider.of<AuthProvider>(context, listen: false).signUp(
        email: email,
        password: password,
        name: name,
      );

      // Show success message
      showAwesomeDialog(context, "Registration successful!", DialogType.success);

      // Redirect to main screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNav()),
      );
    } catch (e) {
      // Show error message
      print('-------$e');
      showAwesomeDialog(context, e.toString(), DialogType.error);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bottomBackColor,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: (MediaQuery.of(context).size.height * 0.2)-64),
                Image.asset(
                  'assets/chatlogo.png',
                  height: 180,
                  width: 180,
                ),
                const SizedBox(height: 16.0),
                const Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 16),
                InputField(
                  controller: _nameController,
                  label: "Name",
                  height: 70,
                  keyboardType: TextInputType.text,
                  obscureText: false,
                  icon: const Icon(Iconsax.user, color: Colors.white, size: 18), // IconSax for name
                ),
                const SizedBox(height: 16),
                InputField(
                  controller: _emailController,
                  label: "Email",
                  height: 70,
                  keyboardType: TextInputType.emailAddress,
                  obscureText: false,
                  icon: const Icon(Iconsax.sms, color: Colors.white, size: 18), // IconSax for email
                ),
                const SizedBox(height: 16),
                InputField(
                  controller: _passwordController,
                  label: "Password",
                  height: 70,
                  keyboardType: TextInputType.text,
                  obscureText: true,
                  icon: const Icon(Iconsax.lock, color: Colors.white, size: 18), // IconSax for password
                ),
                const SizedBox(height: 16),
                // Custom Button component
                Bouton(
                  text: "Sign Up",
                  onPressed: _isLoading ? null : _signUp,
                  isLoading: _isLoading,
                  color: AppColors.primaryColor,
                ),
                const SizedBox(height: 16.0),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  child: const Text(
                    "Already have an account? Log In",
                    style: TextStyle(color: AppColors.primaryColor),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}