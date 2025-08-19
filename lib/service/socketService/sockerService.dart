import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_config/flutter_config.dart';
import 'package:lms/models/Fileupload/file_upload.dart';
import 'package:lms/service/apiservice/config.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class SocketService {
  late WebSocketChannel channel;
  FileUpload fileUpload = FileUpload();
  bool isLive = true;
  String port = '8000';

  Uri _buildWebSocketUri(String endpoint) {
    String ip = AppConfig.HOST;
    String port = '8000';
    const apiPrefix = AppConfig.API_PREFIX;
    return Uri.parse('ws://$ip:$port/$endpoint');
  }

  Future<bool> connect() async {
    if (isLive) {
      port = '8000';
    }
    try {
      final uri = _buildWebSocketUri('/api/ascend/learnhub/v1/file_upload');
      channel = IOWebSocketChannel.connect(uri.toString());
      bool isConnected = channel.closeCode == null;
      return isConnected;
    } catch (e) {
      return false;
    }
  }

  Future<List<FileUpload>> send({required List<File> files}) async {
    try {
      bool connectionStatus = await connect();
      if (!connectionStatus) {
        throw Exception('WebSocket connection failed');
      }
      final completer = Completer<List<FileUpload>>();
      channel.sink.add(files.length.toString());
      for (int i = 0; i < files.length; i++) {
        File file = files[i];
        List<int> bytes = await file.readAsBytes();
        Uint8List arrayBuffer = Uint8List.fromList(bytes);
        channel.sink.add(arrayBuffer);
      }

      channel.stream.listen(
        (data) {
          List<dynamic> apiResponseList = json.decode(data);
          if (apiResponseList.isNotEmpty) {
            FileUpload data = FileUpload.fromJson(apiResponseList[0]);
            List<FileUpload> res = [];
            res.add(data);
            completer.complete(res);
          }
          channel.sink.close();
        },
        onDone: () {
        },
        onError: (error) {
          completer.completeError(error);
        },
        cancelOnError: true,
      );

      return completer.future;
    } catch (e) {
      throw e;
    }
  }
}
