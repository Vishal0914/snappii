import 'package:flutter/material.dart';
import '../edit_screen/edit_screen.dart';
import '../wallet_screen/wallet_screen.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xffFFFFFF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Color(0xFFBB93FF), size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Setting',
          style: TextStyle(
            color: Color(0xFFBB93FF),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        titleSpacing: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
           border: Border.all(width: 1,color: Color(0xffCCCCCC))
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _SettingItem(
                icon: Icons.person,
                label: 'Edit Profile',
                showArrow: false,
                isFirst: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const EditProfileScreen()),
                  );
                },
              ),
              _buildDivider(),
              _SettingItem(
                icon: Icons.account_balance_wallet,
                label: 'Wallet',
                showArrow: false,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const WalletScreen()),
                  );
                },
              ),
              _buildDivider(),
              _SettingItem(
                icon: Icons.currency_rupee,
                label: 'Refer & Earn',
                showArrow: false,
                onTap: () {},
              ),
              _buildDivider(),
              _SettingItem(
                icon: Icons.campaign,
                label: 'Campaign',
                showArrow: false,
                onTap: () {},
              ),
              _buildDivider(),
              _SettingItem(
                icon: Icons.person,
                label: 'Account',
                showArrow: true,
                onTap: () {},
              ),
              _buildDivider(),
              _SettingItem(
                icon: Icons.info_outline,
                label: 'About',
                showArrow: true,
                onTap: () {},
              ),
              _buildDivider(),
              _SettingItem(
                icon: Icons.help_outline,
                label: 'Help',
                showArrow: false,
                onTap: () {},
              ),
              _buildDivider(),
              _SettingItem(
                icon: Icons.logout,
                label: 'Logout',
                showArrow: false,
                isLast: true,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, thickness: 1, color: Color(0xffCCCCCC), indent: 16, endIndent: 16);
  }
}

class _SettingItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool showArrow;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onTap;

  const _SettingItem({
    required this.icon,
    required this.label,
    required this.showArrow,
    this.isFirst = false,
    this.isLast = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.vertical(
        top: isFirst ? const Radius.circular(16) : Radius.zero,
        bottom: isLast ? const Radius.circular(16) : Radius.zero,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: Colors.black87, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
            ),
            if (showArrow)
              const Icon(Icons.chevron_right, color: Colors.black54, size: 22),
          ],
        ),
      ),
    );
  }
}