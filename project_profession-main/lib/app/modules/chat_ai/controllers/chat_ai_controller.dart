import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ChatAiController extends GetxController {
  final messages = <Map<String, dynamic>>[
    {
      'isMe': false,
      'text': 'مرحباً بك! أنا مساعدك الذكي. كيف يمكنني مساعدتك اليوم؟',
      'time': DateTime.now(),
      'image': null,
    },
  ].obs;

  final textController = TextEditingController();
  final scrollController = ScrollController();
  final isLoading = false.obs;
  final ImagePicker _picker = ImagePicker();

  void sendMessage({String? imagePath}) async {
    final text = textController.text.trim();
    if (text.isEmpty && imagePath == null) return;

    // Add user message
    messages.add({
      'isMe': true,
      'text': text,
      'time': DateTime.now(),
      'image': imagePath,
    });

    textController.clear();
    _scrollToBottom();

    // Simulate AI response
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));

    messages.add({
      'isMe': false,
      'text': imagePath != null && text.isEmpty
          ? 'شكراً لإرسال الصورة! سأقوم بتحليلها ومساعدتك.'
          : _generateResponse(text),
      'time': DateTime.now(),
      'image': null,
    });

    isLoading.value = false;
    _scrollToBottom();
  }

  Future<void> pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        sendMessage(imagePath: image.path);
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل اختيار الصورة: $e');
    }
  }

  String _generateResponse(String input) {
    if (input.contains('سعر') || input.contains('كم')) {
      return 'تختلف الأسعار حسب الخدمة المطلوبة ونوع قطع الغيار. يمكنك مراجعة قسم الخدمات للحصول على عرض سعر دقيق.';
    } else if (input.contains('موعد') || input.contains('حجز')) {
      return 'يمكنك حجز موعد من خلال قسم الخدمات واختيار التوقيت المناسب لك.';
    } else if (input.contains('مشكلة') || input.contains('عطل')) {
      return 'يؤسفني سماع ذلك. يرجى تزويدي بمزيد من التفاصيل حول المشكلة لنتمكن من توجيهك للفني المناسب.';
    }
    return 'شكراً لتواصلك. سأبذل قصارى جهدي لمساعدتك في الحصول على أفضل تجربة ممكنة في تطبيقنا.';
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void onClose() {
    // Note: Manual disposal of textController and scrollController is removed
    // to prevent "used after disposed" errors during screen transitions in GetX.
    // The framework will clean up the controller instance.
    super.onClose();
  }
}
