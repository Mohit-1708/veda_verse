import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/ayur_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -------------------- Section 1: Profile Header --------------------
            _profileHeader(context),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // -------------------- Section 2: Health Summary --------------------
                  const SectionHeader(
                    title: "Your Wellness Snapshot",
                    subtitle: "Key insights into your health.",
                    icon: Icons.insights,
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: _buildHealthSummaryCard(
                          context,
                          icon: Icons.grass,
                          title: "Prakriti Type",
                          value: "Pitta",
                          color: AppColors.pitta,
                          onTap: () {
                            // TODO: Show Prakriti explanation
                            debugPrint("Prakriti info tapped");
                          },
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _buildHealthSummaryCard(
                          context,
                          icon: Icons.self_improvement,
                          title: "Avg. Stress Level",
                          value: "Moderate",
                          color: AppColors.kapha,
                          onTap: () {
                            // TODO: Show stress level details
                            debugPrint("Stress level info tapped");
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: TextButton.icon(
                      onPressed: () {
                        // TODO: Navigate to detailed health report screen
                        debugPrint("View detailed report tapped");
                      },
                      icon: const Icon(Icons.assessment),
                      label: const Text(
                        "View Detailed Report",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // -------------------- Section 3: My Activity --------------------
                  const SectionHeader(
                    title: "Your Wellness Journey",
                    subtitle: "Track your progress and access resources.",
                    icon: Icons.route_outlined,
                  ),
                  const SizedBox(height: 15),
                  _buildActivityListItem(
                    context,
                    icon: Icons.calendar_today,
                    title: "My Appointments",
                    subtitle: "View past & upcoming consultations",
                    onTap: () {
                      // TODO: Navigate to Appointments screen
                      debugPrint("My Appointments tapped");
                    },
                  ),
                  _buildActivityListItem(
                    context,
                    icon: Icons.menu_book,
                    title: "My Plans & Recommendations",
                    subtitle: "Ayurveda, Yoga, Diet plans & insights",
                    onTap: () {
                      // TODO: Navigate to Plans screen
                      debugPrint("My Plans tapped");
                    },
                  ),

                  const SizedBox(height: 26),

                  // -------------------- Section 4: Account & Support --------------------
                  const SectionHeader(
                    title: "Manage Your Account",
                    subtitle: "Update info and get support.",
                    icon: Icons.settings_outlined,
                  ),
                  const SizedBox(height: 15),
                  AyurCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        _buildAccountOption(
                          context,
                          icon: Icons.person_outline,
                          title: "Edit Profile Info",
                          onTap: () {
                            // TODO: Navigate to Edit Profile screen
                            debugPrint("Edit Profile Info tapped");
                          },
                        ),
                        _buildAccountOption(
                          context,
                          icon: Icons.lock_outline,
                          title: "Change Password",
                          onTap: () {
                            // TODO: Navigate to Change Password screen
                            debugPrint("Change Password tapped");
                          },
                        ),
                        _buildAccountOption(
                          context,
                          icon: Icons.privacy_tip_outlined,
                          title: "Privacy Policy",
                          onTap: () {
                            // TODO: Navigate to Privacy Policy screen
                            debugPrint("Privacy Policy tapped");
                          },
                        ),
                        _buildAccountOption(
                          context,
                          icon: Icons.help_outline,
                          title: "Help & Support",
                          onTap: () {
                            // TODO: Navigate to Help & Support screen
                            debugPrint("Help & Support tapped");
                          },
                        ),
                        const Divider(height: 1, indent: 16, endIndent: 16),
                        _buildAccountOption(
                          context,
                          icon: Icons.logout,
                          title: "Logout",
                          isDestructive: true, // For logout button styling
                          onTap: () {
                            // TODO: Implement logout logic
                            debugPrint("Logout tapped");
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Center(
                    child: Column(
                      children: [
                        Icon(Icons.spa, color: AppColors.saffron, size: 20),
                        SizedBox(height: 4),
                        Text(
                          "App Version 1.2.0",
                          style: TextStyle(
                              color: AppColors.textMuted, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -24,
            top: 10,
            child: Icon(Icons.spa,
                size: 140, color: Colors.white.withValues(alpha: 0.07)),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              child: Column(
                children: [
                  Text(
                    "My Profile",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.saffronLight,
                          fontSize: 20,
                        ),
                  ),
                  const SizedBox(height: 18),
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [AppColors.saffron, AppColors.terracotta],
                          ),
                        ),
                        child: const CircleAvatar(
                          radius: 56,
                          backgroundImage:
                              AssetImage('assets/images/avatar.jpg'),
                          backgroundColor: AppColors.primaryLight,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: GestureDetector(
                          onTap: () {
                            debugPrint("Edit profile picture tapped");
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.saffron,
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(Icons.camera_alt,
                                color: Colors.white, size: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "Maya Singh",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontSize: 26,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "maya.singh@example.com",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reusable widget for health summary cards
  Widget _buildHealthSummaryCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    VoidCallback? onTap,
  }) {
    return AyurCard(
      onTap: onTap,
      color: color.withValues(alpha: 0.08),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 20,
                  color: color,
                ),
          ),
        ],
      ),
    );
  }

  // Reusable widget for activity list items
  Widget _buildActivityListItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: AyurCard(
        onTap: onTap,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primary, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: AppColors.saffron, size: 16),
          ],
        ),
      ),
    );
  }

  // Reusable widget for account options
  Widget _buildAccountOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    VoidCallback? onTap,
    bool isDestructive = false, // For logout button
  }) {
    final color = isDestructive ? AppColors.terracotta : AppColors.text;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        child: Row(
          children: [
            Icon(icon,
                color: isDestructive ? AppColors.terracotta : AppColors.primary,
                size: 22),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                title,
                style: TextStyle(fontSize: 16, color: color),
              ),
            ),
            if (!isDestructive)
              const Icon(Icons.arrow_forward_ios,
                  color: AppColors.textMuted, size: 14),
          ],
        ),
      ),
    );
  }
}
