import 'package:flutter/material.dart';
import 'package:zuno/widgets/footer_widget.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  late List<FAQItem> faqItems;

  @override
  void initState() {
    super.initState();
    _initializeFAQs();
  }

  void _initializeFAQs() {
    faqItems = [
      FAQItem(
        question: 'How do I create an account?',
        answer:
            'To create an account, tap on the "Sign Up" button on the welcome screen. Enter your email address, create a password, and provide your name. You will receive a verification email to confirm your account.',
      ),
      FAQItem(
        question: 'How much does Zuno cost?',
        answer:
            'Zuno offers different subscription plans: Basic plan at \$8.99/month, Standard plan at \$12.99/month, and Premium plan at \$15.99/month. The Premium plan includes 4K streaming and up to 4 simultaneous streams.',
      ),
      FAQItem(
        question: 'Can I download content to watch offline?',
        answer:
            'Yes, you can download movies and TV shows to watch offline. Simply tap the download icon on any content and it will be saved to your device. Downloads are only available for Premium subscribers.',
      ),
      FAQItem(
        question: 'How do I cancel my subscription?',
        answer:
            'You can cancel your subscription at any time from the Subscriptions section in Settings. Your subscription will remain active until the end of the current billing period.',
      ),
      FAQItem(
        question: 'How many devices can I use?',
        answer:
            'The number of devices depends on your subscription plan. Basic plan allows 1 device, Standard allows 2 devices, and Premium allows up to 4 devices simultaneously.',
      ),
      FAQItem(
        question: 'What should I do if I forget my password?',
        answer:
            'If you forget your password, tap on "Forgot Password" on the sign-in screen. Enter your email address and we will send you a link to reset your password.',
      ),
      FAQItem(
        question: 'How do I change my email or password?',
        answer:
            'You can update your email or password in the Profile section of the app. For security reasons, you may be asked to verify your identity when making these changes.',
      ),
      FAQItem(
        question: 'Why is my video not playing?',
        answer:
            'If your video is not playing, try these steps: 1) Check your internet connection, 2) Restart the app, 3) Clear the app cache, 4) Update to the latest app version. If the issue persists, contact support.',
      ),
    ];
  }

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
          'Help & Support',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Header Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'How can we help you?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Browse our help topics or contact our support team',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // Quick Help Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildHelpCard(
                    Icons.account_circle,
                    'Account Issues',
                    'Troubleshoot account related problems',
                    () {
                      // Handle account issues
                    },
                  ),
                  const SizedBox(height: 15),
                  _buildHelpCard(
                    Icons.payment,
                    'Billing & Payments',
                    'Subscription, payment methods, and refunds',
                    () {
                      // Handle billing issues
                    },
                  ),
                  const SizedBox(height: 15),
                  _buildHelpCard(
                    Icons.play_circle,
                    'Playback Issues',
                    'Video not playing, buffering, or quality issues',
                    () {
                      // Handle playback issues
                    },
                  ),
                  const SizedBox(height: 15),
                  _buildHelpCard(
                    Icons.download,
                    'Downloads',
                    'Offline viewing and download problems',
                    () {
                      // Handle download issues
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // FAQ Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Frequently Asked Questions',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),
            // FAQ List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: faqItems.length,
              itemBuilder: (context, index) {
                return _buildFAQItem(faqItems[index]);
              },
            ),
            const SizedBox(height: 30),
            // Contact Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Contact Support',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'If you need further assistance, our support team is here to help.',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  _buildContactOption(
                    Icons.email,
                    'Email Support',
                    'support@zuno.com',
                    () {
                      // Handle email support
                    },
                  ),
                  const SizedBox(height: 15),
                  _buildContactOption(
                    Icons.chat,
                    'Live Chat',
                    'Available 24/7',
                    () {
                      // Handle live chat
                    },
                  ),
                  const SizedBox(height: 15),
                  _buildContactOption(
                    Icons.phone,
                    'Phone Support',
                    '+1 (800) 123-4567',
                    () {
                      // Handle phone support
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
      bottomNavigationBar: const FooterWidget(activeScreen: 'Settings'),
    );
  }

  Widget _buildHelpCard(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a2e),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF0f0f1a),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.red, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }

  Widget _buildFAQItem(FAQItem item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a2e),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ExpansionTile(
        title: Text(
          item.question,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        tilePadding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        expandedAlignment: Alignment.centerLeft,
        childrenPadding: EdgeInsets.zero,
        iconColor: Colors.red,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              item.answer,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactOption(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a2e),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.withOpacity(0.3)),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF0f0f1a),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.red, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
        onTap: onTap,
      ),
    );
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});
}
