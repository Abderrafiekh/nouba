import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../data/casablanca.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../data/nouba_store.dart';
import '../theme/nouba_colors.dart';
import '../widgets/chrome.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key, required this.appointment});

  final Appointment appointment;

  @override
  Widget build(BuildContext context) {
    final store = NoubaScope.of(context);
    final service = store.serviceById(appointment.serviceId);
    final template = store.settings.reminderTemplate.replaceAll(
      '{time}',
      appointment.timeLabel,
    );
    final when = Casa.wall(
      appointment.year,
      appointment.month,
      appointment.day,
      appointment.hour,
      appointment.minute,
    );

    return Scaffold(
      body: PaperSheet(
        zelligeOpacity: 0.16,
        child: Stack(
          children: [
            const Positioned.fill(child: GoldDust()),
            SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: EditorialCaption('Rendez-vous confirmé'),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "It's yours.",
                      style: GoogleFonts.fraunces(
                        fontSize: 44,
                        fontWeight: FontWeight.w600,
                        height: 1.0,
                        fontStyle: FontStyle.italic,
                      ),
                    ).animate().fadeIn().scale(
                          begin: const Offset(0.96, 0.96),
                          end: const Offset(1, 1),
                        ),
                    const SizedBox(height: 8),
                    Text(
                      'A chair at ${MockData.salonName}, ${Casa.fullDate(when)}.',
                      style: GoogleFonts.outfit(
                        color: NoubaColors.inkMuted,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 22),
                    ArchImage(
                      asset: service.imageAsset,
                      height: 210,
                      heroTag: 'service-${service.id}',
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: NoubaColors.clay,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: NoubaColors.gold.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.name,
                            style: GoogleFonts.fraunces(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${appointment.timeLabel}  ·  ${service.durationLabel}  ·  ${service.priceLabel}',
                            style: GoogleFonts.outfit(
                              color: NoubaColors.terracotta,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 14),
                          const GoldHairline(width: 40),
                          const SizedBox(height: 14),
                          Text(
                            appointment.clientName,
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            appointment.phone,
                            style: GoogleFonts.outfit(color: NoubaColors.inkMuted),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                LucideIcons.messageCircle,
                                color: NoubaColors.olive,
                                size: 22,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  template,
                                  style: GoogleFonts.outfit(
                                    fontSize: 13.5,
                                    height: 1.45,
                                    fontStyle: FontStyle.italic,
                                    color: NoubaColors.olive,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'A 50 MAD hold keeps your chair. Pay the rest at the salon — cash or card.',
                            style: GoogleFonts.outfit(
                              fontSize: 12.5,
                              height: 1.4,
                              color: NoubaColors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.06, end: 0),
                    const SizedBox(height: 28),
                    NoubaButton(
                      label: 'Back to Nouba',
                      onPressed: () {
                        Navigator.of(context).popUntil((r) => r.isFirst);
                      },
                    ),
                    const SizedBox(height: 10),
                    NoubaButton(
                      label: 'Book another',
                      filled: false,
                      olive: true,
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
