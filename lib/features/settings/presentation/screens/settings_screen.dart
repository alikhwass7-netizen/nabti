import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../bloc/settings_bloc.dart';
import '../bloc/settings_event.dart';
import '../bloc/settings_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, state) {
            final currentLocale = state is SettingsLoadedState
                ? state.locale
                : const Locale('ar');
            final currentThemeMode = state is SettingsLoadedState
                ? state.themeMode
                : ThemeMode.system;

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              physics: const BouncingScrollPhysics(),
              children: [
                // 1. App Language Section
                _buildSectionHeader(
                  context,
                  l10n.language,
                  Icons.language_rounded,
                ),
                const SizedBox(height: 8),
                AppCard(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      _buildOptionTile(
                        context,
                        title: l10n.arabic,
                        isSelected: currentLocale.languageCode == 'ar',
                        onTap: () {
                          context.read<SettingsBloc>().add(
                            const ChangeLocaleEvent(Locale('ar')),
                          );
                        },
                      ),
                      const Divider(height: 1),
                      _buildOptionTile(
                        context,
                        title: l10n.english,
                        isSelected: currentLocale.languageCode == 'en',
                        onTap: () {
                          context.read<SettingsBloc>().add(
                            const ChangeLocaleEvent(Locale('en')),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // 2. Appearance & Theme Section
                _buildSectionHeader(
                  context,
                  l10n.appearance,
                  Icons.palette_outlined,
                ),
                const SizedBox(height: 8),
                AppCard(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      _buildOptionTile(
                        context,
                        title: l10n.themeSystem,
                        isSelected: currentThemeMode == ThemeMode.system,
                        onTap: () {
                          context.read<SettingsBloc>().add(
                            const ChangeThemeModeEvent(ThemeMode.system),
                          );
                        },
                      ),
                      const Divider(height: 1),
                      _buildOptionTile(
                        context,
                        title: l10n.themeLight,
                        isSelected: currentThemeMode == ThemeMode.light,
                        onTap: () {
                          context.read<SettingsBloc>().add(
                            const ChangeThemeModeEvent(ThemeMode.light),
                          );
                        },
                      ),
                      const Divider(height: 1),
                      _buildOptionTile(
                        context,
                        title: l10n.themeDark,
                        isSelected: currentThemeMode == ThemeMode.dark,
                        onTap: () {
                          context.read<SettingsBloc>().add(
                            const ChangeThemeModeEvent(ThemeMode.dark),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // 3. Care & Watering Reminders Section
                _buildSectionHeader(
                  context,
                  isArabic
                      ? 'تنبيهات العناية والري'
                      : 'Care & Watering Reminders',
                  Icons.notifications_active_outlined,
                ),
                const SizedBox(height: 8),
                AppCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isArabic
                            ? 'إشعارات دورية لمواعيد ري وتفقد نباتاتك في الوقت المناسب.'
                            : 'Periodic system reminders for watering and checking your plants on schedule.',
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.send_rounded, size: 18),
                          label: Text(
                            isArabic
                                ? 'إرسال إشعار تذكير تجريبي الآن'
                                : 'Send Test Care Notification',
                          ),
                          onPressed: () async {
                            final granted = await NotificationService()
                                .requestPermission();
                            if (granted) {
                              await NotificationService().showInstantNotification(
                                id: 999,
                                title: isArabic
                                    ? 'نبتي 🌱 تذكير بالعناية'
                                    : 'Nabti 🌱 Plant Care Reminder',
                                body: isArabic
                                    ? 'حان وقت تفقد رطوبة التربة وري نباتاتك المستحقة اليوم!'
                                    : 'Time to check soil moisture and water your due plants today!',
                              );
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      isArabic
                                          ? 'تم إرسال إشعار التذكير بنجاح 🌱'
                                          : 'Care reminder notification sent successfully! 🌱',
                                    ),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            } else {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      isArabic
                                          ? 'يرجى السماح بالإشعارات من إعدادات النظام'
                                          : 'Please enable notifications in system settings',
                                    ),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    IconData icon,
  ) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildOptionTile(
    BuildContext context, {
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurface,
                ),
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : (isDark ? Colors.white38 : Colors.black26),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
