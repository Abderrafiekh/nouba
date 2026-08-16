import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../data/assets.dart';
import '../theme/nouba_colors.dart';
import '../widgets/chrome.dart';
import 'booking_screen.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final heroH = (height * 0.46).clamp(220.0, 420.0);

    return Scaffold(
      backgroundColor: NoubaColors.ink,
      body: PaperSheet(
        zelligeOpacity: 0.05,
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: heroH + 48,
              child: KenBurns(asset: NoubaAssets.heroSalon, heroTag: 'hero-salon'),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: heroH + 48,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      NoubaColors.ink.withValues(alpha: 0.18),
                      NoubaColors.ink.withValues(alpha: 0.0),
                      NoubaColors.cream,
                    ],
                    stops: const [0, 0.55, 1],
                  ),
                ),
              ),
            ),
            CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: heroH,
                    child: SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
                        child: Row(
                          children: [
                            EditorialCaption(
                              'Maarif · Casablanca',
                              color: NoubaColors.cream.withValues(alpha: 0.9),
                            ),
                            const Spacer(),
                            const Icon(
                              LucideIcons.sparkle,
                              color: NoubaColors.gold,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
                    decoration: const BoxDecoration(
                      color: NoubaColors.cream,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nouba',
                          style: GoogleFonts.fraunces(
                            fontSize: 52,
                            fontWeight: FontWeight.w600,
                            height: 0.95,
                            letterSpacing: -1.4,
                            fontStyle: FontStyle.italic,
                            color: NoubaColors.ink,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'your turn',
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            letterSpacing: 3.2,
                            fontWeight: FontWeight.w500,
                            color: NoubaColors.terracotta,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const GoldHairline(width: 72),
                        const SizedBox(height: 16),
                        Text(
                          'Stop running your business from WhatsApp.',
                          style: GoogleFonts.fraunces(
                            fontSize: 22,
                            height: 1.25,
                            fontWeight: FontWeight.w600,
                            color: NoubaColors.ink,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Screenshots of a calendar. “Is 16h still ok?” at 15:47. A no-show you only notice when the chair sits empty.',
                          style: GoogleFonts.outfit(
                            fontSize: 14.5,
                            height: 1.5,
                            color: NoubaColors.inkMuted,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            const SizedBox(
                              width: 92,
                              height: 118,
                              child: ArchImage(
                                asset: NoubaAssets.casaStreet,
                                height: 118,
                                heroTag: 'casa-street',
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                'Nouba is a quiet book for the salon — and a public page so clients take a chair without the chaos.',
                                style: GoogleFonts.outfit(
                                  fontSize: 13.5,
                                  height: 1.45,
                                  color: NoubaColors.olive,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 22),
                        NoubaButton(
                          label: 'Book as a client',
                          icon: LucideIcons.calendarDays,
                          onPressed: () {
                            Navigator.of(context).push(
                              NoubaPageRoute(page: const BookingScreen()),
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        NoubaButton(
                          label: 'Open owner dashboard',
                          icon: LucideIcons.store,
                          filled: false,
                          olive: true,
                          onPressed: () {
                            Navigator.of(context).push(
                              NoubaPageRoute(page: const LoginScreen()),
                            );
                          },
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 180.ms)
                      .slideY(begin: 0.08, end: 0),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
