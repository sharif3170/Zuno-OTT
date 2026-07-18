import 'package:flutter/material.dart';
import 'package:zuno/screens/home_screen.dart';
import 'package:zuno/screens/settings_screen.dart';
import 'package:zuno/screens/zuno_screen.dart';
import 'package:zuno/screens/kids_screen.dart';
import 'package:zuno/screens/downloads_screen.dart';

class FooterWidget extends StatelessWidget {
  final String activeScreen;

  const FooterWidget({super.key, required this.activeScreen});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75, // Increased from 60 to 75 (25% increase)
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border(top: BorderSide(color: Colors.grey[800]!)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildFooterButton(
            context,
            Icons.home,
            'Home',
            activeScreen == 'Home',
          ),
          _buildFooterButton(
            context,
            Icons.animation,
            'Kids',
            activeScreen == 'Kids',
          ),
          _buildFooterButton(
            context,
            Icons.video_library,
            'Zuno',
            activeScreen == 'Zuno',
          ),
          _buildFooterButton(
            context,
            Icons.download,
            'Downloads',
            activeScreen == 'Downloads',
          ),
          _buildFooterButton(
            context,
            Icons.settings,
            'Settings',
            activeScreen == 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildFooterButton(
    BuildContext context,
    IconData icon,
    String label,
    bool isActive,
  ) {
    // Special styling for the Zuno button
    if (label == 'Zuno') {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.red, Colors.pink, Colors.purple, Colors.blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(icon, color: Colors.white, size: 20),
              onPressed: () {
                if (!isActive) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const ZunoScreen()),
                    (route) => route.isFirst,
                  );
                }
              },
              padding: EdgeInsets.zero,
            ),
          ),
          Text(label, style: TextStyle(color: Colors.white, fontSize: 10)),
        ],
      );
    }

    // Regular buttons
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(
            icon,
            color: isActive ? Colors.red : Colors.grey[600],
            size: 20,
          ),
          onPressed: () {
            if (!isActive) {
              if (label == 'Home') {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => route.isFirst,
                );
              } else if (label == 'Kids') {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const KidsScreen()),
                  (route) => route.isFirst,
                );
              } else if (label == 'Downloads') {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DownloadsScreen(),
                  ),
                  (route) => route.isFirst,
                );
              } else if (label == 'Settings') {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                  (route) => route.isFirst,
                );
              }
            }
          },
          padding: EdgeInsets.zero,
        ),
        Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.red : Colors.grey[600],
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}
