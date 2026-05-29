import 'package:get/get.dart';

class CounterController extends GetxController{
  RxInt counter=0.obs;

  incrementConter(){
    counter.value++;
    print(counter.value);
  }
}