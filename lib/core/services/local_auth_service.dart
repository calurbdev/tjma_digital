import 'package:local_auth/local_auth.dart';
//import 'package:flutter/services.dart';

class LocalAuthService {
  static final LocalAuthentication _auth = LocalAuthentication();


  static Future<bool> authenticate() async {
    try {
      final bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;
      final bool canAuthenticate = canAuthenticateWithBiometrics || await _auth.isDeviceSupported();


      if (!canAuthenticate) return true;


      return await _auth.authenticate(
        localizedReason: 'Desbloqueie para acessar o TJMA Digital',
        persistAcrossBackgrounding: true,
        biometricOnly: false,
      );
    } catch (_) {
      return false;
    }
  }
}