import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io'; // Untuk mengecek Platform Android/iOS

Future<void> requestInitialPermissions(BuildContext context) async {
  // 1. Meminta izin Kamera
  var cameraStatus = await Permission.camera.status;
  if (cameraStatus.isDenied) {
    await Permission.camera.request();
  }

  // 2. Meminta izin Galeri (Menyesuaikan versi Android/iOS)
  if (Platform.isAndroid) {
    // Memeriksa izin Android 13+ (API 33+)
    var mediaStatus = await Permission.photos.status;
    if (mediaStatus.isDenied) {
      await Permission.photos.request();
    }
    
    // Memeriksa izin Android 12 ke bawah
    var storageStatus = await Permission.storage.status;
    if (storageStatus.isDenied) {
      await Permission.storage.request();
    }
  } else if (Platform.isIOS) {
    var photoStatus = await Permission.photos.status;
    if (photoStatus.isDenied) {
      await Permission.photos.request();
    }
  }
}