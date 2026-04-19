import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

class ImageState extends Equatable{
final XFile? imageFile;
const ImageState({this.imageFile});


ImageState copyWith({XFile? imageFile}){
  return ImageState(imageFile: imageFile??this.imageFile);
}

  @override
  List<Object?> get props=>[imageFile];
}