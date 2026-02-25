import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

final class ImagePickerHelpers {
  const ImagePickerHelpers._();

  static Future<XFile?> pick(BuildContext context, ImageSource source) async {
    final XFile? file = await ImagePicker().pickImage(source: source);
    // if (context.mounted) Navigator.pop(context);
    return file;
  }

  static Future<XFile?> pickMedia(
    BuildContext context,
    ImageSource source,
  ) async {
    final XFile? file = await ImagePicker().pickMedia();
    // if (context.mounted) Navigator.pop(context);
    return file;
  }

  static Future<XFile?> pickVideo(
    BuildContext context,
    ImageSource source,
  ) async {
    final XFile? file = await ImagePicker().pickVideo(source: source);
    // if (context.mounted) Navigator.pop(context);
    return file;
  }

  static Future<List<XFile>> pickMultiImage() async {
    final List<XFile> file = await ImagePicker().pickMultiImage();
    return file;
  }
}
