import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';

ImageProvider imageFrom(String path) =>
    path.startsWith('http') ? NetworkImage(path) : AssetImage(path);

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes = widget.numOfLikes;

  Widget _action(IconData icon, String label, VoidCallback onPressed) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: FB_DARK_PRIMARY),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: FB_DARK_PRIMARY,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasAvatar = widget.profileImageUrl.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.imageUrl.isNotEmpty)
              Image(
                image: imageFrom(widget.imageUrl),
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => const SizedBox(),
              ),
            ListTile(
              leading: CircleAvatar(
                radius: ScreenUtil().setSp(25),
                backgroundImage:
                    hasAvatar ? imageFrom(widget.profileImageUrl) : null,
                child: hasAvatar ? null : const Icon(Icons.person),
              ),
              title: CustomText(
                text: widget.userName,
                fontSize: ScreenUtil().setSp(18),
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              subtitle: CustomText(
                text: widget.date,
                fontSize: ScreenUtil().setSp(13),
                color: Colors.grey,
              ),
              trailing: const Icon(Icons.more_horiz),
            ),
            Padding(
              padding: EdgeInsets.all(ScreenUtil().setSp(20)),
              child: CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(16),
                color: Colors.black,
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _action(Icons.thumb_up, _likes == 0 ? 'Like' : '$_likes',
                    () => setState(() => _likes++)),
                _action(Icons.comment, 'Comment', () {}),
                _action(Icons.redo, 'Share', () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }
}