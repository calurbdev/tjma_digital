import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


class UrlLauncherUtil {
  UrlLauncherUtil._();

  static Future<void> launchWebUrl(BuildContext context, String urlString) async {
    final Uri url = Uri.parse(urlString);

    try {
      if (!await launchUrl(url, mode: LaunchMode.inAppBrowserView)) {
        if (context.mounted) {
          _showErrorSnackBar(context, 'Não foi possível abrir o link informado.');
        }
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackBar(context, 'Ocorreu um erro de rede ao tentar aceder à página.');
      }
    }
  }


  static void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}