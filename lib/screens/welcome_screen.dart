import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:zuno/screens/signup_screen.dart'; // Changed from signin_screen.dart

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  // Initialize with null to avoid late initialization issues
  AnimationController? _logoController;
  Animation<double>? _logoScaleAnimation;
  Animation<Offset>? _logoSlideAnimation;
  Animation<double>? _logoGlowAnimation;

  AnimationController? _textController;
  Animation<double>? _textFadeAnimation;
  Animation<Offset>? _textSlideAnimation;

  AnimationController? _buttonController;
  Animation<double>? _buttonFadeAnimation;
  Animation<Offset>? _buttonSlideAnimation;
  Animation<double>? _buttonPulseAnimation;

  AnimationController? _backgroundController;
  Animation<double>? _backgroundAnimation;

  AnimationController? _particlesController;
  Animation<double>? _particlesAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    try {
      // Background animation controller
      _backgroundController = AnimationController(
        duration: const Duration(seconds: 20),
        vsync: this,
      )..repeat(reverse: true);

      _backgroundAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _backgroundController!,
          curve: Curves.easeInOut,
        ),
      );

      // Particles animation controller
      _particlesController = AnimationController(
        duration: const Duration(seconds: 15),
        vsync: this,
      )..repeat();

      _particlesAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _particlesController!, curve: Curves.linear),
      );

      // Logo animation controller
      _logoController = AnimationController(
        duration: const Duration(milliseconds: 2000),
        vsync: this,
      );

      _logoScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _logoController!, curve: Curves.elasticOut),
      );

      _logoSlideAnimation =
          Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero).animate(
            CurvedAnimation(
              parent: _logoController!,
              curve: Curves.easeOutExpo,
            ),
          );

      _logoGlowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _logoController!,
          curve: const Interval(0.7, 1.0, curve: Curves.easeInOut),
        ),
      );

      // Text animation controller
      _textController = AnimationController(
        duration: const Duration(milliseconds: 1200),
        vsync: this,
      );

      _textFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _textController!,
          curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
        ),
      );

      _textSlideAnimation =
          Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
            CurvedAnimation(
              parent: _textController!,
              curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
            ),
          );

      // Button animation controller
      _buttonController = AnimationController(
        duration: const Duration(milliseconds: 1500),
        vsync: this,
      );

      _buttonFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _buttonController!,
          curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
        ),
      );

      _buttonSlideAnimation =
          Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(
            CurvedAnimation(
              parent: _buttonController!,
              curve: const Interval(0.5, 1.0, curve: Curves.easeOutBack),
            ),
          );

      _buttonPulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
        CurvedAnimation(
          parent: _buttonController!,
          curve: const Interval(0.8, 1.0, curve: Curves.easeInOut),
        ),
      );

      // Start animations in sequence
      _logoController!.forward();
      Future.delayed(const Duration(milliseconds: 1000), () {
        _textController!.forward();
      });
      Future.delayed(const Duration(milliseconds: 1800), () {
        _buttonController!.forward();
      });
    } catch (e) {
      // Fallback initialization if something goes wrong
      debugPrint('Error initializing animations: $e');
    }
  }

  @override
  void dispose() {
    _logoController?.dispose();
    _textController?.dispose();
    _buttonController?.dispose();
    _backgroundController?.dispose();
    _particlesController?.dispose();
    super.dispose();
  }

  void _navigateToSignUp() {
    // Changed function name
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const SignUpScreen(),
      ), // Changed to SignUpScreen
    );
  }

  @override
  Widget build(BuildContext context) {
    // Check if animations are initialized
    if (_logoController == null ||
        _textController == null ||
        _buttonController == null) {
      // Show a simple loading state if animations aren't ready
      return const Scaffold(
        backgroundColor: Color(0xFF0f0f1a),
        body: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0f0f1a),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Adjust layout based on screen size
          final isLargeScreen = constraints.maxWidth > 600;

          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: isLargeScreen ? 1.2 : 1.5,
                colors: [
                  const Color(0xFF0f0f1a),
                  const Color(0xFF16213e),
                  const Color(0xFF0f0f1a),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
            child: Stack(
              children: [
                // Animated background elements
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _backgroundAnimation!,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: _BackgroundPainter(
                          animationValue: _backgroundAnimation!.value,
                          isLargeScreen: isLargeScreen,
                        ),
                      );
                    },
                  ),
                ),

                // Animated particles
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _particlesAnimation!,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: _ParticlesPainter(
                          animationValue: _particlesAnimation!.value,
                          isLargeScreen: isLargeScreen,
                        ),
                      );
                    },
                  ),
                ),

                // Gradient overlay for depth
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),

                SafeArea(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Animated Logo with glow effect
                          SlideTransition(
                            position: _logoSlideAnimation!,
                            child: ScaleTransition(
                              scale: _logoScaleAnimation!,
                              child: AnimatedBuilder(
                                animation: _logoGlowAnimation!,
                                builder: (context, child) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.red.withOpacity(
                                            0.5 * _logoGlowAnimation!.value,
                                          ),
                                          blurRadius:
                                              30 * _logoGlowAnimation!.value,
                                          spreadRadius:
                                              5 * _logoGlowAnimation!.value,
                                        ),
                                      ],
                                    ),
                                    child: ShaderMask(
                                      shaderCallback: (Rect bounds) {
                                        return const LinearGradient(
                                          colors: [
                                            Colors.red,
                                            Colors.pink,
                                            Colors.purple,
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ).createShader(bounds);
                                      },
                                      child: Text(
                                        'ZUNO',
                                        style: TextStyle(
                                          fontSize: isLargeScreen ? 100 : 72,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 5.0,
                                          shadows: [
                                            Shadow(
                                              color: Colors.white.withOpacity(
                                                0.3,
                                              ),
                                              blurRadius: 10,
                                              offset: const Offset(0, 0),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: isLargeScreen ? 80 : 60),

                          // Animated Tagline
                          SlideTransition(
                            position: _textSlideAnimation!,
                            child: FadeTransition(
                              opacity: _textFadeAnimation!,
                              child: Column(
                                children: [
                                  Text(
                                    'STREAM ENTERTAINMENT',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: isLargeScreen ? 28 : 22,
                                      fontWeight: FontWeight.w300,
                                      letterSpacing: 5.0,
                                      height: 1.5,
                                    ),
                                  ),
                                  SizedBox(height: isLargeScreen ? 20 : 15),
                                  Text(
                                    'Unlimited movies, TV shows, and more',
                                    style: TextStyle(
                                      color: Colors.grey[400],
                                      fontSize: isLargeScreen ? 20 : 16,
                                      fontWeight: FontWeight.w300,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: isLargeScreen ? 120 : 100),

                          // Animated Get Started Button with pulse effect
                          SlideTransition(
                            position: _buttonSlideAnimation!,
                            child: FadeTransition(
                              opacity: _buttonFadeAnimation!,
                              child: AnimatedBuilder(
                                animation: _buttonPulseAnimation!,
                                builder: (context, child) {
                                  return Transform.scale(
                                    scale: _buttonPulseAnimation!.value,
                                    child: SizedBox(
                                      width: isLargeScreen ? 300 : 250,
                                      height: isLargeScreen ? 70 : 60,
                                      child: ElevatedButton(
                                        onPressed:
                                            _navigateToSignUp, // Changed to _navigateToSignUp
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              isLargeScreen ? 35 : 30,
                                            ),
                                          ),
                                          elevation: 15,
                                          shadowColor: Colors.red.withOpacity(
                                            0.7,
                                          ),
                                          padding: EdgeInsets.zero,
                                          side: BorderSide(
                                            color: Colors.red.withOpacity(0.5),
                                            width: 2,
                                          ),
                                        ),
                                        child: Ink(
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.red.withOpacity(0.9),
                                                Colors.pink.withOpacity(0.9),
                                                Colors.purple.withOpacity(0.9),
                                              ],
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              isLargeScreen ? 35 : 30,
                                            ),
                                          ),
                                          child: Container(
                                            width: isLargeScreen ? 300 : 250,
                                            height: isLargeScreen ? 70 : 60,
                                            alignment: Alignment.center,
                                            child: Text(
                                              'GET STARTED',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: isLargeScreen
                                                    ? 22
                                                    : 18,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 2.0,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  final double animationValue;
  final bool isLargeScreen;

  _BackgroundPainter({
    required this.animationValue,
    required this.isLargeScreen,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Draw animated gradient circles for background
    final circleCount = isLargeScreen ? 8 : 6;
    final maxRadius = isLargeScreen ? 300 : 200;

    for (int i = 0; i < circleCount; i++) {
      final progress = (animationValue + i * 0.2) % 1;
      final radius = maxRadius * (0.3 + 0.7 * progress);

      // Position circles in a circular pattern
      final centerX =
          size.width / 2 +
          (size.width / 3) *
              math.cos(2 * math.pi * i / circleCount + animationValue * 2);
      final centerY =
          size.height / 2 +
          (size.height / 3) *
              math.sin(2 * math.pi * i / circleCount + animationValue * 2);

      final gradient = RadialGradient(
        colors: [
          Colors.purple.withOpacity(0.1 * progress),
          Colors.red.withOpacity(0.05 * progress),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      );

      paint.shader = gradient.createShader(
        Rect.fromCircle(center: Offset(centerX, centerY), radius: radius),
      );

      canvas.drawCircle(Offset(centerX, centerY), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _ParticlesPainter extends CustomPainter {
  final double animationValue;
  final bool isLargeScreen;

  _ParticlesPainter({
    required this.animationValue,
    required this.isLargeScreen,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Draw animated particles
    final particleCount = isLargeScreen ? 50 : 30;
    final maxSize = isLargeScreen ? 8 : 5;

    for (int i = 0; i < particleCount; i++) {
      // Create a unique animation for each particle
      final particleProgress = (animationValue * 2 + i * 0.1) % 2;
      final scale = particleProgress < 1
          ? particleProgress
          : 2 - particleProgress;

      // Position particles randomly but with some coherence
      final x = (i * 37.7 * animationValue) % (size.width + 100) - 50;
      final y =
          (i * 23.3 * animationValue + size.height / particleCount * i) %
              (size.height + 100) -
          50;

      final sizeFactor = (math.sin(animationValue * 5 + i) + 1) / 2;
      final particleSize = maxSize * sizeFactor * scale;

      // Color variation
      final hue = (i * 30) % 360;
      paint.color = HSLColor.fromAHSL(
        0.7 * scale,
        hue.toDouble(),
        0.8,
        0.7,
      ).toColor();

      canvas.drawCircle(Offset(x, y), particleSize, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
