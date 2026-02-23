import 'package:flutter/material.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/logo_placeholder.dart';
import '../../../../core/utils/url_launcher_util.dart';

class TutorialItemModel {
  final String title;
  final IconData icon;
  final String url;

  const TutorialItemModel({
    required this.title,
    required this.icon,
    required this.url,
  });
}

class AutoatendimentoAdvogadosScreen extends StatelessWidget {
  const AutoatendimentoAdvogadosScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);


    final List<TutorialItemModel> tutoriais = [
      TutorialItemModel(
        title: l10n.tutorialPjeOffice,
        icon: Icons.settings_applications,
        url: 'https://exemplo.com/pjeoffice', // TODO: Substituir link real
      ),
      TutorialItemModel(
        title: l10n.tutorialFirstAccess,
        icon: Icons.login,
        url: 'https://exemplo.com/primeiro-acesso', // TODO: Substituir link real
      ),
      TutorialItemModel(
        title: l10n.tutorialFlags,
        icon: Icons.web,
        url: 'https://exemplo.com/flags', // TODO: Substituir link real
      ),
      TutorialItemModel(
        title: l10n.tutorialCutVideos,
        icon: Icons.video_library,
        url: 'https://exemplo.com/cortar-videos', // TODO: Substituir link real
      ),
      TutorialItemModel(
        title: l10n.tutorialSignPdf,
        icon: Icons.picture_as_pdf,
        url: 'https://exemplo.com/assinar-pdf', // TODO: Substituir link real
      ),
      TutorialItemModel(
        title: l10n.tutorialEnableProcess,
        icon: Icons.gavel,
        url: 'https://exemplo.com/habilitar-processo', // TODO: Substituir link real
      ),
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.accentTeal),
        title: const LogoPlaceholder(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Text(
              l10n.selfServiceLawyers,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              itemCount: tutoriais.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final tutorial = tutoriais[index];
                return TutorialCardWidget(
                  tutorial: tutorial,
                  theme: theme,
                  onTap: () => UrlLauncherUtil.launchWebUrl(context, tutorial.url),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TutorialCardWidget extends StatelessWidget {
  final TutorialItemModel tutorial;
  final ThemeData theme;
  final VoidCallback onTap;

  const TutorialCardWidget({
    super.key,
    required this.tutorial,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.accentTeal.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(tutorial.icon, color: AppColors.accentTeal, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    tutorial.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                ),
                Icon(
                  Icons.open_in_new,
                  color: theme.iconTheme.color?.withOpacity(0.5) ?? Colors.grey,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}