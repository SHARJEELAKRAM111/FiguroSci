import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';

class FiguroLogo extends StatelessWidget {
  final double size;
  final bool showText;

  const FiguroLogo({
    super.key,
    this.size = 28.0,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: AppColors.brandGradient,
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: AppColors.brandPrimary.withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              'ƒ',
              style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.65,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                height: 1.0,
              ),
            ),
          ),
        ),
        if (showText) ...[
          const SizedBox(width: 10),
          ShaderMask(
            shaderCallback: (bounds) => AppColors.brandGradient.createShader(bounds),
            child: Text(
              'FiguroSci',
              style: TextStyle(
                fontSize: size * 0.75,
                fontWeight: FontWeight.bold,
                color: Colors.white, // Masked by ShaderMask
                letterSpacing: -0.5,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
