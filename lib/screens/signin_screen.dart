import 'package:flutter/material.dart';
import 'package:zuno/screens/signup_screen.dart';
import 'package:zuno/screens/home_screen.dart';
import 'package:zuno/screens/email_verification_screen.dart';
import 'package:zuno/screens/forgot_password_screen.dart';
import 'package:zuno/models/user_model.dart';
import 'package:zuno/data/user_data_manager.dart';
import 'package:zuno/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart' show PlatformException;

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscureText = true;
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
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

  void _handleSignIn() async {
    // Simple validation
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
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

    try {
      // Sign in with Firebase
      UserModel? user = await _authService.signInWithEmailAndPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      if (user != null) {
        UserDataManager().setCurrentUser(user);

        // Check if email is verified
        final firebaseUser = FirebaseAuth.instance.currentUser;
        if (firebaseUser != null && !firebaseUser.emailVerified) {
          // Navigate to email verification screen if email is not verified
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const EmailVerificationScreen(),
            ),
            (route) => false,
          );
          return;
        }

        // Navigate to home screen after successful sign in
        // Using pushAndRemoveUntil to prevent going back to auth screens
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (route) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      String message = 'An error occurred during sign in';
      if (e.code == 'user-not-found') {
        message = 'No user found with this email';
      } else if (e.code == 'wrong-password') {
        message = 'Incorrect password';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email address';
      } else if (e.code == 'user-disabled') {
        message = 'This user has been disabled';
      } else if (e.code == 'network-request-failed') {
        message = 'No Internet Connection';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
    } catch (e) {
      String message = 'An error occurred during sign in';
      // Check if it's a network error
      if (e.toString().contains('SocketException') ||
          e.toString().contains('Network') ||
          e.toString().contains('internet')) {
        message = 'No Internet Connection';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
      print('Sign in error: $e');
    }
  }

  void _handleGoogleSignIn() async {
    try {
      // Clear Google Sign-In cache before signing in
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

        // Navigate to home screen after successful Google sign in
        // Using pushAndRemoveUntil to prevent going back to auth screens
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (route) => false,
        );
      } else {
        // User canceled the sign-in
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Google sign in was canceled'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      String message = 'An error occurred during Google sign in';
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
      print('Google sign in Firebase error: ${e.code} - ${e.message}');
    } on PlatformException catch (e) {
      String message = 'An error occurred during Google sign in';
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
          message = 'Sign in failed: ${e.message}';
        }
      } else {
        message = 'No Internet Connection';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
      print('Google sign in Platform error: ${e.code} - ${e.message}');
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
      print('Google sign in error: $e');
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
              const SizedBox(height: 80),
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
              const SizedBox(height: 60),
              // Sign In Form
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Sign In',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 30),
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
              const SizedBox(height: 20),
              // Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // Navigate to forgot password screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgotPasswordScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Sign In Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _handleSignIn,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Sign In',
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
              // Google Sign In Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: _handleGoogleSignIn,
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
              const SizedBox(height: 40),
              // Sign Up Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Sign Up',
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
