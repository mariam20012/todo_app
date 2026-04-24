import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageManager extends StatefulWidget {
  const ImageManager({
    super.key,
    required this.unselectedImageBuilder,
    required this.selectedImageBuilder,
    required this.onImageSelected,
    this.networkImageBuilder,
  });

  final Widget unselectedImageBuilder;
  final Widget Function(String imagePath) selectedImageBuilder;
  final Function(String imagePath) onImageSelected;
  final Widget? networkImageBuilder;

  @override
  State<ImageManager> createState() => _ImageManagerState();
}

class _ImageManagerState extends State<ImageManager> {
  final ImagePicker picker = ImagePicker();
  XFile? image;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: pickImage,
      child: Builder(builder: (context) {
        if (image != null) {
          return widget.selectedImageBuilder(image!.path);
        } else if (widget.networkImageBuilder != null) {
          return widget.networkImageBuilder!;
        }
        return widget.unselectedImageBuilder;
      }),
    );
  }

  Future<void> pickImage() async {
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        image = pickedFile;
      });
      widget.onImageSelected(pickedFile.path);
    }
  }
}