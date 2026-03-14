import 'package:e_commerce_app/controller/address/addaddresscontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Addaddress extends StatelessWidget {
  const Addaddress({super.key});
  @override
  Widget build(BuildContext context) {
    AddaddresscontrollerImp controllerpage = Get.put(AddaddresscontrollerImp());
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(onPressed: () {}),
      body: Container(
        child: Column(
          children: [
            Expanded(
              child: GoogleMap(
                mapType: MapType.none,
                initialCameraPosition: controllerpage.kGooglePlex,
                onMapCreated: (GoogleMapController controllermap) {
                  controllerpage.completercontroller!.complete(controllermap);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
