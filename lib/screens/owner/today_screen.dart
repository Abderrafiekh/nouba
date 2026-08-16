import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../data/casablanca.dart';
import '../../data/mock_data.dart';
import '../../data/models.dart';
import '../../data/nouba_store.dart';
import '../../theme/nouba_colors.dart';
import '../../widgets/chrome.dart';
import '../booking_screen.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = NoubaScope.of(context);
    final now = Casa.now();
    final book = store.todayBook;
    final next = store.nextUp;
    final mad = NumberFormat.decimalPattern().format(store.todayMad);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            24,
            MediaQuery.paddingOf(context).top + 12,
            24,
            8,
          ),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    EditorialCaption(Casa.fullDate(now)),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          NoubaPageRoute(page: const BookingScreen()),
                        );
                      },
                      child: const Text('Public page'),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Ahlan, Fatima.',
                  style: GoogleFonts.fraunces(
                    fontSize: 36,
                    fontWeight: FontWeight.w600,
                    height: 1.05,
                  ),
                ).animate().fadeIn().slideY(begin: 0.12, end: 0),
                Text(
                  MockData.salonName,
                  style: GoogleFonts.outfit(
                    color: NoubaColors.olive,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            mad,
                            style: GoogleFonts.fraunces(
                              fontSize: 48,
                              fontWeight: FontWeight.w600,
                              height: 0.9,
                              letterSpacing: -1.5,
                              color: NoubaColors.terracotta,
                            ),
                          ),
                          Text(
                            'MAD on the book',
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              letterSpacing: 1.2,
                              color: NoubaColors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _MiniStat(
                      value: '${store.todayCount}',
                      label: 'today',
                    ),
                    const SizedBox(width: 16),
                    _MiniStat(
                      value: '${store.noShowRiskCount}',
                      label: 'no-show risk',
                      warn: store.noShowRiskCount > 0,
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                if (next != null)
                  _NextUpCard(appointment: next, store: store)
                else
                  _ClosedCard(store: store),
                const SizedBox(height: 28),
                Text(
                  "Today's book",
                  style: GoogleFonts.fraunces(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          sliver: SliverList.builder(
            itemCount: book.length,
            itemBuilder: (context, i) {
              final a = book[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _AppointmentTile(appointment: a)
                    .animate()
                    .fadeIn(delay: (60 * i).ms)
                    .slideX(begin: 0.04, end: 0),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.value, required this.label, this.warn = false});
  final String value;
  final String label;
  final bool warn;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          value,
          style: GoogleFonts.fraunces(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: warn ? NoubaColors.noShow : NoubaColors.ink,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.outfit(fontSize: 11, color: NoubaColors.inkMuted),
        ),
      ],
    );
  }
}

class _NextUpCard extends StatelessWidget {
  const _NextUpCard({required this.appointment, required this.store});
  final Appointment appointment;
  final NoubaStore store;

  @override
  Widget build(BuildContext context) {
    final service = store.serviceById(appointment.serviceId);
    return SizedBox(
      height: 168,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipPath(
              clipper: const HorseshoeArchClipper(),
              child: Image.asset(
                service.imageAsset,
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
          ),
          Positioned.fill(
            child: ClipPath(
              clipper: const HorseshoeArchClipper(),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      NoubaColors.ink.withValues(alpha: 0.1),
                      NoubaColors.ink.withValues(alpha: 0.72),
                    ],
                  ),
                ),
              ),
            ),
          ),
          CustomPaint(painter: ArchStrokePainter(), child: const SizedBox.expand()),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 28, 22, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EditorialCaption('Next up', color: NoubaColors.gold),
                const Spacer(),
                Text(
                  appointment.timeLabel,
                  style: GoogleFonts.fraunces(
                    fontSize: 28,
                    color: NoubaColors.cream,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${appointment.clientName}  ·  ${service.name}',
                  style: GoogleFonts.outfit(
                    color: NoubaColors.cream.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ClosedCard extends StatelessWidget {
  const _ClosedCard({required this.store});
  final NoubaStore store;

  @override
  Widget build(BuildContext context) {
    final last = store.todayBook.isEmpty ? null : store.todayBook.last;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: NoubaColors.clay,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.moon, color: NoubaColors.olive),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              last == null
                  ? 'The book is quiet tonight.'
                  : 'Book is closed — last chair was ${last.clientName} at ${last.timeLabel}.',
              style: GoogleFonts.outfit(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppointmentTile extends StatelessWidget {
  const _AppointmentTile({required this.appointment});
  final Appointment appointment;

  @override
  Widget build(BuildContext context) {
    final store = NoubaScope.of(context);
    final service = store.serviceById(appointment.serviceId);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: NoubaColors.clay.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ClipPath(
            clipper: const HorseshoeArchClipper(),
            child: Image.asset(
              service.imageAsset,
              width: 56,
              height: 68,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${appointment.timeLabel}  ·  ${service.name}',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: NoubaColors.terracotta,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  appointment.clientName,
                  style: GoogleFonts.fraunces(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (appointment.noShowRisk)
                  Text(
                    'No-show risk · first visit',
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      color: NoubaColors.noShow,
                    ),
                  ),
              ],
            ),
          ),
          StatusPill(
            status: appointment.status,
            onTap: () => _cycle(context, appointment),
          ),
        ],
      ),
    );
  }

  Future<void> _cycle(BuildContext context, Appointment a) async {
    final next = switch (a.status) {
      AppointmentStatus.confirmed => AppointmentStatus.arrived,
      AppointmentStatus.arrived => AppointmentStatus.noShow,
      AppointmentStatus.noShow => AppointmentStatus.confirmed,
    };
    await NoubaScope.of(context).setStatus(a.id, next);
  }
}
