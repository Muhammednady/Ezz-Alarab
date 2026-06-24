import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';

Future<File?> pickFile({bool isFile = false}) async {
  try {
    // Open file picker
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type:
          isFile
              ? FileType
                  .custom // 👈 for docs/files
              : FileType.image, // 👈 for images
      allowedExtensions:
          isFile
              ? ['pdf', 'doc', 'docx', 'txt'] // 👈 only used with custom
              : null, // 👈 must be null for FileType.image
    );

    if (result != null && result.files.single.path != null) {
      File originalFile = File(result.files.single.path!);

      // Get app's document directory
      Directory appDocDir = await getApplicationDocumentsDirectory();
      String appDocPath = appDocDir.path;
      String newFilePath = '$appDocPath/${originalFile.path.split('/').last}';

      // Copy the file
      File newFile = await originalFile.copy(newFilePath);

      // Verify file existence
      if (await newFile.exists()) {
        log("File successfully copied to: ${newFile.path}");
        return newFile; // Return the copied file
      } else {
        log("File copy failed.");
        return null;
      }
    } else {
      log("No file selected or file path is null.");
      return null;
    }
  } catch (e, stacktrace) {
    log("Error selecting file: $e");
    log("Stacktrace: $stacktrace");
    return null;
  }
}
