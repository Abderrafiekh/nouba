import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:timezone/timezone.dart' as tz;

import '../data/assets.dart';
import '../data/casablanca.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../data/nouba_store.dart';
import '../theme/nouba_colors.dart';
import '../widgets/chrome.dart';
import 'confirmation_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int _step = 0;
  SalonService? _service;
  tz.TZDateTime? _day;
  tz.TZDateTime? _slot;
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _note = TextEditingController();
  String? _error;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _day = Casa.nextDays(7).first;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _note.dispose();
    super.dispose();
  }

  String _digits(String raw) => raw.replaceAll(RegExp(r'\D'), '');

  bool _validPhone(String raw) {
    final d = _digits(raw);
    return RegExp(r'^0[67]\d{8}$').hasMatch(d);
  }

  Future<void> _submit() async {
    final service = _service;
    final slot = _slot;
    if (service == null || slot == null) return;
    final name = _name.text.trim();
    if (name.length < 2) {
      setState(() => _error = 'Tell us who is taking the chair.');
      return;
    }
    if (!_validPhone(_phone.text)) {
      setState(() => _error = 'Moroccan mobile — 06 or 07, ten digits.');
      return;
    }
    setState(() {
      _error = null;
      _submitting = true;
    });
    final store = NoubaScope.of(context);
    final apt = await store.addBooking(
      clientName: name,
      phone: _digits(_phone.text),
      serviceId: service.id,
      start: slot,
      note: _note.text.trim().isEmpty ? null : _note.text.trim(),
    );
    if (!mounted) return;
    await Navigator.of(context).push(
      NoubaPageRoute(page: ConfirmationScreen(appointment: apt)),
    );
    if (!mounted) return;
    setState(() {
      _submitting = false;
      _step = 0;
      _slot = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final store = NoubaScope.of(context);
    return Scaffold(
      body: PaperSheet(
        child: Column(
          children: [
            _Header(step: _step, onBack: () {
              if (_step == 0) {
                Navigator.pop(context);
              } else {
                setState(() => _step -= 1);
              }
            }),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 420),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: switch (_step) {
                  0 => _ServicesStep(
                      key: const ValueKey('services'),
                      services: store.services,
                      onSelect: (s) => setState(() {
                        _service = s;
                        _slot = null;
                        _step = 1;
                      }),
                    ),
                  1 => _WhenStep(
                      key: const ValueKey('when'),
                      store: store,
                      service: _service!,
                      day: _day!,
                      slot: _slot,
                      onDay: (d) => setState(() {
                        _day = d;
                        _slot = null;
                      }),
                      onSlot: (s) => setState(() => _slot = s),
                      onContinue: _slot == null
                          ? null
                          : () => setState(() => _step = 2),
                    ),
                  _ => _DetailsStep(
                      key: const ValueKey('details'),
                      service: _service!,
                      slot: _slot!,
                      name: _name,
                      phone: _phone,
                      note: _note,
                      error: _error,
                      submitting: _submitting,
                      onSubmit: _submit,
                    ),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.step, required this.onBack});

  final int step;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 168,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Hero(
                tag: 'hero-salon',
                child: Image.asset(
                  NoubaAssets.heroSalon,
                  fit: BoxFit.cover,
                  alignment: const Alignment(0, 0.2),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      NoubaColors.ink.withValues(alpha: 0.15),
                      NoubaColors.cream,
                    ],
                  ),
                ),
              ),
              SafeArea(
                bottom: false,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    onPressed: onBack,
                    icon: Icon(
                      LucideIcons.chevronLeft,
                      color: NoubaColors.cream,
                      size: 26,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EditorialCaption(MockData.salonType),
              const SizedBox(height: 4),
              Text(
                MockData.salonName,
                style: GoogleFonts.fraunces(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    LucideIcons.mapPin,
                    size: 14,
                    color: NoubaColors.olive,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    MockData.neighborhood,
                    style: GoogleFonts.outfit(
                      color: NoubaColors.olive,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${['Service', 'When', 'You'][step]}  ·  ${step + 1}/3',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: NoubaColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ServicesStep extends StatelessWidget {
  const _ServicesStep({
    super.key,
    required this.services,
    required this.onSelect,
  });

  final List<SalonService> services;
  final ValueChanged<SalonService> onSelect;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      itemCount: services.length,
      itemBuilder: (context, i) {
        final s = services[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: _ServiceEditorialCard(
            service: s,
            onTap: () => onSelect(s),
          )
              .animate()
              .fadeIn(duration: 480.ms, delay: (70 * i).ms)
              .slideY(begin: 0.08, end: 0),
        );
      },
    );
  }
}

class _ServiceEditorialCard extends StatelessWidget {
  const _ServiceEditorialCard({
    required this.service,
    required this.onTap,
  });

  final SalonService service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ArchImage(
              asset: service.imageAsset,
              height: 188,
              heroTag: 'service-${service.id}',
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    service.name,
                    style: GoogleFonts.fraunces(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  service.priceLabel,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: NoubaColors.terracotta,
                  ),
                ),
              ],
            ),
            Text(
              service.durationLabel,
              style: GoogleFonts.outfit(
                fontSize: 12,
                letterSpacing: 1.4,
                color: NoubaColors.gold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              service.description,
              style: GoogleFonts.outfit(
                fontSize: 13.5,
                height: 1.45,
                color: NoubaColors.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WhenStep extends StatelessWidget {
  const _WhenStep({
    super.key,
    required this.store,
    required this.service,
    required this.day,
    required this.slot,
    required this.onDay,
    required this.onSlot,
    required this.onContinue,
  });

  final NoubaStore store;
  final SalonService service;
  final tz.TZDateTime day;
  final tz.TZDateTime? slot;
  final ValueChanged<tz.TZDateTime> onDay;
  final ValueChanged<tz.TZDateTime> onSlot;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final days = Casa.nextDays(7);
    final slots = Casa.slotsFor(day, service.durationMinutes);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  service.name,
                  style: GoogleFonts.fraunces(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '10:00–20:00',
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: NoubaColors.olive,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 78,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: days.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final d = days[i];
              final sel = Casa.sameDay(d, day);
              return GestureDetector(
                onTap: () => onDay(d),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 58,
                  decoration: BoxDecoration(
                    color: sel ? NoubaColors.olive : NoubaColors.clay,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: sel
                          ? NoubaColors.olive
                          : NoubaColors.gold.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        Casa.dayName(d).toUpperCase(),
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          letterSpacing: 1,
                          color: sel ? NoubaColors.gold : NoubaColors.inkMuted,
                        ),
                      ),
                      Text(
                        Casa.dayNum(d),
                        style: GoogleFonts.fraunces(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: sel ? NoubaColors.cream : NoubaColors.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1.55,
            ),
            itemCount: slots.length,
            itemBuilder: (context, i) {
              final s = slots[i];
              final taken = store.isTaken(
                start: s,
                durationMinutes: service.durationMinutes,
              );
              final selected = slot != null &&
                  slot!.hour == s.hour &&
                  slot!.minute == s.minute &&
                  Casa.sameDay(slot!, s);
              return SlotChip(
                label: Casa.hm(s),
                selected: selected,
                taken: taken,
                onTap: () => onSlot(s),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: NoubaButton(
            label: slot == null ? 'Choose a time' : 'Continue · ${Casa.hm(slot!)}',
            onPressed: onContinue,
          ),
        ),
      ],
    );
  }
}

class _DetailsStep extends StatelessWidget {
  const _DetailsStep({
    super.key,
    required this.service,
    required this.slot,
    required this.name,
    required this.phone,
    required this.note,
    required this.error,
    required this.submitting,
    required this.onSubmit,
  });

  final SalonService service;
  final tz.TZDateTime slot;
  final TextEditingController name;
  final TextEditingController phone;
  final TextEditingController note;
  final String? error;
  final bool submitting;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
      children: [
        Text(
          '${service.name} · ${Casa.hm(slot)}',
          style: GoogleFonts.fraunces(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          Casa.fullDate(slot),
          style: GoogleFonts.outfit(color: NoubaColors.inkMuted),
        ),
        const SizedBox(height: 18),
        TextField(
          controller: name,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Your name'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: phone,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
          ],
          decoration: const InputDecoration(
            labelText: 'Phone',
            hintText: '06 00 00 00 00',
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: note,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Note for Fatima (optional)',
            hintText: 'Fringe a little shorter, visiting from Rabat…',
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NoubaColors.clay,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                LucideIcons.coins,
                color: NoubaColors.terracotta,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'A 50 MAD hold keeps your chair. Pay the rest at Maison Noor — cash or card.',
                  style: GoogleFonts.outfit(
                    fontSize: 13.5,
                    height: 1.4,
                    color: NoubaColors.ink,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (error != null) ...[
          const SizedBox(height: 12),
          Text(
            error!,
            style: GoogleFonts.outfit(color: NoubaColors.noShow),
          ),
        ],
        const SizedBox(height: 20),
        NoubaButton(
          label: submitting ? 'Holding your chair…' : 'Confirm rendez-vous',
          icon: LucideIcons.check,
          onPressed: submitting ? null : onSubmit,
        ),
      ],
    );
  }
}
