import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tictactoe/Screen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> with TickerProviderStateMixin{

  late final AnimationController _waveCtrl;
  late final AnimationController _glowCtrl;

  bool _showLogo = false;
  bool _showText = false;

  @override
  void initState() {
    _waveCtrl = AnimationController(
        vsync: this,
    duration: Duration(seconds: 8),
    )..repeat(reverse: true);
    super.initState();

    _glowCtrl = AnimationController(vsync: this, duration: Duration(milliseconds: 1800),
    lowerBound: 0.0,
    upperBound: 1.0)..repeat(reverse: true);

    Future<void>.delayed(Duration(milliseconds: 300), () {
      if(mounted) {
        setState(() {
          _showLogo = true;
        });
      }
    });

    Future<void>.delayed(Duration(milliseconds: 800), () {
      if(mounted) {
        setState(() {
          _showText = true;
        });
      }
    });

    /// Navigate after a short delay: Screen page
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 800),
            pageBuilder: (_, __, ___) => Screen(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        );
      });
    });

    super.initState();
  }

  @override
  void dispose() {
    _waveCtrl.dispose();
    _glowCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    final shortestSlide = media.size.shortestSide;
    final logoSize = math.min(160.0, shortestSlide * .34);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          GredientBg(),
          
          //animation 
          AnimatedBuilder(animation: _waveCtrl, builder: (context, _) => CustomPaint(
            painter: _WavePaint(progress: _waveCtrl.value),
          )),

          //content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedOpacity(
                  opacity: _showLogo? 1 : 0,
                  duration: Duration(milliseconds: 700),
                curve: Curves.easeInOut,
                child: SplashLogo(size: logoSize, glowValue: _waveCtrl.value),
              ),
              SizedBox(height: 15,),
              //app name
              AnimatedOpacity(
                opacity: _showText? 1 : 0,
                duration: Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                child: SplashTexts(
                  appName: 'Tic Tac Toe',
                  tagline: '😄Developed by Shivam❤️',
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class SplashTexts extends StatelessWidget {
  const SplashTexts({super.key, required this.appName, required this.tagline});

  final String appName;
  final String tagline;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          appName,
          textAlign: TextAlign.center,
          style: textTheme.displaySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        SizedBox(height: 5,),
        Text(
          tagline,
          textAlign: TextAlign.center,
          style: textTheme.titleMedium?.copyWith(
            color: const Color(0xFFB794C8),
            letterSpacing: 0.6,
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }
}


class SplashLogo extends StatelessWidget{
  const SplashLogo({super.key, required this.size, required this.glowValue});

  final double size;
  final double glowValue;

  @override
  Widget build(BuildContext context) {
    final double blur = 18 + glowValue * 28;
    final double spread = 2 + glowValue * 10;
    final Color glowColor = Color(
        0xff9779ef)
        .withValues(alpha: (.55 + glowValue * .25)
        .clamp(0.0, 1.0));
    return AnimatedContainer(
      width: size,
      height: size,
      duration: Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: glowColor, blurRadius: blur, spreadRadius: spread),
        ]
      ),
      child: SizedBox(
        width: size * .9,
        height: size * .9,
        child: CircleAvatar(
          backgroundColor: Colors.white.withValues(alpha: 0.05),
          child: ClipRRect(
            child: Image.asset('assets/images/tic-tac-toe.png', fit: BoxFit.cover,),
          ),
        ),
      ),
    );
  }
  
}

class GredientBg extends StatelessWidget {
  const GredientBg();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A0B2E), // Neon Cyan (top)
              Color(0xFF3E1A78), // Royal Purple (middle)
              Color(0xFF7B2CBF), // Deep Indigo (bottom)
        ])
      ),
    );
  }
}

class _WavePaint extends CustomPainter {
  _WavePaint({required this.progress});
  
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint1 = Paint()
      ..color = Colors.white.withValues(alpha: .06)
      ..style = PaintingStyle.fill;
    final Paint paint2 = Paint()
      ..color = Colors.white.withValues(alpha: .04)
      ..style = PaintingStyle.fill;

    final Path path1 = Path();
    final Path path2 = Path();

    final double amplitude1 = size.height * 0.06;
    final double amplitude2 = size.height * 0.04;

    final double yBase1 = size.height * 0.72;
    final double yBase2 = size.height * 0.78;

    path1.moveTo(0, yBase1);
    path2.moveTo(0, yBase2);

    for(double x = 0; x <= size.width; x += 2) {
      final double t = (x / size.width) * 2 * math.pi;
      final double y1 = yBase1 + math.sin(t + progress * 2 * math.pi) * amplitude1;
      final double y2 = yBase2 + math.sin(t * 1.5 + progress * 2 * math.pi) * amplitude2;

      path1.lineTo(x, y1);
      path2.lineTo(x, y2);
    }

    path1
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    path2
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path1, paint1);
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(covariant _WavePaint oldDelegate) {

    return oldDelegate.progress != progress;
  }
}

