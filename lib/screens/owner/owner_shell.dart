import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/nouba_colors.dart';
import '../../widgets/chrome.dart';
import '../booking_screen.dart';
import 'calendar_screen.dart';
import 'services_screen.dart';
import 'settings_screen.dart';
import 'today_screen.dart';

class OwnerShell extends StatefulWidget {
  const OwnerShell({super.key});

  @override
  State<OwnerShell> createState() => _OwnerShellState();
}

class _OwnerShellState extends State<OwnerShell> {
  int _index = 0;

  static const _pages = [
    TodayScreen(),
    CalendarScreen(),
    ServicesScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PaperSheet(
        zelligeOpacity: 0.045,
        child: IndexedStack(index: _index, children: _pages),
      ),
      bottomNavigationBar: _NoubaNav(
        index: _index,
        onSelect: (i) => setState(() => _index = i),
        onBook: () {
          Navigator.of(context).push(NoubaPageRoute(page: const BookingScreen()));
        },
      ),
    );
  }
}

class _NoubaNav extends StatelessWidget {
  const _NoubaNav({
    required this.index,
    required this.onSelect,
    required this.onBook,
  });

  final int index;
  final ValueChanged<int> onSelect;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: NoubaColors.cream,
        border: Border(
          top: BorderSide(color: NoubaColors.gold.withValues(alpha: 0.35)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
          child: Row(
            children: [
              _item(0, LucideIcons.sun, LucideIcons.sun, 'Today'),
              _item(1, LucideIcons.calendarDays,
                  LucideIcons.calendar, 'Calendar'),
              _item(2, LucideIcons.scissors, LucideIcons.scissors,
                  'Services'),
              _item(3, LucideIcons.settings, LucideIcons.settings,
                  'Settings'),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: onBook,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: NoubaColors.terracotta,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.calendarPlus,
                    color: NoubaColors.cream,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(int i, IconData outline, IconData fill, String label) {
    final selected = index == i;
    return Expanded(
      child: InkWell(
        onTap: () => onSelect(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                selected ? fill : outline,
                size: 22,
                color: selected ? NoubaColors.terracotta : NoubaColors.inkMuted,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? NoubaColors.terracotta : NoubaColors.inkMuted,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                width: selected ? 6 : 0,
                height: 6,
                decoration: const BoxDecoration(
                  color: NoubaColors.gold,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
