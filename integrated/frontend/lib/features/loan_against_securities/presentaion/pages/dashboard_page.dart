import 'package:flutter/material.dart';
import '../../../../../../core/constants/colors.dart';
import 'loan_login_page.dart';

class DashboardPage extends StatelessWidget {
  final String userName;
  final String customerId;

  const DashboardPage({
    super.key,
    required this.userName,
    required this.customerId,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          /// ── Top Header ─────────────────────────────────────
          const _TopHeader(),

          /// ── Nav Bar ────────────────────────────────────────
          const _NavBar(),

          /// ── Body ───────────────────────────────────────────
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                isMobile ? 20 : 60,
                40,
                isMobile ? 20 : 60,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'WELCOME',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: AppColors.linkBlue,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    userName,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),

                  Text(
                    'Customer ID: $customerId',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.linkBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// ── Footer ─────────────────────────────────────────
          const _Footer(),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// ── Top Header ──────────────────────────────────────────
////////////////////////////////////////////////////////////

class _TopHeader extends StatelessWidget {
  const _TopHeader();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Container(
      color: AppColors.darkNavy,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 24,
        vertical: 12,
      ),
      child: Row(
        children: [
          Image.asset(
            "assets/images/hdfc_logo.png",
            height: isMobile ? 28 : 40,
          ),

          if (!isMobile) ...[
            Container(
              height: 28,
              width: 1,
              color: Colors.white38,
              margin: const EdgeInsets.symmetric(horizontal: 24),
            ),
            const Text(
              'Loan against Securities',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],

          const Spacer(),

          Image.asset(
            'assets/images/shieldfull.png',
            height: isMobile ? 32 : 48,
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// ── Nav Bar ─────────────────────────────────────────────
////////////////////////////////////////////////////////////

class _NavBar extends StatelessWidget {
  const _NavBar();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Container(
      color: AppColors.navyBlue,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (!isMobile) ...[
            _NavItem(label: 'Home', onTap: () {}),
            const SizedBox(width: 20),
            _NavDivider(),
            const SizedBox(width: 20),
            _NavItem(label: 'Services', onTap: () {}),
            const SizedBox(width: 20),
            _NavDivider(),
            const SizedBox(width: 20),
            _NavItem(label: 'Help', onTap: () {}),
            const SizedBox(width: 20),
            _NavDivider(),
            const SizedBox(width: 20),
            _NavItem(label: 'About', onTap: () {}),
          ] else ...[
            _NavItem(label: 'Home', onTap: () {}),
          ],

          const Spacer(),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoanLoginPage()),
                  (route) => false,
                );
              },
              icon: const Icon(Icons.logout, color: Colors.white, size: 18),
              label: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lgbBg,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
    );
  }
}

class _NavDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(height: 20, width: 1, color: Colors.white38);
  }
}

////////////////////////////////////////////////////////////
/// ── Footer ──────────────────────────────────────────────
////////////////////////////////////////////////////////////

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkNavy,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: const Center(
        child: Text(
          '@C Copyright HDFC Bank Ltd.',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ),
    );
  }
}
