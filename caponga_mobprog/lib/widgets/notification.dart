// Flutter also has a class named Notification, so hide it to use ours.
import 'package:flutter/material.dart' hide Notification;
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

// One notification: name, "Posted: <post>", and a description.

class Notification extends StatelessWidget {
  const Notification({
    super.key,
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
  final String? avatarAsset; // null = default person icon

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isRead ? AppColors.white : AppColors.unread,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar with a small icon badge in the corner.
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 26.r,
                backgroundColor: AppColors.lightGrey,
                backgroundImage:
                    avatarAsset != null ? AssetImage(avatarAsset!) : null,
                child: avatarAsset == null
                    ? const Icon(Icons.person, color: AppColors.grey)
                    : null,
              ),
              Positioned(
                right: -2,
                bottom: -2,
                child: CircleAvatar(
                  radius: 10.r,
                  backgroundColor: AppColors.accent,
                  child: Icon(icon, size: 12.r, color: AppColors.white),
                ),
              ),
            ],
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: name, fontWeight: FontWeight.bold),
                SizedBox(height: 2.h),
                Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(
                        text: 'Posted: ',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(text: post),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14.sp, color: AppColors.black),
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: description,
                  fontSize: 13,
                  color: AppColors.grey,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: time,
                  fontSize: 12,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: AppColors.grey),
        ],
      ),
    );
  }
}
