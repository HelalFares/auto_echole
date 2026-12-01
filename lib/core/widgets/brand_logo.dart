import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class BrandLogo extends StatelessWidget {
  final double size;
  final bool showSlogan;
  final String? slogan;

  const BrandLogo({
    super.key,
    this.size = 64,
    this.showSlogan = false,
    this.slogan,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeOutCubic,
      builder: (context, val, child) {
        return Opacity(
          opacity: val,
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - val)),
            child: child,
          ),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.royalBlue, Color(0xFF172554)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(size * 0.26),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.royalBlue.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.directions_car_filled_rounded, color: Colors.white, size: size * 0.54),
                Positioned(
                  right: size * 0.14,
                  bottom: size * 0.12,
                  child: Text(
                    'NV',
                    style: GoogleFonts.montserrat(
                      color: AppTheme.amberGold,
                      fontWeight: FontWeight.w800,
                      fontSize: size * 0.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          RichText(
            text: TextSpan(
              style: GoogleFonts.montserrat(fontSize: 24, fontWeight: FontWeight.w800),
              children: [
                const TextSpan(text: 'NV ', style: TextStyle(color: AppTheme.amberGold)),
                TextSpan(
                  text: 'Permis',
                  style: TextStyle(color: isDark ? Colors.white : AppTheme.deepNavy),
                ),
                const TextSpan(text: 'Pro', style: TextStyle(color: AppTheme.amberGold)),
              ],
            ),
          ),
          Text(
            'by New Vision DZ',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          if (showSlogan && slogan != null) ...[
            const SizedBox(height: 6),
            Text(
              slogan!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: isDark ? Colors.white60 : Colors.black54,
              ),
            ),
          ],
        ],
      ),
    );
  }
}