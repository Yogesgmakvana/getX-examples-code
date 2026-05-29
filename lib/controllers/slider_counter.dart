import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class SliderCounterController extends GetxController{
   RxDouble values=1.0.obs;

   sliderValue(double value){
       values.value=value;
   }
   

}