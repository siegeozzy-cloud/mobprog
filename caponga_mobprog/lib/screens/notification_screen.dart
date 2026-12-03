// Flutter also has a class named Notification, so hide it to use ours.
import 'package:flutter/material.dart' hide Notification;

import '../widgets/notification.dart';

// The Notifications tab: 20 notifications built from a list
// with a ListView.

class NotificationData {
  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    required this.time,
    this.icon = Icons.notifications,
    this.isRead = false,
    this.avatarAsset,
  });

  final String name;
  final String post;
  final String description;
  final String time;
  final IconData icon;
  final bool isRead;
  final String? avatarAsset;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<NotificationData> _notifications = [
    NotificationData(
      name: 'Ian Kenneth Sianghio',
      post: 'Feels like June today!',
      description: 'reacted to your comment.',
      time: '2 minutes ago',
      icon: Icons.thumb_up,
      avatarAsset: 'assets/images/Media.jpeg',
    ),
    NotificationData(
      name: 'Maria Santos',
      post: 'Finally finished our Flutter lab!',
      description: 'commented: "Congrats! Ang galing!"',
      time: '10 minutes ago',
      icon: Icons.comment,
    ),
    NotificationData(
      name: 'John Dela Cruz',
      post: 'Como Estas Jankol Wahahahaha',
      description: 'shared your post.',
      time: '25 minutes ago',
      icon: Icons.share,
    ),
    NotificationData(
      name: 'Angela Reyes',
      post: 'Sunset at the boulevard',
      description: 'tagged you in a photo.',
      time: '1 hour ago',
      icon: Icons.local_offer,
    ),
    NotificationData(
      name: 'Mark Villanueva',
      post: 'Who is joining the hackathon?',
      description: 'mentioned you in a comment.',
      time: '2 hours ago',
      icon: Icons.alternate_email,
    ),
    NotificationData(
      name: 'Kristine Lim',
      post: 'Coffee run anyone?',
      description: 'reacted with a heart to your post.',
      time: '3 hours ago',
      icon: Icons.favorite,
      isRead: true,
    ),
    NotificationData(
      name: 'Paolo Garcia',
      post: 'New laptop, who dis?',
      description: 'commented: "Specs pls!"',
      time: '4 hours ago',
      icon: Icons.comment,
      isRead: true,
    ),
    NotificationData(
      name: 'Jasmine Tan',
      post: 'Study group at the library 3PM',
      description: 'invited you to an event.',
      time: '5 hours ago',
      icon: Icons.event,
      isRead: true,
    ),
    NotificationData(
      name: 'Carlo Mendoza',
      post: 'Rainy days and lugaw',
      description: 'reacted to your post.',
      time: '6 hours ago',
      icon: Icons.thumb_up,
      isRead: true,
    ),
    NotificationData(
      name: 'Bea Navarro',
      post: 'Thesis defense done!',
      description: 'commented: "Congratulations!!"',
      time: '8 hours ago',
      icon: Icons.comment,
      isRead: true,
    ),
    NotificationData(
      name: 'Rafael Cruz',
      post: 'Basketball later?',
      description: 'replied to your comment.',
      time: '10 hours ago',
      icon: Icons.reply,
      isRead: true,
    ),
    NotificationData(
      name: 'Nicole Ramos',
      post: 'My first app on the Play Store',
      description: 'shared your post.',
      time: '12 hours ago',
      icon: Icons.share,
      isRead: true,
    ),
    NotificationData(
      name: 'Gabriel Torres',
      post: 'Throwback to Grade 6',
      description: 'tagged you in a memory.',
      time: 'Yesterday',
      icon: Icons.local_offer,
      isRead: true,
    ),
    NotificationData(
      name: 'Patricia Lopez',
      post: 'Weekend road trip photos',
      description: 'reacted to your post.',
      time: 'Yesterday',
      icon: Icons.thumb_up,
      isRead: true,
    ),
    NotificationData(
      name: 'Miguel Bautista',
      post: 'Best siomai in town?',
      description: 'commented: "Sa kanto lang!"',
      time: '2 days ago',
      icon: Icons.comment,
      isRead: true,
    ),
    NotificationData(
      name: 'Sofia Aquino',
      post: 'Art Appreciation museum visit',
      description: 'mentioned you in a post.',
      time: '2 days ago',
      icon: Icons.alternate_email,
      isRead: true,
    ),
    NotificationData(
      name: 'Daniel Castillo',
      post: 'Gym day 1 of 100',
      description: 'reacted with a heart to your post.',
      time: '3 days ago',
      icon: Icons.favorite,
      isRead: true,
    ),
    NotificationData(
      name: 'Erika Flores',
      post: 'Org general assembly',
      description: 'invited you to an event.',
      time: '4 days ago',
      icon: Icons.event,
      isRead: true,
    ),
    NotificationData(
      name: 'Joshua Rivera',
      post: 'Movie marathon tonight',
      description: 'replied to your comment.',
      time: '5 days ago',
      icon: Icons.reply,
      isRead: true,
    ),
    NotificationData(
      name: 'Camille Ocampo',
      post: 'Happy birthday to me!',
      description: 'thanked you for the birthday greeting.',
      time: '1 week ago',
      icon: Icons.cake,
      isRead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _notifications.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final n = _notifications[index];
        return Notification(
          name: n.name,
          post: n.post,
          description: n.description,
          time: n.time,
          icon: n.icon,
          isRead: n.isRead,
          avatarAsset: n.avatarAsset,
        );
      },
    );
  }
}
