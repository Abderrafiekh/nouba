import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../data/assets.dart';
import '../data/mock_data.dart';
import '../theme/nouba_colors.dart';
import '../widgets/chrome.dart';
import 'owner/owner_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController(text: MockData.ownerEmail);
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _enter() {
    Navigator.of(context).pushAndRemoveUntil(
      NoubaPageRoute(page: const OwnerShell()),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PaperSheet(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Stack(
                children: [
                  ArchImage(
                    asset: NoubaAssets.casaStreet,
                    height: 280,
                    heroTag: 'casa-street',
                    alignment: const Alignment(0, -0.2),
                  ),
                  Positioned(
                    top: MediaQuery.paddingOf(context).top + 8,
                    left: 8,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        LucideIcons.chevronLeft,
                        color: NoubaColors.cream,
                        size: 26,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              sliver: SliverList.list(
                children: [
                  EditorialCaption('Maison Noor · owner')
                      .animate()
                      .fadeIn()
                      .slideY(begin: 0.2, end: 0),
                  const SizedBox(height: 10),
                  Text(
                    'Ahlan, Fatima.',
                    style: GoogleFonts.fraunces(
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
                      height: 1.05,
                      color: NoubaColors.ink,
                    ),
                  ).animate().fadeIn(delay: 80.ms),
                  const SizedBox(height: 8),
                  Text(
                    'The book is waiting. Continue with the demo — any password works.',
                    style: GoogleFonts.outfit(
                      color: NoubaColors.inkMuted,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 22),
                  const GoldHairline(),
                  const SizedBox(height: 22),
                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(
                        LucideIcons.mail,
                        color: NoubaColors.olive,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _password,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: 'anything at all',
                      prefixIcon: Icon(
                        LucideIcons.lockKeyhole,
                        color: NoubaColors.olive,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  NoubaButton(
                    label: 'Continue with demo',
                    icon: LucideIcons.sparkles,
                    onPressed: _enter,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    MockData.ownerEmail,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: NoubaColors.inkMuted,
                    ),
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
