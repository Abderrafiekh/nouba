import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../data/mock_data.dart';
import '../../data/nouba_store.dart';
import '../../theme/nouba_colors.dart';
import '../../widgets/chrome.dart';
import '../booking_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final TextEditingController _name;
  late final TextEditingController _template;

  bool _booted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_booted) return;
    final s = NoubaScope.of(context).settings;
    _name = TextEditingController(text: s.businessName);
    _template = TextEditingController(text: s.reminderTemplate);
    _booted = true;
  }

  @override
  void dispose() {
    _name.dispose();
    _template.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = NoubaScope.of(context);
    final settings = store.settings;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        children: [
          const EditorialCaption('Maison'),
          Text(
            'Settings',
            style: GoogleFonts.fraunces(
              fontSize: 32,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Business name'),
            onChanged: (v) {
              store.updateSettings(settings.copyWith(businessName: v));
            },
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: NoubaColors.clay,
              borderRadius: BorderRadius.circular(18),
            ),
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                'WhatsApp reminders',
                style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                'Night-before ping in Darija-French',
                style: GoogleFonts.outfit(
                  fontSize: 12.5,
                  color: NoubaColors.inkMuted,
                ),
              ),
              value: settings.whatsappReminders,
              onChanged: (v) {
                store.updateSettings(settings.copyWith(whatsappReminders: v));
              },
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Reminder template',
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: NoubaColors.olive,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(22),
                bottomLeft: Radius.circular(22),
                bottomRight: Radius.circular(22),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  LucideIcons.messageCircle,
                  color: NoubaColors.gold,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _template,
                    maxLines: 3,
                    style: GoogleFonts.outfit(
                      color: NoubaColors.cream,
                      height: 1.4,
                    ),
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Colors.transparent,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    onChanged: (v) {
                      store.updateSettings(
                        settings.copyWith(reminderTemplate: v),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '{time} becomes 15:00 — Casablanca wall clock, never UTC.',
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: NoubaColors.inkMuted,
            ),
          ),
          const SizedBox(height: 28),
          NoubaButton(
            label: 'Open public booking page',
            icon: LucideIcons.store,
            onPressed: () {
              Navigator.of(context).push(
                NoubaPageRoute(page: const BookingScreen()),
              );
            },
          ),
          const SizedBox(height: 12),
          NoubaButton(
            label: 'Log out of demo',
            filled: false,
            olive: true,
            onPressed: () {
              Navigator.of(context).popUntil((r) => r.isFirst);
            },
          ),
          const SizedBox(height: 28),
          Text(
            'Prototype · mock data · ${MockData.ownerEmail}',
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: NoubaColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}
