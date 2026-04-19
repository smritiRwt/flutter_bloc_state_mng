import 'package:bloc_app/bloc/switch/switch_events.dart';
import 'package:bloc_app/bloc/switch/switch_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchBloc extends Bloc<SwitchEvents,SwitchState>{
  SwitchBloc():super(SwitchState()){
    on<EnableOrDisableNotification>(_enableDisbaleNotifcation);
        on<SliderEvent>(_sliderProgress);

  }


void _enableDisbaleNotifcation(EnableOrDisableNotification events, Emitter<SwitchState>emit){
  emit(state.copyWith(isNotificationEnabled: !state.isNotificationEnabled));

}


void _sliderProgress(SliderEvent events, Emitter<SwitchState>emit){
  emit(state.copyWith(slider: events.slider));

}
  
}