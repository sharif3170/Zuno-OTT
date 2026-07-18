import 'package:flutter/material.dart';
import 'package:zuno/screens/payment_methods_screen.dart';
import 'package:zuno/screens/subscriptions_screen.dart';
import 'package:zuno/screens/welcome_screen.dart';
import 'package:zuno/screens/forgot_password_screen.dart';
import 'package:zuno/screens/edit_profile_screen.dart';
import 'package:zuno/widgets/footer_widget.dart';
import 'package:zuno/data/user_data_manager.dart';
import 'package:zuno/models/user_model.dart';
import 'package:zuno/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late UserModel _currentUser;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    // Get current user data from Firebase or use local data
    final firebaseUser = FirebaseAuth.instance.currentUser;
    final localUser = UserDataManager().currentUser;

    if (firebaseUser != null) {
      // Create user model with Firebase data
      _currentUser = UserModel(
        name: firebaseUser.displayName ?? localUser?.name ?? 'User',
        email: firebaseUser.email ?? localUser?.email ?? '',
        uid: firebaseUser.uid,
        membershipStatus: localUser?.membershipStatus ?? 'Premium',
        watchedMovies: localUser?.watchedMovies ?? 0,
        savedMovies: localUser?.savedMovies ?? 0,
        totalHours: localUser?.totalHours ?? 0,
      );
    } else {
      // Fallback to local user data or default values
      _currentUser =
          localUser ??
          UserModel(
            name: 'Nagul Sharif',
            email: 'nagulsharif@gmail.com',
            membershipStatus: 'Premium',
            watchedMovies: 42,
            savedMovies: 18,
            totalHours: 127,
          );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Refresh user data when screen is opened
    _loadUserData();
  }

  void _handleLogout() async {
    try {
      // Sign out from Firebase
      await _authService.signOut();

      // Clear local user data
      UserDataManager().clearUser();

      // Navigate to welcome screen (AuthWrapper will handle routing to welcome screen)
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const WelcomeScreen()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error signing out'),
          backgroundColor: Colors.red,
        ),
      );
      print('Sign out error: $e');
    }
  }

  void _handleDeleteAccount() async {
    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a2e),
          title: const Text(
            'Delete Account',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Are you sure you want to delete your account? This action cannot be undone. All your data will be permanently removed.',
            style: TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                try {
                  // Get current user
                  final user = FirebaseAuth.instance.currentUser;
                  if (user != null) {
                    // Delete the user account from Firebase
                    await user.delete();

                    // Clear local user data
                    UserDataManager().clearUser();

                    // Show success message
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Account deleted successfully'),
                        backgroundColor: Colors.green,
                      ),
                    );

                    // Navigate to welcome screen
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WelcomeScreen(),
                      ),
                      (route) => false,
                    );
                  }
                } on FirebaseAuthException catch (e) {
                  String message = 'Failed to delete account';
                  if (e.code == 'requires-recent-login') {
                    message =
                        'For security reasons, please sign in again before deleting your account';

                    // Show re-authentication dialog
                    _showReauthenticateDialog();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(message),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                  print('Account deletion error: $e');
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failed to delete account'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  print('Account deletion error: $e');
                }
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _showReauthenticateDialog() {
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a2e),
          title: const Text(
            'Re-authenticate',
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'For security reasons, please enter your password to delete your account',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(
                  hintText: 'Password',
                  hintStyle: TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Color(0xFF0f0f1a),
                ),
                obscureText: true,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () async {
                try {
                  final user = FirebaseAuth.instance.currentUser;
                  if (user != null) {
                    // Re-authenticate user
                    final credential = EmailAuthProvider.credential(
                      email: user.email!,
                      password: passwordController.text,
                    );
                    await user.reauthenticateWithCredential(credential);

                    // Now delete the account
                    await user.delete();

                    // Clear local user data
                    UserDataManager().clearUser();

                    Navigator.of(context).pop(); // Close dialog

                    // Show success message
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Account deleted successfully'),
                        backgroundColor: Colors.green,
                      ),
                    );

                    // Navigate to welcome screen
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WelcomeScreen(),
                      ),
                      (route) => false,
                    );
                  }
                } on FirebaseAuthException catch (e) {
                  String message = 'Failed to re-authenticate';
                  if (e.code == 'wrong-password') {
                    message = 'Incorrect password';
                  } else if (e.code == 'user-not-found') {
                    message = 'User not found';
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(message),
                      backgroundColor: Colors.red,
                    ),
                  );
                  print('Re-authentication error: $e');
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failed to re-authenticate'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  print('Re-authentication error: $e');
                }
              },
              child: const Text('Confirm', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _showChangePasswordDialog() {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a2e),
          title: const Text(
            'Change Password',
            style: TextStyle(color: Colors.white),
          ),
          content: SizedBox(
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: currentPasswordController,
                  decoration: const InputDecoration(
                    hintText: 'Current Password',
                    hintStyle: TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: Color(0xFF0f0f1a),
                  ),
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: newPasswordController,
                  decoration: const InputDecoration(
                    hintText: 'New Password',
                    hintStyle: TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: Color(0xFF0f0f1a),
                  ),
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: confirmPasswordController,
                  decoration: const InputDecoration(
                    hintText: 'Confirm New Password',
                    hintStyle: TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: Color(0xFF0f0f1a),
                  ),
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () async {
                // Validate inputs
                if (currentPasswordController.text.isEmpty ||
                    newPasswordController.text.isEmpty ||
                    confirmPasswordController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please fill all fields'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                if (newPasswordController.text !=
                    confirmPasswordController.text) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('New passwords do not match'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                if (newPasswordController.text.length < 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Password must be at least 6 characters'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                Navigator.of(context).pop(); // Close dialog

                try {
                  // Show progress indicator
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      return const AlertDialog(
                        backgroundColor: Color(0xFF1a1a2e),
                        content: Row(
                          children: [
                            CircularProgressIndicator(color: Colors.red),
                            SizedBox(width: 20),
                            Text(
                              'Updating password...',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      );
                    },
                  );

                  // Change password
                  await _authService.changePassword(
                    currentPasswordController.text,
                    newPasswordController.text,
                  );

                  // Close progress indicator
                  Navigator.of(context).pop();

                  // Show success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Password updated successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } on FirebaseAuthException catch (e) {
                  // Close progress indicator
                  Navigator.of(context).pop();

                  String message = 'Failed to change password';
                  if (e.code == 'wrong-password') {
                    message = 'Current password is incorrect';
                  } else if (e.code == 'weak-password') {
                    message = 'New password is too weak';
                  } else if (e.code == 'requires-recent-login') {
                    message =
                        'For security reasons, please sign in again before changing your password';
                    // Show re-authentication dialog
                    _showReauthenticateForPasswordChangeDialog(
                      newPasswordController.text,
                    );
                    return;
                  } else {
                    message = e.message ?? 'Failed to change password';
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(message),
                      backgroundColor: Colors.red,
                    ),
                  );
                } catch (e) {
                  // Close progress indicator
                  Navigator.of(context).pop();

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failed to change password'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  print('Change password error: $e');
                }
              },
              child: const Text('Change', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _showReauthenticateForPasswordChangeDialog(String newPassword) {
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a2e),
          title: const Text(
            'Re-authenticate',
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'For security reasons, please enter your password to change your password',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(
                  hintText: 'Password',
                  hintStyle: TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Color(0xFF0f0f1a),
                ),
                obscureText: true,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () async {
                try {
                  final user = FirebaseAuth.instance.currentUser;
                  if (user != null && user.email != null) {
                    // Re-authenticate user
                    final credential = EmailAuthProvider.credential(
                      email: user.email!,
                      password: passwordController.text,
                    );
                    await user.reauthenticateWithCredential(credential);

                    Navigator.of(context).pop(); // Close dialog

                    // Now change the password
                    await _authService.changePassword(
                      passwordController.text,
                      newPassword,
                    );

                    // Show success message
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Password updated successfully'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                } on FirebaseAuthException catch (e) {
                  String message = 'Failed to re-authenticate';
                  if (e.code == 'wrong-password') {
                    message = 'Incorrect password';
                  } else if (e.code == 'user-not-found') {
                    message = 'User not found';
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(message),
                      backgroundColor: Colors.red,
                    ),
                  );
                  print('Re-authentication error: $e');
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failed to re-authenticate'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  print('Re-authentication error: $e');
                }
              },
              child: const Text('Confirm', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildProfileHeader(),
            const SizedBox(height: 30),
            _buildStatsSection(),
            const SizedBox(height: 30),
            _buildAccountSection(),
            const SizedBox(height: 20),
            _buildPreferencesSection(),
            const SizedBox(height: 20),
            _buildSupportSection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
      bottomNavigationBar: const FooterWidget(activeScreen: 'Profile'),
    );
  }

  Widget _buildProfileHeader() {
    // Refresh user data each time the header is built
    _loadUserData();

    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.red, width: 3),
              ),
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.grey[800],
                child: const Icon(Icons.person, size: 60, color: Colors.white),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 35,
                height: 35,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, size: 20, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Text(
          _currentUser.name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          _currentUser.email,
          style: TextStyle(color: Colors.grey[400], fontSize: 16),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.red.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.red),
          ),
          child: Text(
            _currentUser.membershipStatus,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          const Text(
            'Your Stats',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem(
                _currentUser.watchedMovies.toString(),
                'Movies Watched',
              ),
              _buildStatItem(
                _currentUser.savedMovies.toString(),
                'Saved Movies',
              ),
              _buildStatItem('${_currentUser.totalHours} hrs', 'Total Watched'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(label, style: TextStyle(color: Colors.grey[400], fontSize: 14)),
      ],
    );
  }

  Widget _buildAccountSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          _buildListTile(
            icon: Icons.person,
            title: 'Edit Profile',
            onTap: () {
              // Navigate to edit profile screen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EditProfileScreen(),
                ),
              );
            },
          ),
          _buildDivider(),
          _buildListTile(
            icon: Icons.lock,
            title: 'Change Password',
            onTap: () {
              // Navigate to forgot password screen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ForgotPasswordScreen(),
                ),
              );
            },
          ),
          _buildDivider(),
          _buildListTile(
            icon: Icons.payment,
            title: 'Payment Methods',
            onTap: () {
              // Navigate to payment methods screen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PaymentMethodsScreen(),
                ),
              );
            },
          ),
          _buildDivider(),
          _buildListTile(
            icon: Icons.subscriptions,
            title: 'Subscription Plan',
            subtitle: _currentUser.membershipStatus,
            onTap: () {
              // Navigate to subscriptions screen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SubscriptionsScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          _buildListTile(
            icon: Icons.notifications,
            title: 'Notifications',
            onTap: () {
              // Handle notifications
            },
          ),
          _buildDivider(),
          _buildListTile(
            icon: Icons.language,
            title: 'Language',
            subtitle: 'English',
            onTap: () {
              // Handle language
            },
          ),
          _buildDivider(),
          _buildListTile(
            icon: Icons.dark_mode,
            title: 'Dark Mode',
            trailing: Switch(
              value: true,
              activeThumbColor: Colors.red,
              onChanged: (value) {
                // Handle dark mode toggle
              },
            ),
            onTap: () {
              // Handle dark mode
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSupportSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          _buildListTile(
            icon: Icons.help,
            title: 'Help Center',
            onTap: () {
              // Handle help center
            },
          ),
          _buildDivider(),
          _buildListTile(
            icon: Icons.feedback,
            title: 'Send Feedback',
            onTap: () {
              // Handle send feedback
            },
          ),
          _buildDivider(),
          _buildListTile(
            icon: Icons.info,
            title: 'About',
            onTap: () {
              // Handle about
            },
          ),
          _buildDivider(),
          _buildListTile(
            icon: Icons.delete,
            title: 'Delete Account',
            titleColor: Colors.red,
            onTap: _handleDeleteAccount,
          ),
          _buildDivider(),
          _buildListTile(
            icon: Icons.logout,
            title: 'Logout',
            titleColor: Colors.red,
            onTap: _handleLogout, // Updated to use Firebase sign out
          ),
        ],
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    Color? titleColor,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[400], size: 24),
      title: Text(
        title,
        style: TextStyle(color: titleColor ?? Colors.white, fontSize: 16),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: TextStyle(color: Colors.grey[500], fontSize: 14),
            )
          : null,
      trailing:
          trailing ??
          const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.grey[800],
      height: 1,
      indent: 16,
      endIndent: 16,
    );
  }
}
