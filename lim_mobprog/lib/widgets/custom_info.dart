
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class Notification extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? profileImage;

  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profileImage,
  });

  Widget buildProfileImage() {
    if (profileImage == null || profileImage!.trim().isEmpty) {
      return const Icon(
        Icons.person,
        color: Colors.white,
      );
    }

    final path = profileImage!.trim();

    return ClipOval(
      child: SizedBox(
        width: 50.r,
        height: 50.r,
        child: path.startsWith('http')
            ? Image.network(
                path,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.person,
                    color: Colors.white,
                  );
                },
              )
            : Image.asset(
                path,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.person,
                    color: Colors.white,
                  );
                },
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25.r,
            backgroundColor: FB_PRIMARY,
            child: buildProfileImage(),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                Text(
                  post,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.black,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
