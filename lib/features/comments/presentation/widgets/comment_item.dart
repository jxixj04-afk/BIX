import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

/// ويدجت عنصر التعليق
class CommentItem extends StatelessWidget {
  /// بيانات التعليق
  final Map<String, dynamic> comment;
  
  /// إنشاء ويدجت عنصر التعليق
  const CommentItem({
    Key? key,
    required this.comment,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = comment['user'];
    final createdAt = DateTime.parse(comment['created_at']);
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المستخدم
          CircleAvatar(
            radius: 20,
            backgroundImage: user['avatar_url'] != null
                ? NetworkImage(user['avatar_url'])
                : null,
            child: user['avatar_url'] == null
                ? const Icon(Icons.person)
                : null,
          ),
          const SizedBox(width: 12),
          
          // محتوى التعليق
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // اسم المستخدم والوقت
                Row(
                  children: [
                    Text(
                      '@${user['username']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      timeago.format(createdAt, locale: 'ar'),
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                
                // نص التعليق
                Text(comment['content']),
                const SizedBox(height: 8),
                
                // أزرار التفاعل
                Row(
                  children: [
                    // زر الإعجاب
                    GestureDetector(
                      onTap: () {
                        // تنفيذ الإعجاب بالتعليق
                      },
                      child: Row(
                        children: [
                          Icon(
                            comment['is_liked'] == true
                                ? Icons.favorite
                                : Icons.favorite_border,
                            size: 16,
                            color: comment['is_liked'] == true
                                ? Colors.red
                                : Colors.grey[600],
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${comment['likes_count'] ?? 0}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    
                    // زر الرد
                    GestureDetector(
                      onTap: () {
                        // تنفيذ الرد على التعليق
                      },
                      child: Text(
                        'الرد',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                
                // عرض الردود إذا وجدت
                if ((comment['replies_count'] ?? 0) > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: GestureDetector(
                      onTap: () {
                        // عرض الردود
                      },
                      child: Text(
                        'عرض ${comment['replies_count']} ردود',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}