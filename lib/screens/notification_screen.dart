
import 'package:flutter/material.dart';
import '../widgets/notification.dart' as notif;
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatelessWidget {
  final List<Map<String, String>> notifications;

  const NotificationScreen({
    super.key,
    required this.notifications,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final notification = notifications[index];

          return notif.Notification(
            name: notification['name']!,
            post: notification['post']!,
            description: notification['description']!,
            
          );
        },
      ),
    );
  }
}
