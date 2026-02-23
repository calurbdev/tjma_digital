import 'package:flutter/material.dart';
import '../controllers/settings_controller.dart';
import '../services/local_auth_service.dart';
import '../theme/app_colors.dart';

class PrivacyGate extends StatefulWidget {
  final Widget child;

  const PrivacyGate({super.key, required this.child});

  @override
  State<PrivacyGate> createState() => _PrivacyGateState();
}

class _PrivacyGateState extends State<PrivacyGate> with WidgetsBindingObserver {
  bool _isAuthenticated = false;

  // NOVA VARIÁVEL: Controla se a janela do sistema (biometria/PIN) está aberta
  bool _isAuthenticating = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Só checa a autenticação inicial se a privacidade estiver ativa
    if (SettingsController.instance.isPrivacyActive) {
      _checkAuth();
    } else {
      _isAuthenticated = true; // Se não tem privacidade, já inicia autenticado
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // 1. Se a tela de biometria do sistema estiver aberta, IGNORAMOS as mudanças de ciclo de vida.
    if (_isAuthenticating) return;

    if (state == AppLifecycleState.paused) {
      if (SettingsController.instance.isPrivacyActive) {
        setState(() => _isAuthenticated = false); // Bloqueia o app ao sair de verdade
      }
    } else if (state == AppLifecycleState.resumed) {
      if (SettingsController.instance.isPrivacyActive && !_isAuthenticated) {
        _checkAuth(); // Pede a senha ao voltar pro app
      }
    }
  }

  Future<void> _checkAuth() async {
    // Evita chamar a autenticação se já estiver autenticando
    if (_isAuthenticating) return;

    setState(() {
      _isAuthenticating = true; // Avisa que a janela nativa vai abrir
    });

    final success = await LocalAuthService.authenticate();

    // Sempre verifique se o widget ainda está montado após um 'await' longo
    if (mounted) {
      setState(() {
        _isAuthenticated = success;
        _isAuthenticating = false; // Avisa que a janela nativa fechou
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Se não exige privacidade ou se já autenticou, mostra o app normalmente
    if (!SettingsController.instance.isPrivacyActive || _isAuthenticated) {
      return widget.child;
    }

    // Caso contrário, mostra a tela de bloqueio
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 80, color: AppColors.primaryDark),
            const SizedBox(height: 24),
            const Text(
              'Aplicativo Bloqueado',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Use sua biometria ou PIN para acessar.'),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryDark,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              icon: const Icon(Icons.fingerprint),
              label: const Text('Desbloquear'),
              onPressed: _checkAuth,
            ),
          ],
        ),
      ),
    );
  }
}