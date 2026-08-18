import 'package:flutter/material.dart';

import '../models/food_item.dart';
import '../utils/local_food_image.dart';
import '../utils/food_presenter.dart';

class FoodCard extends StatelessWidget {
  final FoodItem food;
  final VoidCallback onTap;

  const FoodCard({
    super.key,
    required this.food,
    required this.onTap,
  });

  // Badge based on display title (food-themed)
  String _badgeText(String title) {
    final t = title.toLowerCase();
    if (t.contains('spicy')) return 'Spicy';
    if (t.contains('burger')) return 'Burger';
    if (t.contains('pizza')) return 'Pizza';
    if (t.contains('drink') || t.contains('cola')) return 'Drink';
    if (t.contains('donut') || t.contains('dessert')) return 'Dessert';
    return 'Snack';
  }

  IconData _badgeIcon(String badge) {
    switch (badge) {
      case 'Spicy':
        return Icons.local_fire_department_rounded;
      case 'Burger':
        return Icons.lunch_dining_rounded;
      case 'Pizza':
        return Icons.local_pizza_rounded;
      case 'Drink':
        return Icons.local_drink_rounded;
      case 'Dessert':
        return Icons.icecream_rounded;
      default:
        return Icons.fastfood_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final title = FoodPresenter.displayTitle(food);
    final price = FoodPresenter.displayPrice(food);
    final badge = _badgeText(title);

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ===== Image =====
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    LocalFoodImage.forItem(food),
                    fit: BoxFit.cover,
                  ),

                  // Gradient overlay
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.05),
                            Colors.black.withOpacity(0.55),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Badge (top-left)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: _Pill(
                      background: Colors.white.withOpacity(0.92),
                      border: Colors.white.withOpacity(0.75),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _badgeIcon(badge),
                            size: 14,
                            color: cs.primary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            badge,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: cs.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Price (top-right)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: _Pill(
                      background: cs.primary,
                      border: cs.primary.withOpacity(0.6),
                      child: Text(
                        '\$${price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // Title (bottom)
                  Positioned(
                    left: 10,
                    right: 10,
                    bottom: 10,
                    child: Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.15,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ===== Footer =====
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Row(
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 16,
                    color: Colors.black.withOpacity(0.55),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '10–15 min',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.black.withOpacity(0.55),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: cs.primary.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: cs.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final Widget child;
  final Color background;
  final Color border;

  const _Pill({
    required this.child,
    required this.background,
    required this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: child,
    );
  }
}
