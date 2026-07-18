import 'package:flutter/material.dart';
import 'package:zuno/screens/signin_screen.dart';
import 'package:zuno/screens/home_screen.dart';
import 'package:zuno/screens/email_verification_screen.dart';
import 'package:zuno/models/user_model.dart';
import 'package:zuno/data/user_data_manager.dart';
import 'package:zuno/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart' show PlatformException;

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscureText = true;
  bool _obscureConfirmText = true;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    // Add listener to password controller to update strength indicator
    _passwordController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _obscureConfirmText = !_obscureConfirmText;
    });
  }

  // Build password strength indicator
  Widget _buildPasswordStrengthIndicator() {
    int strength = _calculatePasswordStrength(_passwordController.text);

    List<Widget> strengthIndicators = [];
    for (int i = 0; i < 5; i++) {
      strengthIndicators.add(
        Container(
          width: 20,
          height: 5,
          margin: const EdgeInsets.only(right: 2),
          decoration: BoxDecoration(
            color: i < strength
                ? (strength <= 2
                      ? Colors.red
                      : strength == 3
                      ? Colors.orange
                      : Colors.green)
                : Colors.grey[700],
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      );
    }

    String strengthText = '';
    if (strength == 0) {
      strengthText = '';
    } else if (strength <= 2)
      strengthText = 'Weak';
    else if (strength == 3)
      strengthText = 'Medium';
    else if (strength >= 4)
      strengthText = 'Strong';

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: strengthIndicators,
        ),
        if (strength > 0)
          Container(
            alignment: Alignment.centerLeft,
            child: Text(
              strengthText,
              style: TextStyle(
                color: strength <= 2
                    ? Colors.red
                    : strength == 3
                    ? Colors.orange
                    : Colors.green,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }

  // Validate email addresses from approved providers
  bool _isValidEmail(String email) {
    // Convert to lowercase for consistent checking
    final lowerEmail = email.toLowerCase();

    // List of valid email domains
    final validDomains = [
      'gmail.com',
      'yahoo.com',
      'yahoo.co.uk',
      'yahoo.fr',
      'yahoo.de',
      'yahoo.in',
      'yahoo.ca',
      'yahoo.com.au',
      'yahoo.co.jp',
      'yahoo.es',
      'yahoo.it',
      'outlook.com',
      'hotmail.com',
      'live.com',
      'msn.com',
      'microsoft.com',
      'facebook.com',
      'protonmail.com',
      'proton.me',
      'pm.me',
      'twitter.com',
      'x.com', // Twitter's new domain
    ];

    // Check if email matches standard email format
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(lowerEmail)) {
      return false;
    }

    // Extract domain from email
    final domain = lowerEmail.split('@').last;

    // Check if domain is in our approved list
    return validDomains.contains(domain);
  }

  // Calculate password strength score (0-4)
  int _calculatePasswordStrength(String password) {
    int strength = 0;

    // Check minimum length
    if (password.length >= 8) strength++;

    // Check for uppercase letter
    if (RegExp(r'[A-Z]').hasMatch(password)) strength++;

    // Check for lowercase letter
    if (RegExp(r'[a-z]').hasMatch(password)) strength++;

    // Check for digit
    if (RegExp(r'[0-9]').hasMatch(password)) strength++;

    // Check for special character
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>\[\]\\/+=_-]').hasMatch(password)) {
      strength++;
    }

    return strength;
  }

  // Validate password strength - requires uppercase, lowercase, number, special character
  bool _isStrongPassword(String password) {
    // Check minimum length
    if (password.length < 8) {
      return false;
    }

    // Check for at least one uppercase letter
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return false;
    }

    // Check for at least one lowercase letter
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return false;
    }

    // Check for at least one digit
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return false;
    }

    // Check for at least one special character
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>\[\]\\/+=_-]').hasMatch(password)) {
      return false;
    }

    return true;
  }

  void _handleSignUp() async {
    // Simple validation
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Validate email format and provider
    if (!_isValidEmail(_emailController.text.trim())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please use a valid email address (Gmail, Yahoo, Outlook, etc.)',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Check password strength with enhanced security requirements
    if (!_isStrongPassword(_passwordController.text)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Password must be at least 8 characters and include uppercase, lowercase, number, and special character',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Validate email format and provider
    if (!_isValidEmail(_emailController.text.trim())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please use a valid email address (Gmail, Yahoo, Outlook, etc.)',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // Register with Firebase
      UserModel? user = await _authService.registerWithEmailAndPassword(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      if (user != null) {
        UserDataManager().setCurrentUser(user);

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account created successfully'),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate to email verification screen after successful sign up
        // Using pushAndRemoveUntil to prevent going back to auth screens
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const EmailVerificationScreen(),
          ),
          (route) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      String message = 'An error occurred during sign up';
      if (e.code == 'email-already-in-use') {
        message = 'This email is already registered';
      } else if (e.code == 'email-reserved-after-deletion') {
        message =
            'This email was previously used and is temporarily reserved. Please use a different email or contact support if you need to reuse this email.';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email address';
      } else if (e.code == 'operation-not-allowed') {
        message = 'Email/password accounts are not enabled';
      } else if (e.code == 'weak-password') {
        message = 'Password is too weak';
      } else if (e.code == 'network-request-failed') {
        message = 'No Internet Connection';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
    } catch (e) {
      String message = 'An error occurred during sign up';
      // Check if it's a network error
      if (e.toString().contains('SocketException') ||
          e.toString().contains('Network') ||
          e.toString().contains('internet')) {
        message = 'No Internet Connection';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
      print('Sign up error: $e');
    }
  }

  void _handleGoogleSignUp() async {
    try {
      // Clear Google Sign-In cache before signing up
      await _authService.clearGoogleSignInCache();

      UserModel? user = await _authService.signInWithGoogle();

      if (user != null) {
        UserDataManager().setCurrentUser(user);

        // Check if email is verified (for email/password accounts)
        // Google accounts are already verified by Google
        final firebaseUser = FirebaseAuth.instance.currentUser;
        if (firebaseUser != null &&
            !firebaseUser.emailVerified &&
            firebaseUser.providerData.any(
              (provider) => provider.providerId == 'password',
            )) {
          // Navigate to email verification screen if email is not verified for email/password accounts
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const EmailVerificationScreen(),
            ),
            (route) => false,
          );
          return;
        }

        // Navigate to home screen after successful Google sign up
        // Using pushAndRemoveUntil to prevent going back to auth screens
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (route) => false,
        );
      } else {
        // User canceled the sign-up
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Google sign up was canceled'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      String message = 'An error occurred during Google sign up';
      if (e.code == 'account-exists-with-different-credential') {
        message =
            'An account already exists with the same email but different sign-in credentials';
      } else if (e.code == 'invalid-credential') {
        message = 'The credential received is malformed or has expired';
      } else if (e.code == 'operation-not-allowed') {
        message = 'Google sign-in is not enabled in Firebase';
      } else if (e.code == 'user-disabled') {
        message = 'This user account has been disabled';
      } else {
        message = 'Firebase Auth Error: ${e.message}';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
      print('Google sign up Firebase error: ${e.code} - ${e.message}');
    } on PlatformException catch (e) {
      String message = 'An error occurred during Google sign up';
      if (e.code == 'sign_in_failed') {
        if (e.message?.contains('DEVELOPER_ERROR') == true) {
          message =
              'DEVELOPER_ERROR: Check your SHA-1 fingerprint and Google Sign-In configuration';
        } else if (e.message?.contains('INVALID_ACCOUNT') == true) {
          message = 'INVALID_ACCOUNT: The account is not valid';
        } else if (e.message?.contains('NETWORK_ERROR') == true ||
            e.message?.contains('network') == true ||
            e.message?.contains('internet') == true) {
          message = 'No Internet Connection';
        } else if (e.message?.contains('failed to disconnect') == true) {
          message =
              'DISCONNECT_ERROR: Failed to disconnect previous Google Sign-In session. Please try again.';
        } else {
          message = 'Sign up failed: ${e.message}';
        }
      } else {
        message = 'No Internet Connection';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
      print('Google sign up Platform error: ${e.code} - ${e.message}');
    } catch (e) {
      String message = 'An error occurred';
      // Check if it's a network error
      if (e.toString().contains('SocketException') ||
          e.toString().contains('Network') ||
          e.toString().contains('internet')) {
        message = 'No Internet Connection';
      } else {
        message = 'Error: $e';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
      print('Google sign up error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 60),
              // Logo
              ShaderMask(
                shaderCallback: (Rect bounds) {
                  return const LinearGradient(
                    colors: [Colors.red, Colors.pink, Colors.purple],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ).createShader(bounds);
                },
                child: const Text(
                  'ZUNO',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3.0,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Stream Entertainment',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 40),
              // Sign Up Form
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Sign Up',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // Name Field
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: _nameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Full Name',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Email Field
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: _emailController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Email',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              const SizedBox(height: 16),
              // Password Field
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: _passwordController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: const TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureText ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: _togglePasswordVisibility,
                    ),
                  ),
                  obscureText: _obscureText,
                ),
              ),
              const SizedBox(height: 16),
              // Password Strength Indicator
              if (_passwordController.text.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: _buildPasswordStrengthIndicator(),
                ),
              // Confirm Password Field
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: _confirmPasswordController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Confirm Password',
                    hintStyle: const TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmText
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: _toggleConfirmPasswordVisibility,
                    ),
                  ),
                  obscureText: _obscureConfirmText,
                ),
              ),
              const SizedBox(height: 20),
              // Sign Up Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _handleSignUp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // Divider with OR
              Row(
                children: [
                  Expanded(
                    child: Container(height: 1, color: Colors.grey[800]),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('OR', style: TextStyle(color: Colors.grey)),
                  ),
                  Expanded(
                    child: Container(height: 1, color: Colors.grey[800]),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              // Google Sign Up Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: _handleGoogleSignUp,
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: const BorderSide(color: Colors.grey),
                  ),
                  icon: Image.asset('assets/google.jpg', height: 24, width: 24),
                  label: const Text(
                    'Continue with Google',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // Sign In Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(color: Colors.grey),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignInScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
