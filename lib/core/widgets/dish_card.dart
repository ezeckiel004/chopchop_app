import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../data/models/dish_model.dart';
import '../theme/app_colors.dart';
import '../animations/scale_tap.dart';
import '../utils/formatters.dart';

class DishCard extends StatelessWidget {
  final DishModel dish;
  final VoidCallback onTap;
  final VoidCallback? onAddToCart;
  final int cartQuantity;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final String? heroTag;

  const DishCard({
    super.key,
    required this.dish,
    required this.onTap,
    this.onAddToCart,
    this.cartQuantity = 0,
    this.onIncrement,
    this.onDecrement,
    this.heroTag,
  });

  Color _getBadgeBgColor() {
    switch (dish.badgeType) {
      case 'mint':
        return AppColors.badgeMint;
      case 'fiery':
        return AppColors.badgeFiery;
      case 'sweets':
        return AppColors.badgeSweets;
      case 'peach':
      default:
        return AppColors.badgePeach;
    }
  }

  Color _getBadgeTextColor() {
    switch (dish.badgeType) {
      case 'mint':
        return AppColors.badgeMintText;
      case 'fiery':
        return AppColors.badgeFieryText;
      case 'sweets':
        return AppColors.badgeSweetsText;
      case 'peach':
      default:
        return AppColors.badgePeachText;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTap(
      onTap: onTap,
      scaleFactor: 0.98,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.card(context),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.borderCol(context)
                : Colors.transparent,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                  Theme.of(context).brightness == Brightness.dark
                      ? 0.3
                      : 0.04),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left Square Image with Hero
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                width: 86,
                height: 86,
                child: Hero(
                  tag: heroTag ?? 'dish_${dish.id}',
                  child: CachedNetworkImage(
                    imageUrl: dish.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      color: Colors.grey.shade100,
                    ),
                    errorWidget: (_, __, ___) => Container(
                      color: AppColors.primaryLight,
                      child: const Icon(Icons.fastfood_rounded,
                          color: AppColors.primary),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),

            // Middle Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Badge & Star Rating Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: _getBadgeBgColor(),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            dish.badgeText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              color: _getBadgeTextColor(),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded,
                              color: AppColors.starGold, size: 14),
                          const SizedBox(width: 2),
                          Text(
                            '${dish.rating} (${dish.reviewCount})',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.subtext(context),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Name
                  Text(
                    dish.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text(context),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Price
                  Text(
                    AppFormatters.formatCurrency(dish.price),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text(context),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // Right Action: Coral circular "+" or Stepper
            cartQuantity == 0
                ? ScaleTap(
                    onTap: onAddToCart ?? onTap,
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x40FF5C4D),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ScaleTap(
                          onTap: onDecrement,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.remove_rounded, size: 16, color: AppColors.primary),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Text(
                            '$cartQuantity',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        ScaleTap(
                          onTap: onIncrement,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.add_rounded, size: 16, color: Colors.white),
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
