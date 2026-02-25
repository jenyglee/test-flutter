import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:app_settings/app_settings.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'package:plandar/common/utils/permission_utils.dart';

class CameraTab extends StatefulWidget {
  final Function(int) onPhotoTaken; // 촬영 후 탭 이동을 위한 콜백

  const CameraTab({
    super.key,
    required this.onPhotoTaken,
  });

  @override
  State<CameraTab> createState() => _CameraTabState();
}

class _CameraTabState extends State<CameraTab> {
  String _selectedType = '헤어'; // '헤어' 또는 '피부'
  String? _selectedProduct;
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;
  XFile? _capturedImage;

  final List<Map<String, dynamic>> _hairProducts = [
    {'name': '볼륨 샴푸', 'icon': Icons.local_drink},
    {'name': '헤어 오일', 'icon': Icons.opacity},
    {'name': '스타일링 왁스', 'icon': Icons.wb_iridescent},
  ];

  final List<Map<String, dynamic>> _skinProducts = [
    {'name': '수분 크림', 'icon': Icons.water_drop},
    {'name': '비타민 세럼', 'icon': Icons.light_mode},
    {'name': '선크림', 'icon': Icons.wb_sunny},
  ];

  @override
  void initState() {
    super.initState();
    _checkPermissionAndInitCamera();
  }

  Future<void> _checkPermissionAndInitCamera() async {
    // 먼저 현재 권한 상태 확인
    final hasPermission = await PermissionUtils.permissionCameraCheck();
    if (hasPermission) {
      await _initializeCamera();
      return;
    }

    // 권한이 없으면 권한 요청
    final permissionGranted = await _requestCameraPermission();
    if (permissionGranted) {
      await _initializeCamera();
    } else if (mounted) {
      _showPermissionDialog();
    }
  }

  Future<bool> _requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('카메라 권한 필요'),
          content: const Text('카메라 기능을 사용하려면 카메라 권한이 필요합니다.\n설정에서 권한을 허용해주세요.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('취소'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                AppSettings.openAppSettings(type: AppSettingsType.settings);
              },
              child: const Text('설정으로 이동'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras != null && _cameras!.isNotEmpty) {
        // 전면 카메라 찾기
        final frontCamera = _cameras!.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.front,
          orElse: () => _cameras!.first,
        );

        _cameraController = CameraController(
          frontCamera,
          ResolutionPreset.high,
          enableAudio: false,
        );

        await _cameraController!.initialize();

        if (mounted) {
          setState(() {
            _isCameraInitialized = true;
          });
        }
      }
    } catch (e) {
      debugPrint('카메라 초기화 오류: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('카메라를 초기화할 수 없습니다.')),
        );
      }
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 카메라 뷰 / 프리뷰 (전체 화면)
        Column(
          children: [
            SizedBox(height: 100), // 상단 바 공간 확보
            Expanded(
              child: _capturedImage != null ? _buildPreview() : _buildCameraView(),
            ),
            _capturedImage != null ? _buildConfirmButtons() : _buildBottomControls(),
          ],
        ),
        // 상단 바 (카메라 위에 표시)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: _buildTopBar(),
        ),
      ],
    );
  }

  Widget _buildTopBar() {
    final products = _selectedType == '헤어' ? _hairProducts : _skinProducts;

    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.black87,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        children: [
          // 고정된 타입 선택 버튼 (헤어/피부)
          _buildTypeSelector(),
          SizedBox(width: 12),
          // 제품 추천 리스트
          ...products.map((product) => _buildProductChip(product)),
        ],
      ),
    );
  }

  Widget _buildTypeSelector() {
    return Container(
      width: 80,
      margin: EdgeInsets.only(right: 4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => _showTypeSelector(),
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.blue[600],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _selectedType == '헤어' ? Icons.content_cut : Icons.face,
                    color: Colors.white,
                    size: 24,
                  ),
                  SizedBox(height: 2),
                  Text(
                    _selectedType,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductChip(Map<String, dynamic> product) {
    final isSelected = _selectedProduct == product['name'];

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedProduct = isSelected ? null : product['name'];
        });
      },
      child: Container(
        width: 80,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[600] : Colors.grey[800],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.white : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              product['icon'] as IconData,
              color: Colors.white,
              size: 24,
            ),
            const SizedBox(height: 2),
            Flexible(
              child: Text(
                product['name'] as String,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraView() {
    if (!_isCameraInitialized || _cameraController == null) {
      return Container(
        color: Colors.black,
        child: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    return Container(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 카메라 프리뷰 - 전체 화면에 꽉 채우기
          FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: _cameraController!.value.previewSize!.height,
              height: _cameraController!.value.previewSize!.width,
              child: CameraPreview(_cameraController!),
            ),
          ),
          // 가이드 오버레이
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.75,
              height: MediaQuery.of(context).size.width * 1.0,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(200),
              ),
            ),
          ),
          Positioned(
            top: 16,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _selectedType == '헤어'
                      ? '얼굴 전체가 보이도록 촬영해주세요'
                      : '정면을 바라보고 촬영해주세요',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreview() {
    // 전면 카메라인지 확인
    final isFrontCamera = _cameraController?.description.lensDirection == CameraLensDirection.front;

    return Container(
      color: Colors.black,
      child: Stack(
        children: [
          // 촬영된 이미지 표시
          Center(
            child: Transform(
              alignment: Alignment.center,
              transform: isFrontCamera ? Matrix4.rotationY(3.14159) : Matrix4.identity(),
              child: Image.file(
                File(_capturedImage!.path),
                fit: BoxFit.contain,
              ),
            ),
          ),
          Positioned(
            top: 16,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _selectedType == '헤어' ? '헤어 분석을 시작합니다' : '피부 분석을 시작합니다',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControls() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      color: Colors.black87,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 갤러리 버튼
          IconButton(
            onPressed: () {
              // TODO: 갤러리에서 사진 선택
            },
            icon: const Icon(Icons.photo_library, color: Colors.white, size: 32),
          ),
          // 촬영 버튼
          GestureDetector(
            onTap: _handleCapture,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                color: Colors.white24,
              ),
              child: const Icon(
                Icons.camera,
                color: Colors.white,
                size: 36,
              ),
            ),
          ),
          // 카메라 전환 버튼
          IconButton(
            onPressed: _switchCamera,
            icon: const Icon(Icons.flip_camera_ios, color: Colors.white, size: 32),
          ),
        ],
      ),
    );
  }

  Future<void> _handleCapture() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    try {
      final XFile photo = await _cameraController!.takePicture();
      setState(() {
        _capturedImage = photo;
      });
    } catch (e) {
      debugPrint('사진 촬영 오류: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('사진을 촬영할 수 없습니다.')),
        );
      }
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;

    final currentCamera = _cameraController!.description;
    final newCamera = _cameras!.firstWhere(
      (camera) => camera.lensDirection != currentCamera.lensDirection,
      orElse: () => currentCamera,
    );

    await _cameraController?.dispose();

    _cameraController = CameraController(
      newCamera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await _cameraController!.initialize();

    if (mounted) {
      setState(() {});
    }
  }

  Widget _buildConfirmButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      color: Colors.black87,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 다시 촬영 버튼
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _capturedImage = null;
              });
            },
            icon: const Icon(Icons.camera_alt),
            label: const Text('다시 촬영'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[700],
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
          // 확인 버튼
          ElevatedButton.icon(
            onPressed: _processPhoto,
            icon: const Icon(Icons.check),
            label: const Text('분석 시작'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[600],
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  void _showTypeSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) => SafeArea(
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '분석 타입 선택',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _buildTypeOption('헤어', Icons.content_cut),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTypeOption('피부', Icons.face),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeOption(String type, IconData icon) {
    final isSelected = _selectedType == type;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedType = type;
          _selectedProduct = null; // 타입 변경시 선택 제품 초기화
        });
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[600] : Colors.grey[800],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.white : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 48),
            SizedBox(height: 8),
            Text(
              type,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _processPhoto() {
    if (_capturedImage == null) return;

    // 촬영/선택 완료 후 해당 탭으로 이동
    if (_selectedType == '헤어') {
      widget.onPhotoTaken(1); // 헤어 분석 탭으로 이동
    } else {
      widget.onPhotoTaken(2); // 피부 분석 탭으로 이동
    }

    // TODO: 실제로는 여기서 서버에 이미지 전송 후 분석 시작
    // 이미지 경로: _capturedImage!.path
  }
}