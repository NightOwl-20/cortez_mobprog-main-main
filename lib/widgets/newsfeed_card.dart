
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class NewsFeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String avatarPath;
  final String? postImagePath;
  final void Function(String, String, String)? onNotification;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.avatarPath,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.postImagePath,
    this.onNotification,
  });

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFFAFF),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(12)),
      ),
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(20),
                  backgroundColor: Colors.grey.shade300,
                  backgroundImage: AssetImage(widget.avatarPath),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomFont(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(5)),

            CustomFont(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),

            if (widget.postImagePath != null) ...[
              SizedBox(height: ScreenUtil().setHeight(5)),
              ClipRRect(
                borderRadius: BorderRadius.circular(ScreenUtil().setSp(4)),
                child: Image.asset(
                  widget.postImagePath!,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: ScreenUtil().setHeight(180),
                      color: Colors.grey.shade200,
                      alignment: Alignment.center,
                      child: const Text('Image could not be loaded'),
                    );
                  },
                ),
              ),
            ],

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      if (_isLiked) {
                        _likes--;
                        _isLiked = false;
                      } else {
                        _likes++;
                        _isLiked = true;
                      }
                    });

                    if (_isLiked) {
                      widget.onNotification?.call(
                        widget.userName,
                        widget.postContent,
                        'Liked your post',
                      );
                    }
                  },
                  icon: Icon(
                    Icons.thumb_up,
                    color: _isLiked ? Colors.blue : FB_DARK_PRIMARY,
                  ),
                  label: CustomFont(
                    text: _likes.toString(),
                    fontSize: ScreenUtil().setSp(12),
                    color: _isLiked ? Colors.blue : FB_DARK_PRIMARY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    widget.onNotification?.call(
                      widget.userName,
                      widget.postContent,
                      'Commented on your post',
                    );
                  },
                  icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                  label: CustomFont(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    widget.onNotification?.call(
                      widget.userName,
                      widget.postContent,
                      'Shared your post',
                    );
                  },
                  icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                  label: CustomFont(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
              ],
            ),

            Row(
              children: [
                const Icon(Icons.person),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setSp(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomFont(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            CustomFont(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}

class CustomFont extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final FontWeight? fontWeight;

  const CustomFont({
    super.key,
    required this.text,
    required this.fontSize,
    required this.color,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }
}
