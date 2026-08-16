import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../data/models.dart';
import '../../data/nouba_store.dart';
import '../../theme/nouba_colors.dart';
import '../../widgets/chrome.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = NoubaScope.of(context);
    return SafeArea(
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        itemCount: store.services.length + 1,
        itemBuilder: (context, i) {
          if (i == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 18, left: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const EditorialCaption('The menu'),
                  Text(
                    'Services',
                    style: GoogleFonts.fraunces(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Looks editable — tap a card to restyle the offering.',
                    style: GoogleFonts.outfit(
                      color: NoubaColors.inkMuted,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            );
          }
          final s = store.services[i - 1];
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: _ServiceEditorCard(service: s)
                .animate()
                .fadeIn(delay: (70 * i).ms)
                .slideY(begin: 0.06, end: 0),
          );
        },
      ),
    );
  }
}

class _ServiceEditorCard extends StatelessWidget {
  const _ServiceEditorCard({required this.service});
  final SalonService service;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _edit(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ArchImage(
                asset: service.imageAsset,
                height: 176,
                heroTag: 'owner-service-${service.id}',
              ),
              Positioned(
                right: 12,
                bottom: 18,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: NoubaColors.cream,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.pencil,
                    size: 16,
                    color: NoubaColors.olive,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  service.name,
                  style: GoogleFonts.fraunces(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                service.priceLabel,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w600,
                  color: NoubaColors.terracotta,
                ),
              ),
            ],
          ),
          Text(
            service.durationLabel,
            style: GoogleFonts.outfit(fontSize: 12, color: NoubaColors.gold),
          ),
          const SizedBox(height: 4),
          Text(
            service.description,
            style: GoogleFonts.outfit(
              fontSize: 13.5,
              height: 1.4,
              color: NoubaColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _edit(BuildContext context) async {
    final name = TextEditingController(text: service.name);
    final price = TextEditingController(text: '${service.priceMad}');
    final duration = TextEditingController(text: '${service.durationMinutes}');
    final desc = TextEditingController(text: service.description);
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: NoubaColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            20,
            24,
            24 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: NoubaColors.sand,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Edit service',
                style: GoogleFonts.fraunces(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
              const SizedBox(height: 10),
              TextField(
                controller: price,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Price (MAD)'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: duration,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Duration (minutes)'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: desc,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              const SizedBox(height: 18),
              NoubaButton(
                label: 'Save',
                onPressed: () => Navigator.pop(context, true),
              ),
            ],
          ),
        );
      },
    );
    if (saved == true && context.mounted) {
      await NoubaScope.of(context).updateService(
        service.copyWith(
          name: name.text.trim(),
          priceMad: int.tryParse(price.text) ?? service.priceMad,
          durationMinutes: int.tryParse(duration.text) ?? service.durationMinutes,
          description: desc.text.trim(),
        ),
      );
    }
    name.dispose();
    price.dispose();
    duration.dispose();
    desc.dispose();
  }
}
