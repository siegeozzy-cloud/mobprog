import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

// The newsfeed: a scrollable list of 10 posts, each with its own values
// and date. A post shows an image only when it has one.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? avatarAsset; // null = default person icon
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'CeeJhay Caponga',
      date: 'October 11',
      text: 'Como Estas Jankol Wahahahaha',
      likes: 100,
      imageAsset: null,
      avatarAsset: 'assets/images/shared_image.jpeg',
    ),
    Post(
      authorName: "Ian Kenneth Sianghio",
      date: 'December 2',
      text: 'Feels like June today! ',
      likes: 200,
      // TODO: Add an image file named post_image.png to assets/images/,
      // or change this path to your own image. If the file is missing,
      // the card shows a grey placeholder instead of crashing.
      imageAsset: 'assets/images/Media.jpeg',
      avatarAsset: 'assets/images/Media.jpeg',
    ),
    Post(
      authorName: 'Maria Santos',
      date: 'December 1',
      text: 'Finally finished our Flutter lab! 🎉',
      likes: 87,
    ),
    Post(
      authorName: 'John Dela Cruz',
      date: 'November 30',
      text: 'Throwback to our class field trip.',
      likes: 154,
      imageAsset: 'assets/images/shared_image.jpeg',
    ),
    Post(
      authorName: 'Angela Reyes',
      date: 'November 28',
      text: 'Sunset at the boulevard never disappoints.',
      likes: 321,
      imageAsset: 'assets/images/Media.jpeg',
    ),
    Post(
      authorName: 'Mark Villanueva',
      date: 'November 25',
      text: 'Who is joining the hackathon next week?',
      likes: 45,
    ),
    Post(
      authorName: 'Kristine Lim',
      date: 'November 22',
      text: 'Coffee run anyone? ☕',
      likes: 63,
    ),
    Post(
      authorName: 'Paolo Garcia',
      date: 'November 18',
      text: 'New laptop, who dis?',
      likes: 210,
      imageAsset: 'assets/images/homepage.png',
    ),
    Post(
      authorName: 'Jasmine Tan',
      date: 'November 15',
      text: 'Study group at the library, 3PM. See you there!',
      likes: 29,
    ),
    Post(
      authorName: 'Carlo Mendoza',
      date: 'November 10',
      text: 'Rainy days call for hot lugaw.',
      likes: 132,
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
