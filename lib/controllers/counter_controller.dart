import 'package:get/state_manager.dart';

class CounterController extends GetxController{
  RxInt counter=0.obs;

  incrementConter(){
    counter.value++;
    print(counter.value);
  }
}