import 'package:e_commerce_app/controller/notifications_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:jiffy/jiffy.dart';

class Notificationscreen extends StatelessWidget {
  const Notificationscreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(NotificationsControllerImp());
    return Scaffold(
      appBar: AppBar(title: Text("Notificatios")),
      body: GetBuilder<NotificationsControllerImp>(
        builder:
            (controller) => HandelingDataView(
              statusRequest: controller.statusRequest,
              widget: ListView(
                children: [
                  ...List.generate(
                    controller.data.length,
                    (index) => Stack(
                      children: [
                        ListTile(
                          title: Text(
                            controller.data[index]['notifications_title']
                                .toString(),
                          ),
                          subtitle: Text(
                            controller.data[index]['notifications_body']
                                .toString(),
                          ),
                        ),
                        Positioned(
                          top: 15,
                          right: 2,
                          child: Text(
                            Jiffy.parse(
                              controller.data[index]['notifications_datetime']
                                  .toString(),
                              pattern: "yyyy-MM-dd",
                            ).fromNow(),
                            style: TextStyle(
                              color: colorApp.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}
