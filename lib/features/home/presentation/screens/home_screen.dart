import 'package:flutter/material.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_drawer.dart';
import '../../../../core/widgets/logo_placeholder.dart';
import '../../../../core/constants/app_urls.dart';
import '../../../../core/utils/url_launcher_util.dart';
import '../widgets/home_menu_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.accentTeal),
        title: const LogoPlaceholder(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.welcomeTitle,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.welcomeDescription,
              style: TextStyle(
                  color: theme.textTheme.bodyMedium?.color,
                  fontSize: 14,
                  height: 1.4
              ),
            ),
            const SizedBox(height: 24),

            HomeMenuButton(
              icon: Icons.person_outline,
              title: l10n.selfServiceLawyers,
              onTap: () => Navigator.pushNamed(context, '/autoatendimento'),
            ),
            HomeMenuButton(
              icon: Icons.block,
              title: l10n.pjeUnavailability,
              backgroundColor: theme.primaryColor.withOpacity(0.9),
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.indisponibilidade),
            ),
            HomeMenuButton(
              icon: Icons.search_outlined,
              title: l10n.processConsultation,
              onTap: () => Navigator.pushNamed(context, '/consulta-processual'),
            ),
            HomeMenuButton(
              icon: Icons.location_city,
              title: l10n.unitConsultation,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.consultaUnidades),
            ),
            HomeMenuButton(
              icon: Icons.description,
              title: l10n.issueCertificate,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.emitirCertidao),
            ),
            HomeMenuButton(
              icon: Icons.laptop_mac,
              title: l10n.onlineAtermacao,
              onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.atermacaoOnline),
            ),
            HomeMenuButton(
              icon: Icons.support_agent,
              title: l10n.ombudsman,
              onTap: () => Navigator.pushNamed(context, '/ouvidoria'),
            ),
          ],
        ),
      ),
    );
  }
}