import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  final List<Map<String, String>> notifications;

  const NotificationScreen({super.key, required this.notifications});

  static const _people = [
    ['Marco Reyes', 'kirby'],['Angela Santos', 'pagoda'],
    ['Joshua Dela Cruz', 'beach'], ['Patricia Lim', ''],
    ['Kevin Ramos', 'garden'], ['Nicole Garcia', 'rain'],
    ['Adrian Mendoza', 'sunset'],['Camille Torres', ''],
    ['Gabriel Aquino', 'mountain'], ['Sophia Villanueva', 'temple'],
    ['Daniel Bautista', 'hills'],  ['Trisha Navarro', ''],
    ['Miguel Fernandez', 'books'], ['Jasmine Castillo', 'forest'],
    ['Paolo Gutierrez', 'night'], ['Bianca Flores', ''],
    ['Christian Morales', 'sky'],  ['Hannah Rivera', 'dessert'],
    ['Rafael Domingo', 'concert'], ['Kyla Mercado', ''],
  ];

  static const _posts = [
    ['Good Morning, everyone!', '', '150'],
    ['Meet my new adopted dog!', 'https://picsum.photos/id/237/600/400', '250'],
    ['My new apartment is amazing!', 'assets/images/cover.jpg', '500'],
  ];

  static String _asset(String file) =>
      file.isEmpty ? '' : 'assets/images/$file.jpg';

  @override
  Widget build(BuildContext context) {
    final live = notifications.where((n) => n['name'] != 'Test').toList();

    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: live.length + _people.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          if (index < live.length) {
            final n = live[index];
            final avatar =
                n['name'] == 'Veronica Cortez' ? _asset('profile') : '';

            return CustomInformation(
              name: n['name']!,
              post: n['post']!,
              description: n['description']!,
              date: 'Just now',
              profileImageUrl: avatar,
              ownerImageUrl: avatar,
            );
          }

          final i = index - live.length;
          final post = _posts[i % _posts.length];

          return CustomInformation(
            name: _people[i][0],
            post: post[0],
            description: 'Liked your post',
            date: 'December ${29 - i}',
            numOfLikes: int.parse(post[2]),
            profileImageUrl: _asset(_people[i][1]),
            imageUrl: post[1],
            postOwner: 'Veronica Cortez',
            ownerImageUrl: _asset('profile'),
          );
        },
      ),
    );
  }
}