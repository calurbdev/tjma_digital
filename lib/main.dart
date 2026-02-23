import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tjmadigital/l10n/app_localizations.dart';
import 'core/controllers/settings_controller.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/privacy_gate.dart';
import 'features/home/presentation/screens/home_screen.dart';
import 'features/consulta_processual/presentation/screens/consulta_processual_screen.dart';
import 'features/ouvidoria/presentation/screens/ouvidoria_screen.dart';
import 'features/configuracoes/presentation/screens/configuracoes_screen.dart';
import 'features/numeros_de_contato/presentation/screens/numeros_de_contato_screen.dart';
import 'features/duvidas_frequentes/presentation/screens/duvidas_frequentes_screen.dart';
import 'features/para_atendimento/presentation/screens/para_atendimento_screen.dart';
import 'features/autoatendimento_advogado/presentation/screens/autoatendimento_advogados_screen.dart';

void main() async {

  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await SettingsController.instance.loadSettings();
  await Future.delayed(const Duration(seconds: 2));

  FlutterNativeSplash.remove();

  runApp(const TjmaApp());
}

class TjmaApp extends StatelessWidget {
  const TjmaApp({super.key});

  @override
  Widget build(BuildContext context) {

    return ListenableBuilder(
        listenable: SettingsController.instance,
        builder: (context, child) {
          return MaterialApp(
            title: 'TJMA Digital',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: SettingsController.instance.themeMode,
            locale: Locale(SettingsController.instance.language),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],


            builder: (context, child) {

              return PrivacyGate(child: child!);
            },


            initialRoute: '/',
            routes: {
              '/': (context) => const HomeScreen(),
              '/autoatendimento': (context) => const AutoatendimentoAdvogadosScreen(),
              '/consulta-processual': (context) => const ConsultaProcessualScreen(),
              '/ouvidoria': (context) => const OuvidoriaScreen(),
              '/configuracoes': (context) => const ConfiguracoesScreen(),
              '/duvidas-frequentes': (context) => const DuvidasFrequentesScreen(),
              '/numeros-de-contato': (context) => const NumerosDeContatoScreen(),
              '/para-atendimento': (context) => const ParaAtendimentoScreen(),
            },
          );
        }
    );
  }
}