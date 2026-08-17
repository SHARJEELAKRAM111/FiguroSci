import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../calculator/presentation/calculator_controller.dart';
import '../../../shared/widgets/figuro_logo.dart';

class SettingsScreen extends StatelessWidget {
  final CalculatorController controller;

  const SettingsScreen({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryColor = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings'),
          ),
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            children: [
              // Section: Appearance
              _buildSectionHeader(context, 'Appearance'),
              Card(
                elevation: 0,
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.brightness_auto_outlined),
                      title: const Text('System default'),
                      trailing: controller.themeMode == ThemeMode.system
                          ? Icon(Icons.check_circle_rounded, color: primaryColor)
                          : const Icon(Icons.radio_button_unchecked),
                      onTap: () => controller.setThemeMode(ThemeMode.system),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.light_mode_outlined),
                      title: const Text('Light Theme'),
                      trailing: controller.themeMode == ThemeMode.light
                          ? Icon(Icons.check_circle_rounded, color: primaryColor)
                          : const Icon(Icons.radio_button_unchecked),
                      onTap: () => controller.setThemeMode(ThemeMode.light),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.dark_mode_outlined),
                      title: const Text('Dark Theme'),
                      trailing: controller.themeMode == ThemeMode.dark
                          ? Icon(Icons.check_circle_rounded, color: primaryColor)
                          : const Icon(Icons.radio_button_unchecked),
                      onTap: () => controller.setThemeMode(ThemeMode.dark),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Section: Calculator Preferences
              _buildSectionHeader(context, 'Calculator Preferences'),
              Card(
                elevation: 0,
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Angle Mode Selector Section
                      Row(
                        children: [
                          const Icon(Icons.architecture_outlined, size: 22),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Default Angle Mode',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                              Text(
                                'Currently set to ${controller.angleMode.label}',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<AngleMode>(
                          segments: const [
                            ButtonSegment(value: AngleMode.deg, label: Text('DEG')),
                            ButtonSegment(value: AngleMode.rad, label: Text('RAD')),
                            ButtonSegment(value: AngleMode.grad, label: Text('GRAD')),
                          ],
                          selected: {controller.angleMode},
                          onSelectionChanged: (Set<AngleMode> selected) {
                            controller.setAngleMode(selected.first);
                          },
                        ),
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0),
                        child: Divider(height: 1),
                      ),

                      // Decimal Precision Section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.numbers_outlined, size: 22),
                              const SizedBox(width: 12),
                              const Text(
                                'Decimal Precision',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: primaryColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${controller.precision} decimals',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: controller.precision.toDouble(),
                        min: 2,
                        max: 10,
                        divisions: 8,
                        label: '${controller.precision} decimals',
                        activeColor: primaryColor,
                        onChanged: (val) {
                          controller.setPrecision(val.toInt());
                        },
                      ),

                      const Divider(height: 1),

                      // Haptic Feedback Toggle
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        secondary: const Icon(Icons.vibration_outlined),
                        title: const Text('Haptic Feedback', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        subtitle: const Text('Vibrate on button presses'),
                        value: controller.hapticsEnabled,
                        activeTrackColor: primaryColor.withValues(alpha: 0.5),
                        onChanged: controller.setHapticsEnabled,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Section: Data & Storage
              _buildSectionHeader(context, 'Data & Storage'),
              Card(
                elevation: 0,
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                child: ListTile(
                  leading: const Icon(Icons.delete_outline_rounded, color: Colors.red),
                  title: const Text('Clear Calculation History', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
                  subtitle: const Text('Remove all stored previous calculations'),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Clear History'),
                        content: const Text('Are you sure you want to delete all calculation history?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              controller.clearHistory();
                              Navigator.pop(ctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Calculation history cleared'),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: const Text('Clear All', style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 28),

              // Section: About
              Center(
                child: Column(
                  children: [
                    const FiguroLogo(size: 40),
                    const SizedBox(height: 8),
                    Text(
                      AppConstants.appSubtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Version ${AppConstants.appVersion}',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}
