import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Vector recreation of the Contacts Manager brand emblem with independently
/// animatable layers (right index tab, ring-bound notebook, cyan rings,
/// user silhouette, 3-disc local database cylinder, glossy shimmer sweep,
/// and sync checkmark badge with expanding pulse ring).
class BrandLogoMark extends StatelessWidget {
  const BrandLogoMark({
    super.key,
    this.size = 160,
    this.bookProgress = 1.0,
    this.tabProgress = 1.0,
    this.ringsProgress = 1.0,
    this.personProgress = 1.0,
    this.dbProgress = 1.0,
    this.shimmerProgress = 0.0,
    this.badgeProgress = 1.0,
    this.checkDrawProgress = 1.0,
    this.pulseProgress = 0.0,
  });

  final double size;
  final double bookProgress;
  final double tabProgress;
  final double ringsProgress;
  final double personProgress;
  final double dbProgress;
  final double shimmerProgress;
  final double badgeProgress;
  final double checkDrawProgress;
  final double pulseProgress;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _BrandLogoPainter(
            bookProgress: bookProgress,
            tabProgress: tabProgress,
            ringsProgress: ringsProgress,
            personProgress: personProgress,
            dbProgress: dbProgress,
            shimmerProgress: shimmerProgress,
            badgeProgress: badgeProgress,
            checkDrawProgress: checkDrawProgress,
            pulseProgress: pulseProgress,
          ),
        ),
      ),
    );
  }
}

class _BrandLogoPainter extends CustomPainter {
  const _BrandLogoPainter({
    required this.bookProgress,
    required this.tabProgress,
    required this.ringsProgress,
    required this.personProgress,
    required this.dbProgress,
    required this.shimmerProgress,
    required this.badgeProgress,
    required this.checkDrawProgress,
    required this.pulseProgress,
  });

  final double bookProgress;
  final double tabProgress;
  final double ringsProgress;
  final double personProgress;
  final double dbProgress;
  final double shimmerProgress;
  final double badgeProgress;
  final double checkDrawProgress;
  final double pulseProgress;

  static const Color _navyDeep = Color(0xFF0E1F63);
  static const Color _royalBlue = Color(0xFF1558B0);
  static const Color _azure = Color(0xFF0B8AE8);
  static const Color _cyanBright = Color(0xFF00D4FF);
  static const Color _amberTab = Color(0xFFFF9A4B);
  static const Color _coralTab = Color(0xFFFF6F4D);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bookLeft = w * 0.22;
    final bookTop = h * 0.16;
    final bookWidth = w * 0.54;
    final bookHeight = h * 0.68;
    final bookRect = Rect.fromLTWH(bookLeft, bookTop, bookWidth, bookHeight);
    final bookRRect = RRect.fromRectAndRadius(
      bookRect,
      Radius.circular(w * 0.085),
    );

    // 1. Subtle warm amber/blue right index tab peeking behind the notebook.
    if (tabProgress > 0.001) {
      canvas.save();
      final slideOffset = (1 - tabProgress) * (-w * 0.09);
      canvas.translate(slideOffset, 0);

      final tabPath = Path()
        ..moveTo(bookRect.right - w * 0.06, bookTop + h * 0.16)
        ..lineTo(bookRect.right + w * 0.068, bookTop + h * 0.19)
        ..quadraticBezierTo(
          bookRect.right + w * 0.085,
          bookTop + h * 0.205,
          bookRect.right + w * 0.085,
          bookTop + h * 0.24,
        )
        ..lineTo(bookRect.right + w * 0.085, bookTop + h * 0.48)
        ..quadraticBezierTo(
          bookRect.right + w * 0.085,
          bookTop + h * 0.515,
          bookRect.right + w * 0.06,
          bookTop + h * 0.54,
        )
        ..lineTo(bookRect.right - w * 0.06, bookTop + h * 0.62)
        ..close();

      final tabPaint = Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_amberTab, _coralTab, _azure, _cyanBright],
          stops: [0.0, 0.34, 0.66, 1.0],
        ).createShader(tabPath.getBounds())
        ..color = Colors.white.withValues(alpha: tabProgress.clamp(0.0, 1.0));
      canvas.drawPath(tabPath, tabPaint);
      canvas.restore();
    }

    // 2. Ring-bound notebook cover & inner white/ice-blue page.
    if (bookProgress > 0.001) {
      canvas.save();
      final center = bookRect.center;
      final scale = 0.78 + 0.22 * bookProgress;
      canvas.translate(center.dx, center.dy + (1 - bookProgress) * h * 0.05);
      canvas.scale(scale, scale);
      canvas.translate(-center.dx, -center.dy);

      // Soft ambient shadow under notebook.
      final shadowPaint = Paint()
        ..color = _navyDeep.withValues(alpha: 0.16 * bookProgress.clamp(0, 1))
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.045);
      canvas.drawRRect(bookRRect.shift(Offset(0, h * 0.025)), shadowPaint);

      // Outer gradient frame.
      final framePaint = Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [_cyanBright, _azure, _royalBlue, _navyDeep],
          stops: [0.0, 0.35, 0.72, 1.0],
        ).createShader(bookRect);
      canvas.drawRRect(bookRRect, framePaint);

      // Left spine accent band.
      final spineWidth = bookWidth * 0.20;
      canvas.save();
      canvas.clipRRect(bookRRect);

      // Inner crisp page.
      final pagePad = w * 0.028;
      final pageRect = Rect.fromLTRB(
        bookLeft + spineWidth,
        bookTop + pagePad,
        bookRect.right - pagePad,
        bookRect.bottom - pagePad,
      );
      final pageRRect = RRect.fromRectAndRadius(
        pageRect,
        Radius.circular(w * 0.048),
      );
      final pagePaint = Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFFFFF),
            Color(0xFFF3FAFF),
            Color(0xFFE3F5FF),
          ],
        ).createShader(pageRect);
      canvas.drawRRect(pageRRect, pagePaint);

      // Glossy diagonal cyan facets matching the reference notebook.
      canvas.save();
      canvas.clipRRect(pageRRect);

      final topFacet = Path()
        ..moveTo(pageRect.left, pageRect.top)
        ..lineTo(pageRect.left + pageRect.width * 0.62, pageRect.top)
        ..lineTo(pageRect.left, pageRect.top + pageRect.height * 0.44)
        ..close();
      canvas.drawPath(
        topFacet,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _cyanBright.withValues(alpha: 0.78),
              _azure.withValues(alpha: 0.16),
            ],
          ).createShader(pageRect),
      );

      final bottomFacet = Path()
        ..moveTo(pageRect.right, pageRect.bottom - pageRect.height * 0.42)
        ..lineTo(pageRect.right, pageRect.bottom)
        ..lineTo(pageRect.left + pageRect.width * 0.26, pageRect.bottom)
        ..close();
      canvas.drawPath(
        bottomFacet,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              _cyanBright.withValues(alpha: 0.85),
              _azure.withValues(alpha: 0.28),
            ],
          ).createShader(pageRect),
      );

      // Animated diagonal shimmer beam across page surface.
      if (shimmerProgress > 0.0 && shimmerProgress < 1.0) {
        final sweepX = pageRect.left -
            pageRect.width * 0.6 +
            (pageRect.width * 2.2) * shimmerProgress;
        final beamRect = Rect.fromLTWH(
          sweepX,
          pageRect.top - pageRect.height * 0.2,
          pageRect.width * 0.32,
          pageRect.height * 1.4,
        );
        canvas.save();
        final centerPage = pageRect.center;
        canvas.translate(centerPage.dx, centerPage.dy);
        canvas.rotate(-math.pi / 6);
        canvas.translate(-centerPage.dx, -centerPage.dy);
        canvas.drawRect(
          beamRect,
          Paint()
            ..shader = LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.0),
                Colors.white.withValues(alpha: 0.65),
                Colors.white.withValues(alpha: 0.0),
              ],
            ).createShader(beamRect),
        );
        canvas.restore();
      }

      // 3. Contact person silhouette (head + shoulders).
      if (personProgress > 0.001) {
        final pAlpha = personProgress.clamp(0.0, 1.0);
        final pOffsetY = (1 - pAlpha) * pageRect.height * 0.08;
        final cx = pageRect.center.dx;
        final headCy = pageRect.top + pageRect.height * 0.27 + pOffsetY;
        final headR = pageRect.width * 0.165;

        final iconShader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_azure, _royalBlue, _navyDeep],
        ).createShader(pageRect);

        final personPaint = Paint()
          ..shader = iconShader
          ..color = Colors.white.withValues(alpha: pAlpha);

        // Soft alpha layer so gradient respects fade smoothly.
        canvas.saveLayer(
          pageRect,
          Paint()..color = Colors.white.withValues(alpha: pAlpha),
        );
        canvas.drawCircle(Offset(cx, headCy), headR, personPaint);

        final shoulderW = pageRect.width * 0.56;
        final shoulderH = pageRect.height * 0.26;
        final shoulderTop = headCy + headR * 1.18;
        final shoulderRect = RRect.fromRectAndCorners(
          Rect.fromCenter(
            center: Offset(cx, shoulderTop + shoulderH * 0.5),
            width: shoulderW,
            height: shoulderH,
          ),
          topLeft: Radius.circular(shoulderW * 0.5),
          topRight: Radius.circular(shoulderW * 0.5),
          bottomLeft: Radius.circular(shoulderW * 0.16),
          bottomRight: Radius.circular(shoulderW * 0.16),
        );
        canvas.drawRRect(shoulderRect, personPaint);
        canvas.restore();
      }

      // 4. Stacked 3-disc local database cylinder overlapping lower shoulders.
      if (dbProgress > 0.001) {
        final cx = pageRect.center.dx;
        final discW = pageRect.width * 0.42;
        final discH = pageRect.height * 0.095;
        final baseBottom = pageRect.top + pageRect.height * 0.80;
        final gap = pageRect.height * 0.072;

        // Crisp white halo cutout behind the database so it pops over shoulders.
        final totalTop = baseBottom - gap * 2 - discH;
        final haloRect = RRect.fromRectAndRadius(
          Rect.fromLTRB(
            cx - discW * 0.58,
            totalTop - discH * 0.14,
            cx + discW * 0.58,
            baseBottom + discH * 0.10,
          ),
          Radius.circular(discW * 0.28),
        );
        canvas.drawRRect(
          haloRect,
          Paint()
            ..color = Colors.white.withValues(alpha: 0.92 * dbProgress.clamp(0, 1)),
        );

        // Draw bottom -> middle -> top with staggered reveal.
        for (var i = 0; i < 3; i++) {
          final localT = ((dbProgress - i * 0.20) / 0.60).clamp(0.0, 1.0);
          if (localT <= 0.001) continue;
          final eased = Curves.easeOutBack.transform(localT);
          final yBottom = baseBottom - i * gap + (1 - eased) * pageRect.height * 0.08;
          final discRect = Rect.fromLTWH(
            cx - discW * 0.5,
            yBottom - discH,
            discW,
            discH,
          );

          final discPaint = Paint()
            ..shader = const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [_navyDeep, _royalBlue, _azure],
            ).createShader(discRect);

          canvas.saveLayer(
            discRect.inflate(6),
            Paint()..color = Colors.white.withValues(alpha: localT),
          );

          final sideRect = Rect.fromLTWH(
            discRect.left,
            discRect.top + discH * 0.35,
            discRect.width,
            discH * 0.55,
          );
          canvas.drawRect(sideRect, discPaint);
          canvas.drawOval(
            Rect.fromLTWH(
              discRect.left,
              discRect.bottom - discH * 0.42,
              discRect.width,
              discH * 0.42,
            ),
            discPaint,
          );

          // Top bright cap ellipse.
          final topOval = Rect.fromLTWH(
            discRect.left,
            discRect.top + discH * 0.08,
            discRect.width,
            discH * 0.46,
          );
          canvas.drawOval(
            topOval,
            Paint()
              ..shader = LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: i == 2
                    ? const [_cyanBright, _azure]
                    : const [Color(0xFF2896F0), _royalBlue],
              ).createShader(topOval),
          );

          // Subtle white divider arc between stacked discs.
          canvas.drawArc(
            Rect.fromLTWH(
              discRect.left,
              discRect.top + discH * 0.14,
              discRect.width,
              discH * 0.42,
            ),
            0.12,
            math.pi - 0.24,
            false,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = math.max(1.2, w * 0.012)
              ..color = Colors.white.withValues(alpha: 0.78),
          );
          canvas.restore();
        }
      }

      canvas.restore(); // inner page clip
      canvas.restore(); // outer book clip

      // 5. Four cyan horizontal binding rings on the left spine.
      if (ringsProgress > 0.001) {
        for (var i = 0; i < 4; i++) {
          final ringT = ((ringsProgress - i * 0.12) / 0.55).clamp(0.0, 1.0);
          if (ringT <= 0.001) continue;
          final eased = Curves.easeOutBack.transform(ringT);
          final y = bookTop + bookHeight * (0.19 + i * 0.205);
          final ringW = w * 0.145 * (0.55 + 0.45 * eased);
          final ringH = h * 0.056;
          final ringRect = Rect.fromLTWH(
            bookLeft - ringW * 0.46,
            y - ringH * 0.5,
            ringW,
            ringH,
          );
          final ringRRect = RRect.fromRectAndRadius(
            ringRect,
            Radius.circular(ringH * 0.5),
          );

          canvas.drawRRect(
            ringRRect,
            Paint()
              ..shader = const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [_cyanBright, _azure, _royalBlue],
              ).createShader(ringRect),
          );

          // Small dark punch hole on spine where the ring loops in.
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(
                center: Offset(bookLeft + spineWidth * 0.58, y),
                width: ringW * 0.42,
                height: ringH * 0.34,
              ),
              Radius.circular(ringH * 0.2),
            ),
            Paint()..color = _navyDeep.withValues(alpha: 0.85),
          );
        }
      }

      canvas.restore(); // book scale/translate
    }

    // 6. Floating circular sync checkmark badge at top-right corner.
    if (badgeProgress > 0.001) {
      final badgeCenter = Offset(bookRect.right - w * 0.015, bookTop + h * 0.025);
      final badgeRadius = w * 0.148;

      // Subtle expanding ripple pulse ring after checkmark finishes drawing.
      if (pulseProgress > 0.0 && pulseProgress < 1.0) {
        final pulseR = badgeRadius * (1.0 + 0.65 * pulseProgress);
        canvas.drawCircle(
          badgeCenter,
          pulseR,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(1.5, w * 0.018 * (1 - pulseProgress))
            ..color = _cyanBright.withValues(alpha: 0.55 * (1 - pulseProgress)),
        );
      }

      canvas.save();
      canvas.translate(badgeCenter.dx, badgeCenter.dy);
      canvas.scale(badgeProgress, badgeProgress);
      canvas.translate(-badgeCenter.dx, -badgeCenter.dy);

      // Soft shadow halo to separate badge from notebook edge.
      canvas.drawCircle(
        badgeCenter,
        badgeRadius + w * 0.018,
        Paint()..color = Colors.white.withValues(alpha: 0.90),
      );

      final badgeRect = Rect.fromCircle(center: badgeCenter, radius: badgeRadius);
      canvas.drawCircle(
        badgeCenter,
        badgeRadius,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [_cyanBright, _azure, _royalBlue],
          ).createShader(badgeRect),
      );

      // Crisp animated checkmark stroke.
      if (checkDrawProgress > 0.001) {
        final checkPath = Path()
          ..moveTo(
            badgeCenter.dx - badgeRadius * 0.42,
            badgeCenter.dy + badgeRadius * 0.02,
          )
          ..lineTo(
            badgeCenter.dx - badgeRadius * 0.10,
            badgeCenter.dy + badgeRadius * 0.32,
          )
          ..lineTo(
            badgeCenter.dx + badgeRadius * 0.44,
            badgeCenter.dy - badgeRadius * 0.28,
          );

        final metrics = checkPath.computeMetrics().toList();
        final drawnPath = Path();
        for (final metric in metrics) {
          drawnPath.addPath(
            metric.extractPath(0, metric.length * checkDrawProgress.clamp(0.0, 1.0)),
            Offset.zero,
          );
        }

        canvas.drawPath(
          drawnPath,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..strokeWidth = badgeRadius * 0.24
            ..color = Colors.white,
        );
      }

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _BrandLogoPainter oldDelegate) {
    return oldDelegate.bookProgress != bookProgress ||
        oldDelegate.tabProgress != tabProgress ||
        oldDelegate.ringsProgress != ringsProgress ||
        oldDelegate.personProgress != personProgress ||
        oldDelegate.dbProgress != dbProgress ||
        oldDelegate.shimmerProgress != shimmerProgress ||
        oldDelegate.badgeProgress != badgeProgress ||
        oldDelegate.checkDrawProgress != checkDrawProgress ||
        oldDelegate.pulseProgress != pulseProgress;
  }
}
