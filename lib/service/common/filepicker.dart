import 'dart:io';

import 'package:file_picker/file_picker.dart';
// import 'package:homenurse/src/services/common/snackbars.dart';

class FileManager {
  late FilePickerResult? filePicker;
  late String? outputFile;

  Future<List<File>> open(
      {required bool allowMultiple,
      required List<String> allowedExtensions}) async {
    filePicker = await FilePicker.platform.pickFiles(
        allowMultiple: allowMultiple,
        type: FileType.custom,
        allowedExtensions: allowedExtensions);
    // if (filePicker != null) {
      List<File> files = filePicker!.paths.map((path) => File(path!)).toList();
      return files;
    // } else {
    //
    // }
  }

  saveFile({required String fileName}) async {
    // outputFile = await FilePicker.platform.saveFile(fileName: fileName);
    // if (outputFile == null) {
    //   return outputFile;
    // }
  }
}
