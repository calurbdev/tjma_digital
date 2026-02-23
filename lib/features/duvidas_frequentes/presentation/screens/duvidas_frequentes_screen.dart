import 'package:flutter/material.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/logo_placeholder.dart';

class DuvidasFrequentesScreen extends StatefulWidget {
  const DuvidasFrequentesScreen({super.key});

  @override
  State<DuvidasFrequentesScreen> createState() => _DuvidasFrequentesScreenState();
}

class _DuvidasFrequentesScreenState extends State<DuvidasFrequentesScreen> {

  int _expandedIndex = -1;

  final List<Map<String, String>> _faqItems = [
    {
      'question': 'Como faço para consultar um processo?',
      'answer': 'Para consultar um processo, acesse a tela inicial e clique no botão "Consulta Processual". Você será redirecionado para escolher entre PJe de 1º ou 2º Grau.',
    },
    {
      'question': 'O que é o Balcão Virtual?',
      'answer': 'O Balcão Virtual é uma ferramenta que permite atendimento por videoconferência com as unidades judiciais, sem necessidade de deslocamento físico.',
    },
    {
      'question': 'Como entrar em contato com a Ouvidoria?',
      'answer': 'Você pode acessar a tela de "Ouvidoria" no menu principal. Lá você encontrará opções de atendimento presencial, formulário eletrônico, telefone e WhatsApp.',
    },
    {
      'question': 'O aplicativo é seguro?',
      'answer': 'Sim. Utilizamos as melhores práticas de segurança e, para proteger sua privacidade, o conteúdo da tela é ocultado quando você alterna entre aplicativos.',
    },
    {
      'question': 'Preciso de cadastro para usar o app?',
      'answer': 'A maioria das funcionalidades, como consulta pública e acesso a contatos, não exige cadastro prévio no aplicativo.',
    },
  ];


  void _handleExpansionToggle(int index) {
    setState(() {
      if (_expandedIndex == index) {
        _expandedIndex = -1;
      } else {
        _expandedIndex = index;
      }
    });
  }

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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Text(
              l10n.faq,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
            ),
          ),
          Expanded(

            child: ListView.separated(
              padding: const EdgeInsets.all(24.0),
              itemCount: _faqItems.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final item = _faqItems[index];

                final isExpanded = _expandedIndex == index;

                return FaqItemWidget(
                  question: item['question']!,
                  answer: item['answer']!,
                  isExpanded: isExpanded,
                  theme: theme,

                  onTap: () => _handleExpansionToggle(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class FaqItemWidget extends StatelessWidget {
  final String question;
  final String answer;
  final bool isExpanded;
  final ThemeData theme;
  final VoidCallback onTap;
  const FaqItemWidget({
    super.key,
    required this.question,
    required this.answer,
    required this.isExpanded,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(

          color: isExpanded ? AppColors.accentTeal.withOpacity(0.5) : Colors.transparent,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isExpanded ? 0.15 : 0.1),
            blurRadius: isExpanded ? 8 : 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        question,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: theme.textTheme.bodyLarge?.color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),

                    AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0.0,
                      duration: const Duration(milliseconds: 300),
                      child: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.accentTeal,
                      ),
                    ),
                  ],
                ),

                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topCenter,
                  child: isExpanded
                      ? Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      answer,
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.textTheme.bodyMedium?.color,
                        height: 1.4,
                      ),
                    ),
                  )

                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}