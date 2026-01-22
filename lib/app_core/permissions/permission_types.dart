import 'package:permission_handler/permission_handler.dart';

/// Permission types enum
enum PermissionType {
  camera,
  microphone,
  gallery,
  location,
  contacts,
  calendar,
  files,
}

/// Extensions for PermissionType
extension PermissionTypeExtension on PermissionType {
  Permission get permission {
    switch (this) {
      case PermissionType.camera:
        return Permission.camera;
      case PermissionType.microphone:
        return Permission.microphone;
      case PermissionType.gallery:
        return Permission.photos;
      case PermissionType.location:
        return Permission.location;
      case PermissionType.contacts:
        return Permission.contacts;
      case PermissionType.calendar:
        return Permission.calendar;
      case PermissionType.files:
        return Permission.storage;
    }
  }
}
