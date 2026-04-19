import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerUtils {
  final ImagePicker imagePicker = ImagePicker();
  Future<XFile?> pickImageFromCamera() async{
    final XFile? image=await imagePicker.pickImage(source: ImageSource.camera);
    return image;
  }

  Future<XFile?> pickImageFromGallery() async{
    final XFile? image= await imagePicker.pickImage(source: ImageSource.gallery);
    return image;
  }
  
}