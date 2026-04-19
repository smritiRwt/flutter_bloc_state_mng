import 'package:bloc_app/bloc/image_picker/image_events.dart';
import 'package:bloc_app/bloc/image_picker/image_state.dart' show ImageState;
import 'package:bloc_app/utils/image_picker_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ImageBloc extends Bloc<ImagePickerEvents,ImageState>{
 final ImagePickerUtils imagePickerUtils;


  ImageBloc(this.imagePickerUtils):super(const ImageState()){
    on<PickImageFromCamera>(_pickImageFromCamera);
    on<PickImageFromGallery>(_pickImageFromGallery);
  }

 void _pickImageFromCamera(PickImageFromCamera events, Emitter emit) async{
  XFile? file=await imagePickerUtils.pickImageFromCamera();
  if(file!=null){
    emit(state.copyWith(imageFile:file));
  } 

  }

  void _pickImageFromGallery(PickImageFromGallery events, Emitter emit)async{
    XFile? file=await imagePickerUtils.pickImageFromGallery();
    if(file!=null){
    emit(state.copyWith(imageFile:file));
  }
  }
}