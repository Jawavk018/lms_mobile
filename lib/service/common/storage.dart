// import 'dart:convert';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
//
// class Storage {
//   final androidOptions = const AndroidOptions(encryptedSharedPreferences: true);
//   final iosOptions =
//       const IOSOptions(accessibility: KeychainAccessibility.first_unlock);
//   var storage = FlutterSecureStorage();
//
//   write(key, value) async {
//     var data= await storage.write(key: key, value: value.toString());
//     return data;
//   }
//
//   androidWrite(key, value) async {
//     await storage.write(key: key, value: value, aOptions: androidOptions);
//   }
//
//   iosWrite(key, value) async {
//     await storage.write(key: key, value: value, iOptions: iosOptions);
//   }
//
//   read(key) async {
//     return json.decode(await storage.read(key: key) ?? 'null');
//   }
//
//   delete(key) async {
//     await storage.delete(key: key);
//   }
//
//   deleteAll() async {
//     await storage.deleteAll();
//   }
// }
