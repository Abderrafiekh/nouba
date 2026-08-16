import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../data/assets.dart';
import '../data/models.dart';
import '../theme/nouba_colors.dart';

/// Moroccan horseshoe arch — used instead of rounded rectangles for photography.
class HorseshoeArchClipper extends CustomClipper<Path> {
  const HorseshoeArchClipper();

  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final inset = w * 0.035;
    final spring = h * 0.42;
    final radius = (w / 2) - inset;
    final path = Path()
      ..moveTo(inset, h)
      ..lineTo(inset, spring)
      ..arcTo(
        Rect.fromCircle(center: Offset(w / 2, spring), radius: radius),
        math.pi,
        math.pi,
        false,
      )
      ..lineTo(w - inset, h)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class ArchStrokePainter extends CustomPainter {
  ArchStrokePainter({this.color = NoubaColors.gold, this.strokeWidth = 1.2});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final path = const HorseshoeArchClipper().getClip(size);
    final paint = Paint()
      ..color = color.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ArchStrokePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}

class ArchImage extends StatelessWidget {
  const ArchImage({
    super.key,
    required this.asset,
    this.height = 220,
    this.heroTag,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
  });

  final String asset;
  final double height;
  final Object? heroTag;
  final BoxFit fit;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    Widget image = Image.asset(
      asset,
      fit: fit,
      alignment: alignment,
      width: double.infinity,
      height: height,
    );
    if (heroTag != null) {
      image = Hero(tag: heroTag!, child: image);
    }
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        foregroundPainter: ArchStrokePainter(),
        child: ClipPath(
          clipper: const HorseshoeArchClipper(),
          child: image,
        ),
      ),
    );
  }
}

class KenBurns extends StatefulWidget {
  const KenBurns({
    super.key,
    required this.asset,
    this.heroTag,
  });

  final String asset;
  final Object? heroTag;

  @override
  State<KenBurns> createState() => _KenBurnsState();
}

class _KenBurnsState extends State<KenBurns>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 22),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_c.value);
        final scale = 1.0 + (0.12 * t);
        final dx = -0.04 + 0.08 * t;
        final dy = -0.02 + 0.05 * t;
        return Transform.scale(
          scale: scale,
          child: FractionalTranslation(
            translation: Offset(dx, dy),
            child: child,
          ),
        );
      },
      child: Image.asset(
        widget.asset,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        alignment: Alignment.center,
      ),
    );
    if (widget.heroTag == null) return image;
    return Hero(tag: widget.heroTag!, child: image);
  }
}

/// Cream paper + zellige + grain stacked over [child].
class PaperSheet extends StatelessWidget {
  const PaperSheet({
    super.key,
    required this.child,
    this.zelligeOpacity = 0.07,
    this.grainOpacity = 0.14,
  });

  final Widget child;
  final double zelligeOpacity;
  final double grainOpacity;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: ColoredBox(color: NoubaColors.cream)),
        Positioned.fill(
          child: IgnorePointer(
            child: Opacity(
              opacity: zelligeOpacity,
              child: Image.asset(
                NoubaAssets.zellige,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
          ),
        ),
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: Opacity(
              opacity: grainOpacity,
              child: Image.asset(
                NoubaAssets.grain,
                repeat: ImageRepeat.repeat,
                fit: BoxFit.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class GoldHairline extends StatelessWidget {
  const GoldHairline({super.key, this.width = 48});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 1.5,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            NoubaColors.gold.withValues(alpha: 0),
            NoubaColors.gold,
            NoubaColors.gold.withValues(alpha: 0),
          ],
        ),
      ),
    );
  }
}

class EditorialCaption extends StatelessWidget {
  const EditorialCaption(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: GoogleFonts.outfit(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 2.4,
        color: color ?? NoubaColors.gold,
      ),
    );
  }
}

class NoubaPageRoute<T> extends PageRouteBuilder<T> {
  NoubaPageRoute({required Widget page})
      : super(
          pageBuilder: (context, animation, secondary) => page,
          transitionDuration: const Duration(milliseconds: 560),
          reverseTransitionDuration: const Duration(milliseconds: 380),
          transitionsBuilder: (context, animation, secondary, child) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            );
            return FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.035),
                  end: Offset.zero,
                ).animate(curved),
                child: child,
              ),
            );
          },
        );
}

class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    if (size.width < 520) return child;
    const phoneW = 390.0;
    final phoneH = math.min(size.height - 32, 844.0);
    return ColoredBox(
      color: NoubaColors.phoneChrome,
      child: Center(
        child: Container(
          width: phoneW,
          height: phoneH,
          decoration: BoxDecoration(
            color: NoubaColors.cream,
            borderRadius: BorderRadius.circular(36),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 40,
                offset: const Offset(0, 18),
              ),
            ],
            border: Border.all(color: NoubaColors.gold.withValues(alpha: 0.35), width: 1.2),
          ),
          clipBehavior: Clip.antiAlias,
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(
              size: const Size(phoneW, 844),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill({
    super.key,
    required this.status,
    this.onTap,
  });

  final AppointmentStatus status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg, IconData icon) = switch (status) {
      AppointmentStatus.confirmed => (
          NoubaColors.terracotta.withValues(alpha: 0.15),
          NoubaColors.terracottaDeep,
          LucideIcons.check,
        ),
      AppointmentStatus.arrived => (
          NoubaColors.olive.withValues(alpha: 0.18),
          NoubaColors.olive,
          LucideIcons.circleCheck,
        ),
      AppointmentStatus.noShow => (
          NoubaColors.noShow.withValues(alpha: 0.12),
          NoubaColors.noShow,
          LucideIcons.x,
        ),
    };
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: fg.withValues(alpha: 0.25)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 6),
            Text(
              status.label,
              style: GoogleFonts.outfit(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tasteful gold dust — used on booking confirmation, not carnival confetti.
class GoldDust extends StatefulWidget {
  const GoldDust({super.key});

  @override
  State<GoldDust> createState() => _GoldDustState();
}

class _GoldDustState extends State<GoldDust>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..forward();
  late final List<_Speck> _specks;

  @override
  void initState() {
    super.initState();
    final rng = math.Random(7);
    _specks = List.generate(28, (i) {
      return _Speck(
        x: rng.nextDouble(),
        y: 0.15 + rng.nextDouble() * 0.35,
        size: 2 + rng.nextDouble() * 4,
        drift: (rng.nextDouble() - 0.5) * 0.25,
        delay: rng.nextDouble() * 0.35,
      );
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          return CustomPaint(
            painter: _DustPainter(progress: _c.value, specks: _specks),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _Speck {
  const _Speck({
    required this.x,
    required this.y,
    required this.size,
    required this.drift,
    required this.delay,
  });
  final double x, y, size, drift, delay;
}

class _DustPainter extends CustomPainter {
  _DustPainter({required this.progress, required this.specks});
  final double progress;
  final List<_Speck> specks;

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in specks) {
      final local = ((progress - s.delay) / (1 - s.delay)).clamp(0.0, 1.0);
      if (local <= 0) continue;
      final opacity = (1 - local) * 0.85;
      final paint = Paint()
        ..color = NoubaColors.gold.withValues(alpha: opacity);
      final dx = (s.x + s.drift * local) * size.width;
      final dy = (s.y + local * 0.45) * size.height;
      canvas.drawCircle(Offset(dx, dy), s.size * (1 - local * 0.4), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DustPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class NoubaButton extends StatelessWidget {
  const NoubaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.olive = false,
    this.filled = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool olive;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final bg = olive ? NoubaColors.olive : NoubaColors.terracotta;
    final child = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon!, size: 18, color: filled ? Colors.white : bg),
          const SizedBox(width: 10),
        ],
        Text(label),
      ],
    );
    if (filled) {
      return SizedBox(
        height: 56,
        width: double.infinity,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(backgroundColor: bg),
          child: child,
        ),
      );
    }
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: bg,
          side: BorderSide(color: bg, width: 1.4),
        ),
        child: child,
      ),
    );
  }
}

class SlotChip extends StatelessWidget {
  const SlotChip({
    super.key,
    required this.label,
    required this.selected,
    required this.taken,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool taken;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: selected ? 1.06 : 1,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutBack,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        decoration: BoxDecoration(
          color: taken
              ? NoubaColors.sand.withValues(alpha: 0.5)
              : selected
                  ? NoubaColors.terracotta
                  : NoubaColors.clay,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? NoubaColors.terracottaDeep
                : NoubaColors.gold.withValues(alpha: taken ? 0.1 : 0.35),
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: taken ? null : onTap,
            borderRadius: BorderRadius.circular(14),
            child: Center(
              child: Text(
                taken ? 'taken' : label,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: taken
                      ? NoubaColors.inkMuted
                      : selected
                          ? Colors.white
                          : NoubaColors.ink,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
