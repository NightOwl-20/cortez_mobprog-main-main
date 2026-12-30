import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Icon? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
  });

  Widget _leading() {
    const fallback = Icon(Icons.image_not_supported, size: 30);
    if (icon != null) return icon!;
    if (imageUrl.isEmpty) return fallback;

    final ImageProvider provider = imageUrl.startsWith('http')
        ? NetworkImage(imageUrl)
        : AssetImage(imageUrl) as ImageProvider;

    return ClipOval(
      child: Image(
        image: provider,
        width: 40,
        height: 40,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: ScreenUtil().setHeight(8),
        horizontal: ScreenUtil().setWidth(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 40, height: 40, child: _leading()),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(15),
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(15),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}