import 'package:flutter/material.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/logo_placeholder.dart';
import '../../../../core/constants/app_urls.dart';
import '../../../../core/utils/url_launcher_util.dart';

class ParaAtendimentoScreen extends StatelessWidget {
  const ParaAtendimentoScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            _buildSectionTitle(l10n.telejudiciary, theme),
            const SizedBox(height: 40),

            _buildPjeButton(
              title: l10n.chat,
              icon: Icons.forum_outlined,
              theme: theme,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.tjmaChat),
            ),
            const SizedBox(height: 15),

            _buildPjeButton(
              title: l10n.telegram,
              icon: Icons.telegram,
              theme: theme,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.telegramTelejudiciario),
            ),

            const SizedBox(height: 40),
            _buildSectionTitle(l10n.itSupport, theme),
            const SizedBox(height: 40),

            _buildPjeButton(
              title: l10n.chat,
              icon: Icons.forum_outlined,
              theme: theme,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.tjmaChat),
            ),
            const SizedBox(height: 15),

            _buildPjeButton(
              title: l10n.telegram,
              icon: Icons.telegram,
              theme: theme,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.telegramInformatica),
            ),
            const SizedBox(height: 15),

            _buildPjeButton(
              title: l10n.whatsapp,
              icon: FontAwesomeIcons.whatsapp,
              theme: theme,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.tjmaWhatsapp),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, ThemeData theme) {
    return Row(
      children: [
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: theme.primaryColor,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPjeButton({
    required String title,
    required IconData icon,
    required ThemeData theme,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: theme.primaryColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
            child: Row(
              children: [
                Icon(icon, color: AppColors.accentTeal, size: 28),
                Expanded(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textLight,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.accentTeal, size: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}