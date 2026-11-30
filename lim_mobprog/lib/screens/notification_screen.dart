import 'package:flutter/material.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState
    extends State<NotificationScreen> {

  final List<String> names = [
    'Aljohn Lim',
    'Gian Lawrence Manzo',
    'Mark Santos',
    'James Cruz',
    'John Reyes',
    'Andrea Garcia',
    'Sofia Mendoza',
    'Daniel Flores',
    'Joshua Ramos',
    'Nicole Rivera',
  ];

  final List<String> activities = [
    'Liked your post.',
    'Commented on your photo.',
    'Shared your post.',
    'Sent you a friend request.',
    'Mentioned you in a comment.',
    'Posted a new photo.',
    'Replied to your comment.',
    'Tagged you in a post.',
    'Liked your comment.',
    'Updated their profile picture.',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 20,
      separatorBuilder: (context, index) =>
          const Divider(height: 1),
      itemBuilder: (context, index) {
        final name = names[index % names.length];

        return notif.Notification(
          name: name,
          post: activities[index % activities.length],
          description: '${(index + 1) * 5} minutes ago',
          profileImage: name == 'Aljohn Lim'
              ? 'assets/images/aljohn.jpg'
              : name == 'Gian Lawrence Manzo'
                  ? 'assets/images/gian.jpg'
                  : null,
        );
      },
    );
  }
}