import 'package:get/get.dart';

class SwitchController extends GetxController{
   RxBool switchValue=false.obs;

   chnageValue(bool value){
    switchValue.value=value;
   }
}