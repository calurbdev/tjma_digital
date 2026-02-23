import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class LogoPlaceholder extends StatelessWidget {
  final bool lightTheme;

  const LogoPlaceholder({
    super.key,
    this.lightTheme = false,
  });

  @override
  Widget build(BuildContext context) {

    return Text.rich(
      TextSpan(
        text: 'TJMA',
        style: TextStyle(
          color: lightTheme ? AppColors.primaryDark : AppColors.backgroundWhite,
          fontSize: 40,
          fontWeight: FontWeight.w300,
          letterSpacing: -1.5,
        ),
        children: const [
          TextSpan(
            text: 'Digital',
            style: TextStyle(
              color: AppColors.accentTeal,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}