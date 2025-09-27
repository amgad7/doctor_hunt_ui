import 'package:doctor_hunt/core/styles/app_colors.dart';
import 'package:doctor_hunt/core/styles/app_text_style.dart';
import 'package:doctor_hunt/core/widgets/custom_background_widget.dart';
import 'package:doctor_hunt/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookScreen extends StatelessWidget {
  const BookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundWidget(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_outlined, size: 80.sp, color: Colors.blue),
            HeightSpace(20),
            Text("Messages", style: AppTextStyle.rubik25Bold),
            HeightSpace(10),
            Text(
              "Your conversations will appear here",
              style: AppTextStyle.rubik16SemiBold.copyWith(color: AppColors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
