import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Veronica Cortez',
                      fontSize: ScreenUtil().setSp(20),
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        _count('1M', 'followers'),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        _count('10K', 'following'),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                onTap: (index) => setState(() => _tab = index),
                tabs: [_tabLabel('Posts'), _tabLabel('About'), _tabLabel('Photos')],
              ),
              if (_tab == 0) _posts(),
              if (_tab == 1) _about(),
              if (_tab == 2) _photos(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: ScreenUtil().setHeight(200),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            image: const DecorationImage(
              image: AssetImage('assets/images/cover.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: -50,
          left: ScreenUtil().setWidth(20),
          child: Stack(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/profile.jpg'),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.grey[300],
                  child: const Icon(Icons.camera_alt, size: 16, color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _count(String number, String label) {
    return Row(
      children: [
        CustomText(
          text: number,
          fontSize: ScreenUtil().setSp(15),
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        SizedBox(width: ScreenUtil().setWidth(8)),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(15),
          color: Colors.grey,
        ),
      ],
    );
  }

  Widget _tabLabel(String text) {
    return Tab(
      child: CustomText(
        text: text,
        fontSize: ScreenUtil().setSp(15),
        color: Colors.black,
      ),
    );
  }

  Widget _posts() {
    return const Column(
      children: [
        PostCard(
          userName: 'Veronica Cortez',
          postContent: 'Good Morning, everyone!',
          numOfLikes: 150,
          date: 'November 13',
          profileImageUrl: 'assets/images/profile.jpg',
        ),
        PostCard(
          userName: 'Veronica Cortez',
          postContent: 'Meet my new adopted dog!',
          numOfLikes: 250,
          date: 'November 3',
          imageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl: 'assets/images/profile.jpg',
        ),
        PostCard(
          userName: 'Veronica Cortez',
          postContent: 'My new apartment is amazing!',
          numOfLikes: 500,
          date: 'October 11',
          imageUrl: 'assets/images/cover.jpg',
          profileImageUrl: 'assets/images/profile.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        const CustomInformation(
          name: 'Works',
          post: 'Krusty Crab',
          description: 'Description',
          imageUrl: 'https://picsum.photos/id/1062/200/200',
        ),
        const CustomInformation(
          name: 'Student',
          post: 'National University',
          description: 'BSIT MWA',
          imageUrl: 'assets/images/beach.jpg',
        ),
        CustomInformation(
          name: 'Single',
          post: 'Antipolo City',
          description: 'since 2005',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  Widget _photos() {
    const photos = [
      'assets/images/profile.jpg',
      'assets/images/cover.jpg',
      'assets/images/rain.jpg',
      'assets/images/beach.jpg',
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        for (final photo in photos)
          photo.startsWith('http')
              ? Image.network(photo, fit: BoxFit.cover)
              : Image.asset(photo, fit: BoxFit.cover),
      ],
    );
  }
}