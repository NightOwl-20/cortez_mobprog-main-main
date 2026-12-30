import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final String profileImageUrl;
  final String date;
  final int numOfLikes;
  final String postOwner;
  final String ownerImageUrl;
  final Icon? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.profileImageUrl = '',
    this.date = '',
    this.numOfLikes = 0,
    this.postOwner = '',
    this.ownerImageUrl = '',
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    // Notifications have a date; About items in Profile do not
    final isNotif = date.isNotEmpty;
    final leading = isNotif ? profileImageUrl : imageUrl;
    final size = isNotif ? 50.0 : 40.0;

    return InkWell(
      onTap: !isNotif
          ? null
          : () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    userName: postOwner.isEmpty ? name : postOwner,
                    postContent: post,
                    date: date,
                    numOfLikes: numOfLikes,
                    imageUrl: imageUrl,
                    profileImageUrl: ownerImageUrl,
                  ),
                ),
              ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: ScreenUtil().setHeight(8),
          horizontal: ScreenUtil().setWidth(20),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            icon ??
                CircleAvatar(
                  radius: size / 2,
                  backgroundImage:
                      leading.isEmpty ? null : imageFrom(leading),
                  child: leading.isEmpty ? const Icon(Icons.person) : null,
                ),
            SizedBox(width: ScreenUtil().setWidth(12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(isNotif ? 17 : 15),
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  CustomText(
                    text: isNotif ? 'Posted: $post' : post,
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: isNotif ? Colors.black : Colors.grey,
                    fontStyle: isNotif ? FontStyle.italic : FontStyle.normal,
                  ),
                  if (isNotif)
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                ],
              ),
            ),
            if (isNotif && imageUrl.isNotEmpty)
              Image(
                image: imageFrom(imageUrl),
                width: 55,
                height: 55,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => const SizedBox(),
              ),
          ],
        ),
      ),
    );
  }
}