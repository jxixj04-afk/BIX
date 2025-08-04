import 'package:flutter/material.dart';

/// ويدجت إحصائيات الملف الشخصي
class ProfileStats extends StatelessWidget {
  /// عدد المتابعين
  final int followersCount;
  
  /// عدد المتابَعين
  final int followingCount;
  
  /// عدد الإعجابات
  final int likesCount;
  
  /// إنشاء ويدجت إحصائيات الملف الشخصي
  const ProfileStats({
    Key? key,
    required this.followersCount,
    required this.followingCount,
    required this.likesCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // عدد المتابعين
          _buildStatItem(
            context,
            followersCount,
            'متابعين',
          ),
          
          // خط فاصل
          Container(
            height: 24,
            width: 1,
            color: Colors.grey[300],
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          
          // عدد المتابَعين
          _buildStatItem(
            context,
            followingCount,
            'يتابع',
          ),
          
          // خط فاصل
          Container(
            height: 24,
            width: 1,
            color: Colors.grey[300],
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          
          // عدد الإعجابات
          _buildStatItem(
            context,
            likesCount,
            'إعجابات',
            icon: Icons.favorite,
            iconColor: Colors.red,
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatItem(
    BuildContext context,
    int count,
    String label, {
    IconData? icon,
    Color? iconColor,
  }) {
    return GestureDetector(
      onTap: () {
        // يمكن فتح قائمة المتابعين أو المتابَعين عند النقر
      },
      child: Column(
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 16,
                  color: iconColor,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                _formatCount(count),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
  
  String _formatCount(int count) {
    if (count < 1000) {
      return count.toString();
    } else if (count < 1000000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    } else {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    }
  }
}