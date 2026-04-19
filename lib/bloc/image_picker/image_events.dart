import 'package:equatable/equatable.dart';

abstract class ImagePickerEvents extends Equatable{
  const ImagePickerEvents();

  @override
  List<Object?> get props=>[];
}

class PickImageFromGallery extends ImagePickerEvents{}
class PickImageFromCamera extends ImagePickerEvents{} 