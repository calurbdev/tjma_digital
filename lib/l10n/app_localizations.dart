import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @settingsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Configurações'**
  String get settingsTitle;

  /// No description provided for @appLanguage.
  ///
  /// In pt, this message translates to:
  /// **'Idioma do APP'**
  String get appLanguage;

  /// No description provided for @darkTheme.
  ///
  /// In pt, this message translates to:
  /// **'Tema Escuro'**
  String get darkTheme;

  /// No description provided for @privacyScreen.
  ///
  /// In pt, this message translates to:
  /// **'Tela de Privacidade'**
  String get privacyScreen;

  /// No description provided for @privacyDescription.
  ///
  /// In pt, this message translates to:
  /// **'Quando a tela de privacidade está ativa, o acesso a este app é restringido pelo bloqueio de tela, PIN ou biometria.'**
  String get privacyDescription;

  /// No description provided for @welcomeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Bem vindo(a)!'**
  String get welcomeTitle;

  /// No description provided for @welcomeDescription.
  ///
  /// In pt, this message translates to:
  /// **'Este é o App teste do TJMA. Aqui, você terá acesso de forma rápida e simples a alguns serviços da Justiça estadual.'**
  String get welcomeDescription;

  /// No description provided for @selfServiceLawyers.
  ///
  /// In pt, this message translates to:
  /// **'Autoatendimento Advogados'**
  String get selfServiceLawyers;

  /// No description provided for @pjeUnavailability.
  ///
  /// In pt, this message translates to:
  /// **'Registro de Indisponibilidade PJE'**
  String get pjeUnavailability;

  /// No description provided for @processConsultation.
  ///
  /// In pt, this message translates to:
  /// **'Consulta Processual'**
  String get processConsultation;

  /// No description provided for @unitConsultation.
  ///
  /// In pt, this message translates to:
  /// **'Consulta de Unidade'**
  String get unitConsultation;

  /// No description provided for @issueCertificate.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Certidão'**
  String get issueCertificate;

  /// No description provided for @onlineAtermacao.
  ///
  /// In pt, this message translates to:
  /// **'Atermação On-line'**
  String get onlineAtermacao;

  /// No description provided for @ombudsman.
  ///
  /// In pt, this message translates to:
  /// **'Ouvidoria'**
  String get ombudsman;

  /// No description provided for @home.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get home;

  /// No description provided for @news.
  ///
  /// In pt, this message translates to:
  /// **'Notícias'**
  String get news;

  /// No description provided for @forService.
  ///
  /// In pt, this message translates to:
  /// **'Para Atendimento'**
  String get forService;

  /// No description provided for @contactNumbers.
  ///
  /// In pt, this message translates to:
  /// **'Números de Contato'**
  String get contactNumbers;

  /// No description provided for @faq.
  ///
  /// In pt, this message translates to:
  /// **'Dúvidas Frequentes'**
  String get faq;

  /// No description provided for @telejudiciary.
  ///
  /// In pt, this message translates to:
  /// **'Telejudiciário'**
  String get telejudiciary;

  /// No description provided for @itSupport.
  ///
  /// In pt, this message translates to:
  /// **'Informática ou Suporte ao PJe'**
  String get itSupport;

  /// No description provided for @chat.
  ///
  /// In pt, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @telegram.
  ///
  /// In pt, this message translates to:
  /// **'Telegram'**
  String get telegram;

  /// No description provided for @whatsapp.
  ///
  /// In pt, this message translates to:
  /// **'Whatsapp'**
  String get whatsapp;

  /// No description provided for @serviceChannels.
  ///
  /// In pt, this message translates to:
  /// **'Canais de Atendimento'**
  String get serviceChannels;

  /// No description provided for @inPersonService.
  ///
  /// In pt, this message translates to:
  /// **'Atendimento Presencial'**
  String get inPersonService;

  /// No description provided for @forumName.
  ///
  /// In pt, this message translates to:
  /// **'Fórum Desembargador Sarney Costa'**
  String get forumName;

  /// No description provided for @forumAddress.
  ///
  /// In pt, this message translates to:
  /// **'Av. Carlos Cunha, s/n°, TÉRREO, bairro Calhau, São Luís/MA. CEP: 65.076-820'**
  String get forumAddress;

  /// No description provided for @businessHoursPrefix.
  ///
  /// In pt, this message translates to:
  /// **'Horário de funcionamento: '**
  String get businessHoursPrefix;

  /// No description provided for @businessHours.
  ///
  /// In pt, this message translates to:
  /// **'8:00 às 18:00 de 2ª a 6ª feira'**
  String get businessHours;

  /// No description provided for @electronicService.
  ///
  /// In pt, this message translates to:
  /// **'Atendimento Eletrônico'**
  String get electronicService;

  /// No description provided for @onlineForm.
  ///
  /// In pt, this message translates to:
  /// **'Formulário online no portal - Fale com o TJMA.'**
  String get onlineForm;

  /// No description provided for @sendManifestation.
  ///
  /// In pt, this message translates to:
  /// **'Envie agora mesmo sua manifestação'**
  String get sendManifestation;

  /// No description provided for @telephoneService.
  ///
  /// In pt, this message translates to:
  /// **'Atendimento Telefônico'**
  String get telephoneService;

  /// No description provided for @teleOuvidoria.
  ///
  /// In pt, this message translates to:
  /// **'- Tele-Ouvidoria: '**
  String get teleOuvidoria;

  /// No description provided for @byWhatsapp.
  ///
  /// In pt, this message translates to:
  /// **'- Pelo WhatsApp: '**
  String get byWhatsapp;

  /// No description provided for @businessHoursShort.
  ///
  /// In pt, this message translates to:
  /// **'8:00 às 18:00'**
  String get businessHoursShort;

  /// No description provided for @virtualCounterService.
  ///
  /// In pt, this message translates to:
  /// **'Atendimento Balcão Virtual'**
  String get virtualCounterService;

  /// No description provided for @accessVirtualCounter.
  ///
  /// In pt, this message translates to:
  /// **'Acesse o Balcão virtual'**
  String get accessVirtualCounter;

  /// No description provided for @emailService.
  ///
  /// In pt, this message translates to:
  /// **'Atendimento Por e-mail'**
  String get emailService;

  /// No description provided for @pje1stDegree.
  ///
  /// In pt, this message translates to:
  /// **'Pje 1º grau'**
  String get pje1stDegree;

  /// No description provided for @pje2ndDegree.
  ///
  /// In pt, this message translates to:
  /// **'Pje 2º grau'**
  String get pje2ndDegree;

  /// No description provided for @judicialUnits.
  ///
  /// In pt, this message translates to:
  /// **'Unidades Judiciais'**
  String get judicialUnits;

  /// No description provided for @consultContactList.
  ///
  /// In pt, this message translates to:
  /// **'Consultar lista de contatos'**
  String get consultContactList;

  /// No description provided for @pjeSupport.
  ///
  /// In pt, this message translates to:
  /// **'Suporte do PJe'**
  String get pjeSupport;

  /// No description provided for @whatsappService.
  ///
  /// In pt, this message translates to:
  /// **'Atendimento via WhatsApp'**
  String get whatsappService;

  /// No description provided for @itServices.
  ///
  /// In pt, this message translates to:
  /// **'Serviços de TI'**
  String get itServices;

  /// No description provided for @tutorialPjeOffice.
  ///
  /// In pt, this message translates to:
  /// **'Como configurar o PJeOffice Pro'**
  String get tutorialPjeOffice;

  /// No description provided for @tutorialFirstAccess.
  ///
  /// In pt, this message translates to:
  /// **'Primeiro acesso no PJe'**
  String get tutorialFirstAccess;

  /// No description provided for @tutorialFlags.
  ///
  /// In pt, this message translates to:
  /// **'Como configurar as flags no Chrome e Edge'**
  String get tutorialFlags;

  /// No description provided for @tutorialCutVideos.
  ///
  /// In pt, this message translates to:
  /// **'Como cortar vídeos para anexar'**
  String get tutorialCutVideos;

  /// No description provided for @tutorialSignPdf.
  ///
  /// In pt, this message translates to:
  /// **'Como assinar digitalmente um PDF'**
  String get tutorialSignPdf;

  /// No description provided for @tutorialEnableProcess.
  ///
  /// In pt, this message translates to:
  /// **'Como se habilitar em um processo'**
  String get tutorialEnableProcess;

  /// No description provided for @faqQ1.
  ///
  /// In pt, this message translates to:
  /// **'Como faço para consultar um processo?'**
  String get faqQ1;

  /// No description provided for @faqA1.
  ///
  /// In pt, this message translates to:
  /// **'Para consultar um processo, acesse a tela inicial e clique no botão \'Consulta Processual\'. Você será redirecionado para escolher entre PJe de 1º ou 2º Grau.'**
  String get faqA1;

  /// No description provided for @faqQ2.
  ///
  /// In pt, this message translates to:
  /// **'O que é o Balcão Virtual?'**
  String get faqQ2;

  /// No description provided for @faqA2.
  ///
  /// In pt, this message translates to:
  /// **'O Balcão Virtual é uma ferramenta que permite atendimento por videoconferência com as unidades judiciais, sem necessidade de deslocamento físico.'**
  String get faqA2;

  /// No description provided for @faqQ3.
  ///
  /// In pt, this message translates to:
  /// **'Como entrar em contato com a Ouvidoria?'**
  String get faqQ3;

  /// No description provided for @faqA3.
  ///
  /// In pt, this message translates to:
  /// **'Você pode acessar a tela de \'Ouvidoria\' no menu principal. Lá você encontrará opções de atendimento presencial, formulário eletrônico, telefone e WhatsApp.'**
  String get faqA3;

  /// No description provided for @faqQ4.
  ///
  /// In pt, this message translates to:
  /// **'O aplicativo é seguro?'**
  String get faqQ4;

  /// No description provided for @faqA4.
  ///
  /// In pt, this message translates to:
  /// **'Sim. Utilizamos as melhores práticas de segurança e, para proteger sua privacidade, o conteúdo da tela é ocultado quando você alterna entre aplicativos.'**
  String get faqA4;

  /// No description provided for @faqQ5.
  ///
  /// In pt, this message translates to:
  /// **'Preciso de cadastro para usar o app?'**
  String get faqQ5;

  /// No description provided for @faqA5.
  ///
  /// In pt, this message translates to:
  /// **'A maioria das funcionalidades, como consulta pública e acesso a contatos, não exige cadastro prévio no aplicativo.'**
  String get faqA5;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
