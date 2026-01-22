import 'package:permission_handler/permission_handler.dart';
import 'permission_types.dart';

/// Permission service for managing app permissions
class PermissionService {
  static Future<bool> requestPermission(PermissionType permissionType) async {
    final status = await permissionType.permission.request();
    return status.isGranted;
  }

  static Future<bool> isPermissionGranted(PermissionType permissionType) async {
    final status = await permissionType.permission.status;
    return status.isGranted;
  }

  static Future<bool> requestMultiplePermissions(
    List<PermissionType> permissionTypes,
  ) async {
    final permissions = permissionTypes.map((e) => e.permission).toList();
    final statuses = await permissions.request();
    return statuses.values.every((status) => status.isGranted);
  }

  static Future<void> openAppSettings() async {
    await openAppSettings();
  }

  static Future<PermissionStatus> checkPermissionStatus(
    PermissionType permissionType,
  ) async {
    return await permissionType.permission.status;
  }
}
