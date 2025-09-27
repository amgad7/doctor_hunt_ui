import 'package:doctor_hunt/core/styles/app_colors.dart';
import 'package:doctor_hunt/core/styles/app_text_style.dart';
import 'package:doctor_hunt/core/widgets/custom_background_widget.dart';
import 'package:doctor_hunt/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundWidget(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.menu_book_sharp, size: 80.sp, color: AppColors.primaryColor),
            HeightSpace(20),
            Text("Bookmarks", style: AppTextStyle.rubik25Bold),
            HeightSpace(10),
            Text(
              "Your bookmarked content will appear here",
              style: AppTextStyle.rubik16SemiBold.copyWith(color: AppColors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
