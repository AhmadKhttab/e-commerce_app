import 'package:e_commerce_app/controller/orders/pendingorders_controller.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

requestPermissionNotification() async {
  // ignore: unused_local_variable
  NotificationSettings settings = await FirebaseMessaging.instance
      .requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
}

fcmconfig() {
  FirebaseMessaging.onMessage.listen((message) {
    print("========== Notifications ===========");
    print(message.notification!.title);
    print(message.notification!.body);
    // FlutterRingtonePlayer().playNotification();
    Get.snackbar(message.notification!.title!, message.notification!.body!);
    refreshPageNotification(message.data);
  });
}

refreshPageNotification(data) {
  if (Get.currentRoute == '/pending' &&
      data['pagename'] == 'refreshorderpending') {
    PendingordersControllerImp controller = Get.find();
    controller.refreshOrder();
  }
}
