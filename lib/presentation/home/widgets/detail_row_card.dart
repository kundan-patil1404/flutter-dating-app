import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class DetailRowItem {
  const DetailRowItem({
    required this.icon,
    required this.label,
    required this.value,
    this.subValue,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? subValue;
}

class DetailRowCard extends StatelessWidget {
  const DetailRowCard({
    super.key,
    required this.items,
  });

  final List<Object> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            _buildItem(items[i]),

            if (i != items.length - 1)
              const Divider(
                height: 1,
                color: AppColors.divider,
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildItem(Object item) {
    if (item is DetailRowItem) {
      return _buildDetailRow(item);
    }

    if (item is Widget) {
      return item;
    }

    throw ArgumentError(
      'DetailRowCard only accepts DetailRowItem or Widget',
    );
  }

  Widget _buildDetailRow(DetailRowItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Icon(
            item.icon,
            size: 18,
            color: AppColors.primary,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              item.label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                item.value,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),

              if (item.subValue != null)
                Text(
                  item.subValue!,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}