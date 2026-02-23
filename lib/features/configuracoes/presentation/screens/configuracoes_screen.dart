import 'package:flutter/material.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/logo_placeholder.dart';
import '../../../../core/controllers/settings_controller.dart';

class ConfiguracoesScreen extends StatelessWidget {
  const ConfiguracoesScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return ListenableBuilder(
        listenable: SettingsController.instance,
        builder: (context, child) {
          final controller = SettingsController.instance;
          final l10n = AppLocalizations.of(context)!;
          final theme = Theme.of(context);

          return Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            appBar: AppBar(
              backgroundColor: theme.appBarTheme.backgroundColor,
              elevation: 0,
              centerTitle: true,
              iconTheme: const IconThemeData(color: AppColors.accentTeal),
              title: const LogoPlaceholder(),
            ),
            body: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              children: [
                Text(
                  l10n.settingsTitle,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
                const SizedBox(height: 32),

                _buildLanguageSelector(controller, l10n, theme),
                const Divider(height: 32),

                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  activeColor: AppColors.accentTeal,
                  title: Text(
                    l10n.darkTheme,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                  value: controller.themeMode == ThemeMode.dark,
                  onChanged: (bool value) => controller.updateThemeMode(value),
                ),
                const Divider(height: 32),

                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  activeColor: AppColors.accentTeal,
                  title: Text(
                    l10n.privacyScreen,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      l10n.privacyDescription,
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                        height: 1.4,
                      ),
                    ),
                  ),
                  value: controller.isPrivacyActive,
                  onChanged: (bool value) => controller.updatePrivacy(value),
                ),
              ],
            ),
          );
        }
    );
  }

  Widget _buildLanguageSelector(SettingsController controller, AppLocalizations l10n, ThemeData theme) {

    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          l10n.appLanguage,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: theme.textTheme.bodyLarge?.color,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: isDark ? Colors.white12 : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isDark ? Colors.white24 : Colors.grey.shade300,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: controller.language,
              icon: const Icon(Icons.arrow_drop_down, color: AppColors.accentTeal),
              dropdownColor: theme.cardTheme.color,
              style: TextStyle(
                color: theme.textTheme.bodyLarge?.color,
                fontSize: 16,
              ),
              items: const [
                DropdownMenuItem(value: 'pt', child: Text('Português')),
                DropdownMenuItem(value: 'es', child: Text('Español')),
                DropdownMenuItem(value: 'en', child: Text('English')),
              ],
              onChanged: (String? newValue) {
                if (newValue != null) controller.updateLanguage(newValue);
              },
            ),
          ),
        ),
      ],
    );
  }
}