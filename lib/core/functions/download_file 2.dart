import 'package:dio/dio.dart';
import '../../logic/notifications_service.dart';
import 'package:path_provider/path_provider.dart';

Future<void> downloadFile(String filePath) async {
  String fileName = filePath.split("/").last;
  final dir = await getDownloadsDirectory();
  final saveDir = "${dir!.path}/$fileName";
  try {
    await Dio().download(filePath, saveDir);
    NotificationService.instance.showLocalNotification(
        'File Downloaded', 'Please check your download folder');
  } catch (e) {
    throw Exception(e);
  }
}
