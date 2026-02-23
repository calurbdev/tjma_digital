import 'package:flutter/material.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/logo_placeholder.dart';
import '../../../../core/utils/url_launcher_util.dart';
import '../../../../core/constants/app_urls.dart';

class OuvidoriaScreen extends StatelessWidget {
  const OuvidoriaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyMedium?.color;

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
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.serviceChannels,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
            ),
            const SizedBox(height: 32),

            _buildContactSection(
              icon: Icons.person,
              title: l10n.inPersonService,
              theme: theme,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.forumName, style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
                  const SizedBox(height: 4),
                  Text(l10n.forumAddress, style: TextStyle(color: textColor)),
                  const SizedBox(height: 8),
                  Text.rich(
                    TextSpan(
                      text: l10n.businessHoursPrefix,
                      style: TextStyle(color: textColor),
                      children: [
                        TextSpan(text: l10n.businessHours, style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            _buildContactSection(
              icon: Icons.computer,
              title: l10n.electronicService,
              theme: theme,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.onlineForm, style: TextStyle(color: textColor)),
                  const SizedBox(height: 8),
                  _buildLinkText(
                    l10n.sendManifestation,
                    onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.formularioEletronico),
                  ),
                ],
              ),
            ),

            _buildContactSection(
              icon: Icons.phone,
              title: l10n.telephoneService,
              theme: theme,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.teleOuvidoria, style: TextStyle(color: textColor)),
                      Expanded(
                        child: _buildLinkText('0800-7071581 ou (98) 2055-2000', onTap: () {}),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(l10n.byWhatsapp, style: TextStyle(color: textColor)),
                      _buildLinkText('(98) 98880.5251', onTap: () {}),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text.rich(
                    TextSpan(
                      text: l10n.businessHoursPrefix,
                      style: TextStyle(color: textColor),
                      children: [
                        TextSpan(text: l10n.businessHoursShort, style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            _buildContactSection(
              icon: Icons.headset_mic,
              title: l10n.virtualCounterService,
              theme: theme,
              content: Row(
                children: [
                  _buildLinkText(
                    l10n.accessVirtualCounter,
                    onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.balcaoVirtual),
                  ),
                ],
              ),
            ),

            _buildContactSection(
              icon: Icons.mark_email_read,
              title: l10n.emailService,
              theme: theme,
              content: _buildLinkText('ouvidoria@tjma.jus.br', onTap: () {}),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildContactSection({required IconData icon, required String title, required ThemeData theme, required Widget content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, color: theme.primaryColor, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: theme.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.only(left: 36.0),
            child: content,
          ),
        ],
      ),
    );
  }

  Widget _buildLinkText(String text, {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF1976D2),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}