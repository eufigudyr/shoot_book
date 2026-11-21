import 'package:flutter/material.dart';
import '../../models/shoot_model.dart';
import '../../theme/colors.dart';

class ShootEventCard extends StatelessWidget {
  final ShootModel shoot;
  final VoidCallback? onTap;
  final bool showTime;
  final bool compact;

  const ShootEventCard({
    super.key,
    required this.shoot,
    this.onTap,
    this.showTime = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 4 : 8,
            vertical: compact ? 2 : 6,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                shoot.title,
                maxLines: showTime ? 2 : 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: compact ? 9 : 12,
                  fontWeight: FontWeight.w700,
                ),
              ),

              if (showTime) ...[
                const SizedBox(height: 3),
                Text(
                  shoot.timeFrame,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}