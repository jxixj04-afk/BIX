import 'package:flutter/material.dart';

/// ويدجت رأس الملف الشخصي
class ProfileHeader extends StatelessWidget {
  /// بيانات المستخدم
  final Map<String, dynamic> user;
  
  /// هل هو الملف الشخصي للمستخدم الحالي
  final bool isCurrentUser;
  
  /// إنشاء ويدجت رأس الملف الشخصي
  const ProfileHeader({
    Key? key,
    required this.user,
    required this.isCurrentUser,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // صورة المستخدم
          CircleAvatar(
            radius: 50,
            backgroundImage: user['avatar_url'] != null
                ? NetworkImage(user['avatar_url'])
                : null,
            child: user['avatar_url'] == null
                ? const Icon(Icons.person, size: 50)
                : null,
          ),
          const SizedBox(height: 16),
          
          // اسم المستخدم
          Text(
            '@${user['username']}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          
          // النبذة الشخصية
          if (user['bio'] != null)
            Text(
              user['bio'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
              ),
            ),
        ],
      ),
    );
  }
}