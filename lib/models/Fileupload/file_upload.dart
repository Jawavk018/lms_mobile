import 'dart:convert';

FileUpload fileUploadFromJson(String str) => FileUpload.fromJson(json.decode(str));

String fileUploadToJson(FileUpload data) => json.encode(data.toJson());

class FileUpload {
  String? mediaUrl;
  String? contentType;
  String? mediaType;
  String? thumbnailUrl;
  int? mediaSize;
  bool? isUploaded;
  String? azureId;
  String? documentType;

  FileUpload({
    this.mediaUrl,
    this.contentType,
    this.mediaType,
    this.thumbnailUrl,
    this.mediaSize,
    this.isUploaded,
    this.azureId,
    this.documentType,
  });

  factory FileUpload.fromJson(Map<String, dynamic> json) => FileUpload(
    mediaUrl: json["mediaUrl"],
    contentType: json["contentType"],
    mediaType: json["mediaType"],
    thumbnailUrl: json["thumbnailUrl"],
    mediaSize: json["mediaSize"],
    isUploaded: json["isUploaded"],
    azureId: json["azureId"],
    documentType: json["documentType"],
  );

  Map<String, dynamic> toJson() => {
    "mediaUrl": mediaUrl,
    "contentType": contentType,
    "mediaType": mediaType,
    "thumbnailUrl": thumbnailUrl,
    "mediaSize": mediaSize,
    "isUploaded": isUploaded,
    "azureId": azureId,
    "documentType": documentType,
  };
}
