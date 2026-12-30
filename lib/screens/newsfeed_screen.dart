
import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';
import 'detail_screen.dart';
class NewsFeedScreen extends StatelessWidget {
  final void Function(String, String, String) onNotification;

  const NewsFeedScreen({
    super.key,
    required this.onNotification,
  });

  @override
  Widget build(BuildContext context) {
    final posts = <NewsFeedCard>[
      NewsFeedCard(
        userName: 'Veronica Cortez',
        avatarPath: 'assets/images/profile.jpg',
        postContent: 'Good morning, everyone!',
        numOfLikes: 150,
        date: 'November 13',
        onNotification: onNotification,
      ),
      NewsFeedCard(
        userName: 'Aika Perez',
        avatarPath: 'assets/images/sunset.jpg',
        postContent: 'Concert tonight!',
        numOfLikes: 700,
        date: 'December 2',
        postImagePath: 'assets/images/concert.jpg',
        hasImage: true,
        onNotification: onNotification,
      ),
      NewsFeedCard(
        userName: 'Daniel Smith',
        avatarPath: 'assets/images/temple.jpg',
        postContent: 'the night was young and so were we 🌙',
        numOfLikes: 150,
        date: 'October 15',
        postImagePath: 'assets/images/night.jpg',
        hasImage: true,
        onNotification: onNotification,
      ),
      NewsFeedCard(
        userName: 'Bella Johnson',
        avatarPath: 'assets/images/hills.jpg',
        postContent: 'sweet treats, sweeter memories 🍰',
        numOfLikes: 500,
        date: 'October 10',
        postImagePath: 'assets/images/dessert.jpg',
        onNotification: onNotification,
      ),
      NewsFeedCard(
        userName: 'Nathan Lee',
        avatarPath: 'assets/images/forest.jpg',
        postContent: 'little moments, big memories 🗽',
        numOfLikes: 456,
        date: 'October 17',
        postImagePath: 'assets/images/candle.jpg',
        onNotification: onNotification,
      ),
      NewsFeedCard(
        userName: 'Christina Davis',
        avatarPath: 'assets/images/temple.jpg',
        postContent: 'Finding best food spots in town! 🍔',
        numOfLikes: 321,
        date: 'October 20',
        onNotification: onNotification,
      ),
      NewsFeedCard(
        userName: 'Tyler Brown',
        avatarPath: 'assets/images/chocolate_hills.jpg',
        postContent: 'Any restaurant recommendations?',
        numOfLikes: 100,
        date: 'November 5',
        onNotification: onNotification,
      ),
      NewsFeedCard(
        userName: 'Andy Cortez',
        avatarPath: 'assets/images/profile.jpg',
        postContent: 'Finding place to coffee with friends',
        numOfLikes: 350,
        date: 'November 3',
        onNotification: onNotification,
      ),
      NewsFeedCard(
        userName: 'Mina Johnson',
        avatarPath: 'assets/images/profile.jpg',
        postContent: 'Finding peace in the chaos of life.',
        numOfLikes: 250,
        date: 'November 14',
        onNotification: onNotification,
      ),
      NewsFeedCard(
        userName: 'Hannah Smith',
        avatarPath: 'assets/images/profile.jpg',
        postContent: 'Perfect day for a walk in the park!',
        numOfLikes: 140,
        date: 'November 20',
        onNotification: onNotification,
      ),
    ];

        return ListView(
      children: [
        for (final p in posts)
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: p.userName,
                  postContent: p.postContent,
                  date: p.date,
                  numOfLikes: p.numOfLikes,
                  imageUrl: p.postImagePath ?? '',
                  profileImageUrl: p.avatarPath,
                ),
              ),
            ),
            child: p,
          ),
      ],
    );
  }
}