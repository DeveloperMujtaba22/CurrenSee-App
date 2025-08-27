import 'package:flutter/material.dart';
import 'package:currencapp/screens/Servicesscreen_.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  ServicesScreen servicesscreen = ServicesScreen();

  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _particleController;
  late Animation<double> _logoAnimation;
  late Animation<double> _textAnimation;
  late Animation<double> _particleAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );
    
    _textController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _particleController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Define animations
    _logoAnimation = TweenSequence<double>(
      [
        TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 1.2), weight: 1),
        TweenSequenceItem(tween: Tween<double>(begin: 1.2, end: 1.0), weight: 1),
      ],
    ).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOut),
    );
    
    _textAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );
    
    _particleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _particleController, curve: Curves.easeInOut),
    );

    // Start animations
    _logoController.forward();
    _particleController.repeat(reverse: true);
    
    Future.delayed(const Duration(milliseconds: 800), () {
      _textController.forward();
    });

    // Timer to navigate after animations complete
    _navigateToNextScreen();
  }

  _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 3));
    servicesscreen.isLogin(context);
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
              Color(0xFF0F3460),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated particles in background
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _particleController,
                builder: (context, child) {
                  return CustomPaint(
                    painter: ParticlePainter(_particleAnimation.value),
                  );
                },
              ),
            ),
            
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated logo with multiple effects
                  ScaleTransition(
                    scale: _logoAnimation,
                    child: RotationTransition(
                      turns: Tween<double>(begin: 0.0, end: 1.0)
                          .animate(CurvedAnimation(
                        parent: _logoController,
                        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
                      )),
                      child: FadeTransition(
                        opacity: _logoAnimation,
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blueAccent.withOpacity(0.4),
                                blurRadius: 30,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: ShaderMask(
                            shaderCallback: (Rect bounds) {
                              return const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color(0xFF00B4DB),
                                  Color(0xFF0083B0),
                                ],
                              ).createShader(bounds);
                            },
                            child: Image.asset(
                              "assets/moneybag.png",
                              height: 120,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Animated Text with multiple effects
                  FadeTransition(
                    opacity: _textAnimation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.5),
                        end: Offset.zero,
                      ).animate(_textController),
                      child: Column(
                        children: [
                          Text(
                            "CurrenSee",
                            style: TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.w800,
                              foreground: Paint()
                                ..shader = LinearGradient(
                                  colors: [
                                    Colors.white,
                                    const Color(0xFF00B4DB).withOpacity(0.8),
                                  ],
                                ).createShader(const Rect.fromLTWH(0, 0, 200, 70)),
                              letterSpacing: 2,
                              shadows: [
                                Shadow(
                                  blurRadius: 15,
                                  color: const Color(0xFF00B4DB).withOpacity(0.7),
                                  offset: const Offset(0, 0),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Global Currency Exchange",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                              color: Colors.white.withOpacity(0.9),
                              letterSpacing: 3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Loading indicator with custom design
                  FadeTransition(
                    opacity: _textAnimation,
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom painter for animated particles in background
class ParticlePainter extends CustomPainter {
  final double animationValue;

  ParticlePainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    // Draw multiple particles with positions based on animation value
    for (int i = 0; i < 15; i++) {
      final x = (size.width / 15 * i + animationValue * 20) % size.width;
      final y = (size.height / 8 * (i % 8) + animationValue * 15) % size.height;
      
      canvas.drawCircle(Offset(x, y), 2.0, paint);
    }
    
    for (int i = 0; i < 10; i++) {
      final x = (size.width / 10 * i - animationValue * 10) % size.width;
      final y = (size.height / 6 * (i % 6) - animationValue * 8) % size.height;
      
      canvas.drawCircle(Offset(x, y), 1.5, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}