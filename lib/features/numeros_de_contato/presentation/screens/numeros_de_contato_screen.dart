import 'package:flutter/material.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/logo_placeholder.dart';
import '../../../../core/utils/url_launcher_util.dart';
import '../../../../core/constants/app_urls.dart';

class NumerosDeContatoScreen extends StatelessWidget {
  const NumerosDeContatoScreen({super.key});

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
            Text(
              l10n.contactNumbers,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
            ),
            const SizedBox(height: 24),


            ContactSectionCard(
              title: 'Unidades Judiciais',
              icon: Icons.account_balance,
              theme: theme,
              child: ContactActionRow(
                icon: Icons.open_in_browser,
                text: 'Consultar lista de contatos',

                onTap: () => UrlLauncherUtil.launchWebUrl(context, AppUrls.consultaUnidades),
              ),
            ),


            ContactSectionCard(
              title: 'Suporte do PJe',
              icon: Icons.gavel,
              theme: theme,
              child: Column(
                children: [
                  const ContactDetailRow(
                    icon: Icons.phone,
                    text: '(98) 2055-2055 Opção 01',
                  ),
                ],
              ),
            ),


            ContactSectionCard(
              title: 'Serviços de TI',
              icon: Icons.computer,
              theme: theme,
              child:
              const ContactDetailRow(
                icon: Icons.phone,
                text: '(98) 2055-2055 Opção 2',

              ),
            ),


            ContactSectionCard(
              title: l10n.telejudiciary,
              icon: Icons.headset_mic,
              theme: theme,
              child: const ContactDetailRow(
                icon: Icons.phone,
                text: '(98) 2055-2000',
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class ContactSectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final ThemeData theme;
  final Widget child;

  const ContactSectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.theme,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.accentTeal.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: AppColors.accentTeal, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}


class ContactDetailRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const ContactDetailRow({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Row(
      children: [
        Icon(icon, size: 20, color: textColor?.withOpacity(0.7)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ),
      ],
    );
  }
}


class ContactActionRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;
  final bool isWhatsApp;

  const ContactActionRow({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
    this.isWhatsApp = false,
  });

  @override
  Widget build(BuildContext context) {
    final actionColor = isWhatsApp ? const Color(0xFF25D366) : AppColors.accentTeal;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Icon(icon, size: 22, color: actionColor),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: actionColor,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: actionColor.withOpacity(0.5)),
          ],
        ),
      ),
    );
  }
}