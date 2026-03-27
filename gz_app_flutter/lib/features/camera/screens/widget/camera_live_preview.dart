import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraLivePreview extends StatelessWidget {
  final CameraController controller;

  const CameraLivePreview({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: controller.value.previewSize!.height,
          height: controller.value.previewSize!.width,
          child: CameraPreview(controller),
        ),
      ),
    );
  }
}