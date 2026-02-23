import 'package:flutter/material.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/logo_placeholder.dart';
import '../../../../core/utils/url_launcher_util.dart';
import '../../../../core/constants/app_urls.dart';

class ConsultaProcessualScreen extends StatelessWidget {
  const ConsultaProcessualScreen({super.key});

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
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            Row(
              children: [
                Icon(
                  Icons.search_outlined,
                  size: 56,
                  color: theme.primaryColor,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    l10n.processConsultation.replaceFirst(' ', '\n'),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: theme.primaryColor,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 60),

            // Botão PJe 1º Grau
            _buildPjeButton(
              title: l10n.pje1stDegree,
              theme: theme,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.pje1Grau),
            ),
            const SizedBox(height: 20),

            // Botão PJe 2º Grau
            _buildPjeButton(
              title: l10n.pje2ndDegree,
              theme: theme,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.pje2Grau),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPjeButton({required String title, required ThemeData theme, required VoidCallback onTap}) {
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
                const Icon(Icons.gavel, color: AppColors.accentTeal, size: 28),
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