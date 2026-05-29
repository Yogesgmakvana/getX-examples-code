import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:getx_operations/controllers/slider_counter.dart';
import 'package:getx_operations/controllers/switch_controller.dart';

class HOmeScreen extends StatefulWidget {
  const HOmeScreen({super.key});

  @override
  State<HOmeScreen> createState() => _HOmeScreenState();
}

class _HOmeScreenState extends State<HOmeScreen> {
  final SliderCounterController _sController=Get.put(SliderCounterController());
  final SwitchController _switchController=Get.put(SwitchController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //languages 
            ListTile(
              title: Text('message'.tr),
              subtitle: Text('name'.tr),
            ),
            SizedBox(
              height: 50,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(onPressed:() {
                  Get.updateLocale(Locale('eng','US'));
                }, child: Text('English')),
                                OutlinedButton(onPressed:() {
                  Get.updateLocale(Locale('hindi','IND'));
                }, child: Text('hindi')),
              ],
            ),
            //botoomsheet
            TextButton(onPressed:() {
              openBottomSheet();
            }, child: Text('bottomsheets')),
             SizedBox(
              height: 30,
             ),
             //alert box
              TextButton(onPressed:() {
              openAlertBox();
            }, child: Text('alrt box')),

            //slider
         Obx((){
          return   Column(
            children: [
               Slider(value:_sController.values.value,
             onChanged:(value) {
               _sController.sliderValue(value);
             },),

             Text('${_sController.values.value*100.floor()}%'),
            ],
          );
             
         },
         
         ),

         //switch
         Obx((){
          return Switch(value:_switchController.switchValue.value ,
           onChanged: (value) {
             _switchController.chnageValue(value);
           },);
         }),

          ],
        ),
      ),
    );
  }
 


  Future<void>openBottomSheet()async{
   Get.bottomSheet(
       BottomSheet(onClosing:() {
         
       }, builder: (context){
        return Container(
          height: Get.height * .5,
          width: Get.width * .8,
          decoration: BoxDecoration(
            color: Colors.blueAccent,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(15),topRight: Radius.circular(15))
          ),
          child: Column(
            children: [
                ListTile(
                   onTap: () {
                    Get.changeTheme(ThemeData.dark());
                  },
                  title: Text('Dark Mode'),
                  leading: Icon(Icons.dark_mode),
                ),
                 ListTile(
                    onTap: () {
                    Get.changeTheme(ThemeData.light());
                  },
                  title: Text('light Mode'),
                  leading: Icon(Icons.light),
                
                ),

                SizedBox(
                  height: 70,
                ),

                OutlinedButton(onPressed:() {
                  Get.back();
                }, child: Text('Back')),
            ],
          ),
        );
       })
    );
  }


  Future<void>openAlertBox()async{
    return Get.dialog(
      
      Dialog(
        
        child: Column(
          children: [
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                 ),
               ),
          ],
        ),
      ),
    );
  }
}