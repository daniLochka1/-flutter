import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({Key? key}) : super(key: key);

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  bool _isCameraInitialized = false;
  bool _isCameraError = false;
  XFile? _capturedImage;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeCamera();
    });
  }

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (!mounted) return;
        setState(() => _isCameraError = true);
        return;
      }

      final firstCamera = cameras.first;
      _controller = CameraController(
        firstCamera,
        ResolutionPreset.medium,
      );

      await _controller!.initialize();

      if (!mounted) return;
      setState(() => _isCameraInitialized = true);
    } catch (e) {
      print('Ошибка инициализации камеры: $e');
      if (!mounted) return;
      setState(() => _isCameraError = true);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сфотографировать небо')),
      body: _buildBody(),
      floatingActionButton: _buildFloatingButton(),
    );
  }

  Widget _buildBody() {
    if (_capturedImage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.file(File(_capturedImage!.path)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => _capturedImage = null),
              child: const Text('Сделать новый снимок'),
            ),
          ],
        ),
      );
    }

    if (_isCameraError) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error, size: 64, color: Colors.red),
            SizedBox(height: 16),
            Text('Не удалось запустить камеру'),
          ],
        ),
      );
    }

    if (!_isCameraInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_controller != null && _controller!.value.isInitialized) {
      return CameraPreview(_controller!);
    }

    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildFloatingButton() {
    if (!_isCameraInitialized || _controller == null || _capturedImage != null) {
      return Container();
    }

    return FloatingActionButton(
      onPressed: () async {
        try {
          final image = await _controller!.takePicture();
          if (!mounted) return;
          setState(() => _capturedImage = image);
        } catch (e) {
          print('Ошибка при съёмке: $e');
        }
      },
      child: const Icon(Icons.camera),
    );
  }
}