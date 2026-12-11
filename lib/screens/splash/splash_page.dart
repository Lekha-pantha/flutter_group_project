import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../auth/login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  static const _brand = 'POSHAK';

  late final AnimationController _controller;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..forward();

    // Total splash time: 2.2 seconds, then go to Login.
    // TODO: later, check here if the user is already logged in
    // and go to Home instead of Login.
    _timer = Timer(const Duration(milliseconds: 2200), _goNext);
  }

  void _goNext() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => const LoginPage(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  /// Progress (0..1) of a step that runs between [begin] and [end]
  /// of the whole animation.
  double _t(double begin, double end, [Curve curve = Curves.easeOut]) {
    final v = ((_controller.value - begin) / (end - begin)).clamp(0.0, 1.0);
    return curve.transform(v);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1) Logo pops in
                Opacity(
                  opacity: _t(0.0, 0.25),
                  child: Transform.scale(
                    scale: 0.6 + 0.4 * _t(0.0, 0.35, Curves.easeOutBack),
                    child: Container(
                      height: 84,
                      width: 84,
                      decoration: BoxDecoration(
                        color: AppColors.ink,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(
                        Icons.checkroom_rounded,
                        size: 42,
                        color: AppColors.gold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),

                // 2) Name appears letter by letter (typing effect)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(_brand.length, (i) {
                    final start = 0.25 + i * 0.08;
                    final p = _t(start, start + 0.22);
                    return Opacity(
                      opacity: p,
                      child: Transform.translate(
                        offset: Offset(0, 14 * (1 - p)),
                        child: Padding(
                          padding:
                              EdgeInsets.only(right: i == _brand.length - 1 ? 0 : 6),
                          child: Text(
                            _brand[i],
                            style: const TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                // 3) Gold line grows
                Container(
                  margin: const EdgeInsets.only(top: 14, bottom: 14),
                  height: 2,
                  width: 64 * _t(0.65, 0.95),
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                // 4) Tagline fades in
                Opacity(
                  opacity: _t(0.75, 1.0),
                  child: const Text(
                    'WEAR YOUR STYLE',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 3,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}