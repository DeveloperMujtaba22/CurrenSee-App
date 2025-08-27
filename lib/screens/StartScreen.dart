import 'package:flutter/material.dart';
import 'dart:math'; // Add this import for Random class
import 'package:currencapp/screens/LoginScreen.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.fastOutSlowIn,
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
      ),
    );
    
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      body: Stack(
        children: [
          // Animated background with particles
          Positioned.fill(
            child: AnimatedBackground(animation: _animation),
          ),
          
          // Content
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top section with logo and title
              Expanded(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Animated logo with pulse effect
                        ScaleTransition(
                          scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                            CurvedAnimation(
                              parent: _controller,
                              curve: const Interval(0.0, 0.5, curve: Curves.elasticOut),
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF0083B0).withOpacity(0.4),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Image.asset(
                              'assets/moneybag.png',
                              width: 100,
                              height: 100,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        const Text(
                          'CurrenSee',
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Smart Currency Exchange',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white.withOpacity(0.7),
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Real-time exchange rate ticker
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white.withOpacity(0.1)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.trending_up, color: Colors.green[300], size: 16),
                              const SizedBox(width: 8),
                              Text(
                                'USD/EUR: 0.92  |  GBP/USD: 1.26  |  JPY/USD: 0.0067',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 12,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Bottom section with animated bars and button
              Container(
                height: MediaQuery.of(context).size.height * 0.4,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    // Animated currency bars
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildAnimatedCurrencyBar(const Color(0xFF4285F4), 'USD', 240, 0),
                        _buildAnimatedCurrencyBar(const Color(0xFF0F9D58), 'EUR', 320, 1),
                        _buildAnimatedCurrencyBar(const Color(0xFFF4B400), 'GBP', 420, 2),
                        _buildAnimatedCurrencyBar(const Color(0xFFDB4437), 'JPY', 200, 3),
                      ],
                    ),
                    
                    // Get Started Button with shimmer effect
                    Positioned(
                      bottom: 40,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 1),
                            end: Offset.zero,
                          ).animate(
                            CurvedAnimation(
                              parent: _controller,
                              curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
                            ),
                          ),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginScreen(),
                                  fullscreenDialog: true,
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 40, vertical: 16),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFEB1555), Color(0xFFFF5252)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFEB1555).withOpacity(0.4),
                                    blurRadius: 20,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const Text(
                                "GET STARTED",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedCurrencyBar(Color color, String currencyCode, double height, int delay) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 800 + (delay * 200)),
      tween: Tween<double>(begin: 0, end: height),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Container(
          width: MediaQuery.of(context).size.width * 0.2,
          height: value,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          alignment: Alignment.topCenter,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                color,
                color.withOpacity(0.7),
              ],
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.5),
                blurRadius: 10,
                spreadRadius: 1,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: Text(
              currencyCode,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        );
      },
    );
  }
}

// Enhanced background with particle animation
class AnimatedBackground extends StatefulWidget {
  final Animation<double> animation;
  
  const AnimatedBackground({super.key, required this.animation});
  
  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground> {
  final List<Particle> particles = [];
  
  @override
  void initState() {
    super.initState();
    // Initialize particles
    for (int i = 0; i < 20; i++) {
      particles.add(Particle());
    }
    
    widget.animation.addListener(() {
      if (mounted) {
        setState(() {
          // Update particles on each animation tick
          for (var particle in particles) {
            particle.update();
          }
        });
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _BackgroundPainter(particles: particles, animationValue: widget.animation.value),
    );
  }
}

class Particle {
  late double x;
  late double y;
  late double speed;
  late double size;
  late Color color;
  final Random _random = Random();
  
  Particle() {
    x = _random.nextDouble();
    y = _random.nextDouble();
    speed = 0.2 + _random.nextDouble() * 0.5;
    size = 2 + _random.nextDouble() * 4;
    color = const Color(0xFF1D1E33).withOpacity(_random.nextDouble() * 0.3 + 0.1);
  }
  
  void update() {
    y += speed / 100;
    if (y > 1) {
      y = 0;
      x = _random.nextDouble();
    }
  }
}

class _BackgroundPainter extends CustomPainter {
  final List<Particle> particles;
  final double animationValue;
  
  _BackgroundPainter({required this.particles, required this.animationValue});
  
  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPaint = Paint()
      ..color = const Color(0xFF0A0E21)
      ..style = PaintingStyle.fill;
    
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), backgroundPaint);
    
    // Draw particles
    for (var particle in particles) {
      final paint = Paint()
        ..color = particle.color
        ..style = PaintingStyle.fill;
      
      canvas.drawCircle(
        Offset(particle.x * size.width, particle.y * size.height),
        particle.size,
        paint,
      );
    }
    
    // Draw gradient circles
    final circlePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF1D1E33).withOpacity(0.8 * animationValue),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(size.width * 0.2, size.height * 0.3),
        radius: size.width * 0.15,
      ))
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(
      Offset(size.width * 0.2, size.height * 0.3),
      size.width * 0.15,
      circlePaint,
    );
    
    canvas.drawCircle(
      Offset(size.width * 0.8, size.height * 0.6),
      size.width * 0.1,
      circlePaint,
    );
    
    // Draw animated lines
    final linePaint = Paint()
      ..color = const Color(0xFF00B4DB).withOpacity(0.1 * animationValue)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    
    Path path = Path();
    path.moveTo(0, size.height * 0.4);
    path.quadraticBezierTo(
      size.width * 0.3,
      size.height * 0.5,
      size.width,
      size.height * 0.3,
    );
    canvas.drawPath(path, linePaint);
    
    Path path2 = Path();
    path2.moveTo(size.width * 0.2, 0);
    path2.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.2,
      size.width * 0.8,
      0,
    );
    canvas.drawPath(path2, linePaint);
  }
  
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}