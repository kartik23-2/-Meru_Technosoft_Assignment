import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../providers/contacts_list_controller.dart';
import '../widgets/brand_logo.dart';

/// Animated brand splash screen matching the Contacts Manager identity.
///
/// Waits for the first painted frame before starting the animation so cold
/// startup shader/DB work never skips the splash reveal.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({
    super.key,
    this.duration = const Duration(milliseconds: 2200),
    this.holdAfterComplete = const Duration(milliseconds: 650),
  });

  final Duration duration;
  final Duration holdAfterComplete;

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _navigationTimer;
  Timer? _warmupTimer;
  bool _navigated = false;
  bool _started = false;

  late final Animation<double> _book;
  late final Animation<double> _tab;
  late final Animation<double> _rings;
  late final Animation<double> _person;
  late final Animation<double> _db;
  late final Animation<double> _shimmer;
  late final Animation<double> _badge;
  late final Animation<double> _checkDraw;
  late final Animation<double> _pulse;
  late final Animation<double> _titleOpacity;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _subtitleOpacity;
  late final Animation<Offset> _subtitleSlide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);

    _book = _interval(0.00, 0.28, Curves.easeOutBack);
    _tab = _interval(0.12, 0.36, Curves.easeOutCubic);
    _rings = _interval(0.12, 0.42, Curves.easeOut);
    _person = _interval(0.22, 0.48, Curves.easeOutCubic);
    _db = _interval(0.30, 0.60, Curves.easeOut);
    _shimmer = _interval(0.46, 0.78, Curves.easeInOut);
    _badge = _interval(0.56, 0.74, Curves.easeOutBack);
    _checkDraw = _interval(0.66, 0.85, Curves.easeOutCubic);
    _pulse = _interval(0.76, 1.00, Curves.easeOut);

    _titleOpacity = _interval(0.40, 0.68, Curves.easeOut);
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.28),
      end: Offset.zero,
    ).animate(_interval(0.40, 0.70, Curves.easeOutCubic));

    _subtitleOpacity = _interval(0.54, 0.80, Curves.easeOut);
    _subtitleSlide = Tween<Offset>(
      begin: const Offset(0, 0.32),
      end: Offset.zero,
    ).animate(_interval(0.54, 0.82, Curves.easeOutCubic));
  }

  Animation<double> _interval(double begin, double end, Curve curve) {
    return CurvedAnimation(
      parent: _controller,
      curve: Interval(begin, end, curve: curve),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    final disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    // Wait for the first frame to actually paint before starting the timeline.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      // Pre-warm SQLite & contacts controller slightly after frame 1 so it
      // doesn't contend with the initial splash draw.
      _warmupTimer = Timer(const Duration(milliseconds: 250), () {
        if (mounted) {
          ref.read(contactsListControllerProvider);
        }
      });

      if (disableAnimations) {
        _controller.value = 1.0;
        _scheduleNavigation(const Duration(milliseconds: 350));
      } else {
        unawaited(
          _controller.forward(from: 0.04).whenComplete(() {
            if (mounted) {
              _scheduleNavigation(widget.holdAfterComplete);
            }
          }),
        );
      }
    });
  }

  void _scheduleNavigation(Duration delay) {
    _navigationTimer?.cancel();
    _navigationTimer = Timer(delay, _goToContacts);
  }

  void _goToContacts() {
    if (!mounted || _navigated) return;
    _navigated = true;
    context.go(AppRoutes.contacts);
  }

  @override
  void dispose() {
    _warmupTimer?.cancel();
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor =
        isDark ? const Color(0xFF0B1220) : const Color(0xFFF7F8FD);
    final glowColor = isDark
        ? const Color(0xFF0B8AE8).withValues(alpha: 0.24)
        : const Color(0xFF00D4FF).withValues(alpha: 0.16);
    final titleColor =
        isDark ? const Color(0xFFF1F5FF) : const Color(0xFF0D1530);
    final subtitleColor =
        isDark ? const Color(0xFF38BDF8) : const Color(0xFF0B74C4);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goToContacts,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -0.15),
              radius: 0.95,
              colors: [glowColor, backgroundColor],
              stops: const [0.0, 0.72],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        BrandLogoMark(
                          size: 180,
                          bookProgress: _book.value,
                          tabProgress: _tab.value,
                          ringsProgress: _rings.value,
                          personProgress: _person.value,
                          dbProgress: _db.value,
                          shimmerProgress: _shimmer.value,
                          badgeProgress: _badge.value,
                          checkDrawProgress: _checkDraw.value,
                          pulseProgress: _pulse.value,
                        ),
                        const SizedBox(height: 18),
                        SlideTransition(
                          position: _titleSlide,
                          child: Opacity(
                            opacity: _titleOpacity.value.clamp(0.0, 1.0),
                            child: Text(
                              'CONTACTS MANAGER',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.6,
                                color: titleColor,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        SlideTransition(
                          position: _subtitleSlide,
                          child: Opacity(
                            opacity: _subtitleOpacity.value.clamp(0.0, 1.0),
                            child: Text(
                              'OFFLINE-FIRST',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 3.4,
                                color: subtitleColor,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 36),
                        Opacity(
                          opacity: _subtitleOpacity.value.clamp(0.0, 1.0),
                          child: _SyncDotsIndicator(
                            progress: _controller.value,
                            color: subtitleColor,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SyncDotsIndicator extends StatelessWidget {
  const _SyncDotsIndicator({
    required this.progress,
    required this.color,
  });

  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final wave = ((progress * 4.5 - index * 0.35) % 1.0).clamp(0.0, 1.0);
        final active = 1.0 - (wave - 0.5).abs() * 2.0;
        final size = 6.0 + 3.0 * active;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.28 + 0.68 * active),
          ),
        );
      }),
    );
  }
}
