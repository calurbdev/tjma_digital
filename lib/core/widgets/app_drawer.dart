import 'package:flutter/material.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import '../constants/app_urls.dart';
import '../theme/app_colors.dart';
import '../utils/url_launcher_util.dart';
import 'logo_placeholder.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Drawer(
      child: Container(
        color: theme.primaryColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                  color: theme.primaryColor,
                  border: const Border(bottom: BorderSide(color: Colors.white24))
              ),
              child: const Center(child: LogoPlaceholder()),
            ),
            _buildDrawerItem(Icons.home_outlined, l10n.home, () => Navigator.pop(context)),
            const Divider(color: Colors.white24),

            _buildDrawerItem(Icons.newspaper_outlined, l10n.news,
                    () => UrlLauncherUtil.launchWebUrl(context, AppUrls.noticias)),
            _buildDrawerItem(Icons.chat_outlined, l10n.forService,
                    () => Navigator.pushNamed(context, '/para-atendimento')),
            _buildDrawerItem(Icons.support_agent_rounded, l10n.contactNumbers,
                    () => Navigator.pushNamed(context, '/numeros-de-contato')),
            _buildDrawerItem(Icons.quiz_outlined, l10n.faq,
                    () => Navigator.pushNamed(context, '/duvidas-frequentes')),
            _buildDrawerItem(Icons.settings, l10n.settingsTitle,
                    () => Navigator.pushNamed(context, '/configuracoes')),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.accentTeal),
      title: Text(
        title,
        style: const TextStyle(color: AppColors.textLight, fontSize: 14),
      ),
      onTap: onTap,
      dense: true,
      visualDensity: VisualDensity.compact,
    );
  }
}