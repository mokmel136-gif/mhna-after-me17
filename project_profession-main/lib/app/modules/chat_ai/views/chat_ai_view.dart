import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../controllers/chat_ai_controller.dart';
import 'package:intl/intl.dart' as intl;

class ChatAiView extends GetView<ChatAiController> {
  const ChatAiView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(4.r),
              decoration: BoxDecoration(
                color: ColorManager.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.auto_awesome, color: ColorManager.primary, size: 20.sp),
            ),
            SizedBox(width: 8.w),
            Text(
              'المساعد الذكي',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge!.color,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
              controller: controller.scrollController,
              padding: EdgeInsets.all(16.r),
              itemCount: controller.messages.length,
              itemBuilder: (context, index) {
                final message = controller.messages[index];
                return _buildMessageBubble(context, message);
              },
            )),
          ),
          Obx(() => controller.isLoading.value
            ? Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 8.r),
                child: Row(
                  children: [
                    Text(
                      'المساعد يكتب الآن...',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontStyle: FontStyle.italic,
                        color: ColorManager.grayShades[400],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    SizedBox(
                      width: 12.w,
                      height: 12.w,
                      child: CircularProgressIndicator(strokeWidth: 2, color: ColorManager.primary),
                    ),
                  ],
                ),
              )
            : const SizedBox.shrink()),
          _buildInputSection(context),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(BuildContext context, Map<String, dynamic> message) {
    bool isMe = message['isMe'] ?? false;
    String? imagePath = message['image'];

    return Align(
      alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        constraints: BoxConstraints(maxWidth: Get.width * 0.75),
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: isMe ? ColorManager.primary : Theme.of(context).cardColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.r),
            topRight: Radius.circular(20.r),
            bottomLeft: isMe ? Radius.zero : Radius.circular(20.r),
            bottomRight: isMe ? Radius.circular(20.r) : Radius.zero,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.start : CrossAxisAlignment.end,
          children: [
            if (imagePath != null)
              Container(
                margin: EdgeInsets.only(bottom: 8.h),
                constraints: BoxConstraints(
                  maxHeight: 200.h,
                  maxWidth: double.infinity,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.file(
                  File(imagePath),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, color: Colors.red),
                ),
              ),
            if (message['text'] != null && message['text'].isNotEmpty)
              Text(
                message['text'] ?? '',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: isMe ? Colors.white : Theme.of(context).textTheme.bodyLarge!.color,
                ),
                textAlign: TextAlign.right,
              ),
            SizedBox(height: 4.h),
            Text(
              intl.DateFormat('HH:mm').format(message['time'] ?? DateTime.now()),
              style: TextStyle(
                fontSize: 10.sp,
                color: isMe ? Colors.white.withOpacity(0.7) : ColorManager.grayShades[400],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: controller.pickImage,
            child: Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                border: Border.all(color: ColorManager.primary),
                color: ColorManager.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.image_outlined, color: ColorManager.primary, size: 24.sp),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              controller: controller.textController,
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: 'اكتب رسالتك هنا...',
                hintStyle: TextStyle(color: ColorManager.grayShades[300]),
                filled: true,
                fillColor: Theme.of(context).scaffoldBackgroundColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.r),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              ),
              onSubmitted: (_) => controller.sendMessage(),
            ),
          ),
          SizedBox(width: 12.w),
          GestureDetector(
            onTap: () => controller.sendMessage(),
            child: Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                border: Border.all(color: ColorManager.primary),
                color: Theme.of(context).cardColor,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.send_rounded, color: ColorManager.primary, size: 24.sp),
            ),
          ),
        ],
      ),
    );
  }
}
