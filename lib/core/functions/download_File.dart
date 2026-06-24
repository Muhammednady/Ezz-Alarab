import 'dart:developer';
import 'dart:io';
import '../../logic/notifications_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../classes/dio_helper.dart';

Future<void> downloadPdfFile(String filePath, String fileName) async {
  Directory? directory;
  if (Platform.isAndroid) {
    directory = await Directory('/storage/emulated/0/Download');
    if (!await directory.exists()) {
      directory = await getExternalStorageDirectory();
    }
  } else {
    directory = await getApplicationDocumentsDirectory();
  }

  try {
    await Permission.manageExternalStorage.request();
    final String savePath = '${directory!.path}/$fileName.pdf';
    await DioHelper.dio.download(filePath, savePath);
    NotificationService.instance.showLocalNotification(
        'File Downloaded', 'Please check your download folder');
  } catch (e) {
    log(e.toString());
  }
}
