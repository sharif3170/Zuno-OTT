import 'package:flutter/material.dart';
import 'package:zuno/widgets/footer_widget.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0f0f1a),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0f0f1a),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'About Zuno',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            // App Logo
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.play_circle,
                color: Colors.white,
                size: 60,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Zuno',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Version 1.0.0',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 30),
            // Description
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Zuno is a premium streaming platform that offers thousands of movies, TV shows, and exclusive content. Our mission is to provide an exceptional entertainment experience with high-quality streaming and personalized recommendations.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Features Section
            _buildSectionTitle('Features'),
            _buildFeatureItem(Icons.hd, 'HD & 4K Streaming'),
            _buildFeatureItem(Icons.cast, 'Stream on Any Device'),
            _buildFeatureItem(Icons.download, 'Download for Offline Viewing'),
            _buildFeatureItem(Icons.subtitles, 'Multiple Language Subtitles'),
            _buildFeatureItem(Icons.family_restroom, 'Family-Friendly Content'),
            _buildFeatureItem(Icons.notifications, 'New Release Notifications'),
            const SizedBox(height: 30),
            // Company Info
            _buildSectionTitle('Company'),
            _buildInfoItem('Founded', '2023'),
            _buildInfoItem('Headquarters', 'San Francisco, CA'),
            _buildInfoItem('Employees', '50+'),
            const SizedBox(height: 30),
            // Legal Section
            _buildSectionTitle('Legal'),
            _buildLegalItem('Terms of Service'),
            _buildLegalItem('Privacy Policy'),
            _buildLegalItem('Cookie Policy'),
            _buildLegalItem('Licensing'),
            const SizedBox(height: 30),
            // Contact Section
            _buildSectionTitle('Contact Us'),
            _buildContactItem(Icons.email, 'support@zuno.com'),
            _buildContactItem(Icons.phone, '+1 (800) 123-4567'),
            _buildContactItem(
              Icons.location_on,
              '123 Entertainment St, San Francisco, CA',
            ),
            const SizedBox(height: 30),
            // Social Media
            _buildSectionTitle('Follow Us'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialIcon(Icons.facebook, Colors.blue),
                const SizedBox(width: 20),
                _buildSocialIcon(Icons.camera_alt, Colors.pink),
                const SizedBox(width: 20),
                _buildSocialIcon(Icons.smart_toy, Colors.blue),
                const SizedBox(width: 20),
                _buildSocialIcon(Icons.music_note, Colors.red),
              ],
            ),
            const SizedBox(height: 50),
            const Text(
              '© 2023 Zuno Entertainment. All rights reserved.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: const FooterWidget(activeScreen: 'Settings'),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 15),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.red, size: 24),
          const SizedBox(width: 15),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          Text(value, style: const TextStyle(color: Colors.grey, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildLegalItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String contact) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.red, size: 24),
          const SizedBox(width: 15),
          Text(
            contact,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, Color color) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a2e),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}
