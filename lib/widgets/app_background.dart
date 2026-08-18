import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  final Widget child;
  final bool showBrand;
  final bool withTopPadding;

  const AppBackground({
    super.key,
    required this.child,
    this.showBrand = true,
    this.withTopPadding = true, // ✅ افتراضيًا يضيف مسافة تحت AppBar
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final topInset = withTopPadding
        ? MediaQuery.of(context).padding.top + kToolbarHeight
        : 0.0;

    return Stack(
      children: [
        // ===== Background gradient (Splash-like) =====
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  cs.primary.withOpacity(0.20),
                  cs.primaryContainer.withOpacity(0.10),
                  cs.surface,
                ],
              ),
            ),
          ),
        ),

        // ===== Soft decorative circles =====
        Positioned(
          top: -120,
          right: -120,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: cs.primary.withOpacity(0.18),
            ),
          ),
        ),
        Positioned(
          bottom: -140,
          left: -140,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: cs.primary.withOpacity(0.10),
            ),
          ),
        ),

        // ===== Brand watermark =====
        if (showBrand)
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: cs.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: cs.primary.withOpacity(0.18)),
                  ),
                  child: Icon(Icons.fastfood_rounded, color: cs.primary),
                ),
                const SizedBox(width: 10),
                const Text(
                  'SnackGo',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                ),
              ],
            ),
          ),

        // ===== Screen content =====
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.only(top: topInset),
            child: child,
          ),
        ),
      ],
    );
  }
}
