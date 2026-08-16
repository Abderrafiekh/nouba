import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../data/casablanca.dart';
import '../../data/nouba_store.dart';
import '../../theme/nouba_colors.dart';
import '../../widgets/chrome.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late tz.TZDateTime _monday;
  late tz.TZDateTime _selected;

  @override
  void initState() {
    super.initState();
    final now = Casa.now();
    _monday = Casa.mondayOf(now);
    _selected = Casa.dateOnly(now);
  }

  List<tz.TZDateTime> get _week =>
      List.generate(7, (i) {
        final d = _monday.add(Duration(days: i));
        return Casa.wall(d.year, d.month, d.day);
      });

  void _shift(int weeks) {
    final next = _monday.add(Duration(days: weeks * 7));
    setState(() {
      _monday = Casa.wall(next.year, next.month, next.day);
      _selected = _monday;
    });
  }

  @override
  Widget build(BuildContext context) {
    final store = NoubaScope.of(context);
    final days = _week;
    final book = store.forDay(_selected);

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const EditorialCaption('The week'),
                      Text(
                        '${Casa.monthDay(days.first)} — ${Casa.monthDay(days.last)}',
                        style: GoogleFonts.fraunces(
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _shift(-1),
                  icon: Icon(LucideIcons.chevronLeft),
                ),
                IconButton(
                  onPressed: () => _shift(1),
                  icon: Icon(LucideIcons.chevronRight),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                for (final d in days)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selected = d),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: Casa.sameDay(d, _selected)
                              ? NoubaColors.olive
                              : NoubaColors.clay,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Text(
                              Casa.dayName(d)[0],
                              style: GoogleFonts.outfit(
                                fontSize: 10,
                                color: Casa.sameDay(d, _selected)
                                    ? NoubaColors.gold
                                    : NoubaColors.inkMuted,
                              ),
                            ),
                            Text(
                              Casa.dayNum(d),
                              style: GoogleFonts.fraunces(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Casa.sameDay(d, _selected)
                                    ? NoubaColors.cream
                                    : NoubaColors.ink,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 2,
                              children: store
                                  .forDay(d)
                                  .take(3)
                                  .map(
                                    (a) => Container(
                                      width: 5,
                                      height: 5,
                                      decoration: BoxDecoration(
                                        color: Casa.sameDay(d, _selected)
                                            ? NoubaColors.gold
                                            : NoubaColors.terracotta,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 22, 24, 8),
            child: Text(
              Casa.fullDate(_selected),
              style: GoogleFonts.fraunces(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: book.isEmpty
                ? Center(
                    child: Text(
                      'No chairs taken.',
                      style: GoogleFonts.outfit(color: NoubaColors.inkMuted),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    itemCount: book.length,
                    itemBuilder: (context, i) {
                      final a = book[i];
                      final service = store.serviceById(a.serviceId);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 56,
                              child: Text(
                                a.timeLabel,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w600,
                                  color: NoubaColors.terracotta,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: NoubaColors.clay,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  children: [
                                    ClipPath(
                                      clipper: const HorseshoeArchClipper(),
                                      child: Image.asset(
                                        service.imageAsset,
                                        width: 44,
                                        height: 52,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            a.clientName,
                                            style: GoogleFonts.fraunces(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16,
                                            ),
                                          ),
                                          Text(
                                            '${service.name}  ·  ${service.durationLabel}',
                                            style: GoogleFonts.outfit(
                                              fontSize: 12,
                                              color: NoubaColors.inkMuted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    StatusPill(status: a.status),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )
                            .animate()
                            .fadeIn(delay: (50 * i).ms)
                            .slideY(begin: 0.05, end: 0),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
