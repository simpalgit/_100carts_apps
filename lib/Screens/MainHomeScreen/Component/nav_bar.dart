import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Utils/appcolors.dart';

class NavBar extends StatelessWidget {
  final int pageIndex;
  final Function(int) onTap;

  const NavBar({
    super.key,
    required this.pageIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      decoration: BoxDecoration(
        color: whiteColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 0,
            blurRadius: 16,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              index: 0,
              icon: Icons.home_rounded,
              label: 'Home',
              activeColor: primaryPurple,
              hasAura: true,
            ),
            _buildNavItem(
              index: 1,
              icon: Icons.grid_view_rounded,
              label: 'Categories',
              activeColor: primaryPurple,
            ),
            _buildNavItem(
              index: 2,
              icon: Icons.bolt_rounded,
              label: 'Deals',
              activeColor: const Color(0xFFFF9100),
            ),
            _buildNavItem(
              index: 3,
              icon: Icons.account_balance_wallet_rounded,
              label: 'My Wallet',
              activeColor: const Color(0xFF00C853),
              isWallet: true,
            ),
            _buildNavItem(
              index: 4,
              icon: Icons.person_outline_rounded,
              label: 'Account',
              activeColor: primaryPurple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required Color activeColor,
    bool hasAura = false,
    bool isWallet = false,
  }) {
    final bool isSelected = pageIndex == index;
    final Color itemColor = isSelected ? activeColor : const Color(0xFF6B7280);

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSelected && hasAura)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
                  decoration: BoxDecoration(
                    color: activeColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    icon,
                    size: 24,
                    color: activeColor,
                  ),
                )
              else if (isWallet)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00C853).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.account_balance_wallet_rounded,
                        size: 17,
                        color: Color(0xFF00C853),
                      ),
                      const SizedBox(width: 1),
                      Text(
                        "₹",
                        style: GoogleFonts.mukta(
                          color: const Color(0xFF00C853),
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Icon(
                  icon,
                  size: 24,
                  color: itemColor,
                ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.mukta(
                  fontSize: 11,
                  color: itemColor,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
