import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class CameraLightMeterScreen extends StatefulWidget {
  const CameraLightMeterScreen({super.key});

  @override
  State<CameraLightMeterScreen> createState() => _CameraLightMeterScreenState();
}

class _CameraLightMeterScreenState extends State<CameraLightMeterScreen>
    with WidgetsBindingObserver {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  bool _isCameraInitialized = false;
  bool _isStreaming = false;

  // Measurement values
  double _luxValue = 1200.0;
  bool _isManualMode = false;
  DateTime _lastFrameTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        setState(() {
          _isManualMode = true;
          _isCameraInitialized = false;
        });
        return;
      }

      // Use back camera by default
      final backCamera = _cameras.firstWhere(
        (cam) => cam.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras.first,
      );

      final controller = CameraController(
        backCamera,
        ResolutionPreset.low,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.yuv420,
      );

      await controller.initialize();
      if (!mounted) return;

      setState(() {
        _controller = controller;
        _isCameraInitialized = true;
      });

      _startImageStream();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isManualMode = true; // Fallback gracefully to interactive simulation
      });
    }
  }

  void _startImageStream() {
    if (_controller == null || !_controller!.value.isInitialized) return;
    if (_isStreaming) return;

    try {
      _isStreaming = true;
      _controller!.startImageStream((CameraImage image) {
        final now = DateTime.now();
        // Throttle updates to ~4 times per second for smooth UI
        if (now.difference(_lastFrameTime).inMilliseconds < 250) return;
        _lastFrameTime = now;

        if (_isManualMode) return;

        // Plane 0 contains Y (luminance) data in YUV format
        if (image.planes.isNotEmpty) {
          final plane = image.planes[0];
          final bytes = plane.bytes;
          if (bytes.isNotEmpty) {
            int totalY = 0;
            // Sample every 8th byte for fast calculation
            const step = 8;
            int count = 0;
            for (int i = 0; i < bytes.length; i += step) {
              totalY += bytes[i];
              count++;
            }
            if (count > 0) {
              final double avgY = totalY / count; // 0..255
              // Exponential conversion from pixel luminance to approximate lux
              final normalized = avgY / 255.0;
              final calculatedLux = (normalized * normalized * 8500.0) + 50.0;
              if (mounted) {
                setState(() {
                  _luxValue = calculatedLux.clamp(50.0, 10000.0);
                });
              }
            }
          }
        }
      });
    } catch (_) {
      // If image stream fails, fallback to manual mode
      setState(() {
        _isManualMode = true;
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_controller == null || !_controller!.value.isInitialized) return;

    if (state == AppLifecycleState.inactive) {
      _controller?.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initCamera();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (_isStreaming) {
      try {
        _controller?.stopImageStream();
      } catch (_) {}
    }
    _controller?.dispose();
    super.dispose();
  }

  _LightZone _getLightZone(double lux) {
    if (lux < 500) {
      return const _LightZone(
        level: 'low',
        nameAr: 'إضاءة منخفضة',
        nameEn: 'Low Light',
        descAr: 'مناسبة للنباتات التي تتحمل الظل مثل جلد النمر ونبتة الزاميا.',
        descEn:
            'Ideal for shade-tolerant plants like Snake Plant and ZZ Plant.',
        icon: Icons.nightlight_round,
        color: Color(0xFF6C757D),
      );
    } else if (lux < 2500) {
      return const _LightZone(
        level: 'medium',
        nameAr: 'إضاءة متوسطة غير مباشرة',
        nameEn: 'Medium Indirect Light',
        descAr:
            'مناسبة لمعظم نباتات الظل مثل البوتس، المونستيرا، والديفنباخيا.',
        descEn: 'Great for most tropical plants like Pothos and Monstera.',
        icon: Icons.wb_cloudy_rounded,
        color: Color(0xFF2D6A4F),
      );
    } else if (lux < 5000) {
      return const _LightZone(
        level: 'bright',
        nameAr: 'إضاءة ساطعة غير مباشرة',
        nameEn: 'Bright Indirect Light',
        descAr:
            'المستوى المثالي لنمو كثيف وسريع مثل التين المعمر والنباتات المزهرة.',
        descEn: 'Ideal for optimal growth such as Fiddle Leaf Fig and Palms.',
        icon: Icons.wb_sunny_rounded,
        color: Color(0xFFE76F51),
      );
    } else {
      return const _LightZone(
        level: 'direct',
        nameAr: 'شمس مباشرة قوية',
        nameEn: 'Direct Sunlight',
        descAr:
            'مناسبة فقط للصبار والعصاريات، قد تحرق أوراق نباتات الظل الرقيقة.',
        descEn: 'Suitable for Cacti & Succulents. May scorch tropical foliage.',
        icon: Icons.sunny,
        color: Color(0xFFD90429),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final theme = Theme.of(context);
    final zone = _getLightZone(_luxValue);

    return Scaffold(
      appBar: AppBar(
        title: Text(isArabic ? 'مقياس الإضاءة الحي' : 'Live Light Meter'),
        actions: [
          IconButton(
            icon: Icon(
              _isManualMode ? Icons.camera_alt_rounded : Icons.tune_rounded,
            ),
            tooltip: isArabic ? 'تبديل وضع القياس' : 'Switch Measurement Mode',
            onPressed: () {
              setState(() {
                _isManualMode = !_isManualMode;
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // Camera Preview or Sensor Viewport
              Container(
                height: 240,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: zone.color.withValues(alpha: 0.25),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (_isCameraInitialized &&
                        _controller != null &&
                        !_isManualMode)
                      CameraPreview(_controller!)
                    else
                      Container(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment.center,
                            radius: 0.8,
                            colors: [
                              zone.color.withValues(alpha: 0.35),
                              Colors.black87,
                            ],
                          ),
                        ),
                        child: Center(
                          child: Icon(zone.icon, size: 80, color: zone.color),
                        ),
                      ),

                    // Grid / Reticle overlay
                    Center(
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.8),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Top indicator bar
                    Positioned(
                      top: 12,
                      left: 12,
                      right: 12,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.65),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _isManualMode
                                      ? Icons.tune_rounded
                                      : Icons.fiber_manual_record_rounded,
                                  color: _isManualMode
                                      ? Colors.amber
                                      : Colors.redAccent,
                                  size: 14,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  _isManualMode
                                      ? (isArabic
                                            ? 'وضع المعايرة اليدوي'
                                            : 'Manual Mode')
                                      : (isArabic
                                            ? 'بث الكاميرا الحي'
                                            : 'Live Sensor'),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Gauge Display
              AppCard(
                padding: const EdgeInsets.symmetric(
                  vertical: 24,
                  horizontal: 20,
                ),
                child: Column(
                  children: [
                    Text(
                      '${_luxValue.round()} LUX',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        color: zone.color,
                        letterSpacing: -0.5,
                      ),
                    ),
                    Text(
                      '${(_luxValue / 10.764).round()} Foot-Candles (fc)',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.textTheme.bodySmall?.color?.withValues(
                          alpha: 0.7,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Status Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: zone.color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: zone.color.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(zone.icon, color: zone.color, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            isArabic ? zone.nameAr : zone.nameEn,
                            style: TextStyle(
                              color: zone.color,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),
                    Text(
                      isArabic ? zone.descAr : zone.descEn,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),

                    // Manual slider if in manual mode or for testing
                    if (_isManualMode) ...[
                      const SizedBox(height: 20),
                      const Divider(),
                      const SizedBox(height: 8),
                      Text(
                        isArabic
                            ? 'اسحب لتجربة واختبار مستويات الإضاءة المختلفة:'
                            : 'Drag to simulate different light environments:',
                        style: theme.textTheme.bodySmall,
                      ),
                      Slider(
                        value: _luxValue,
                        min: 100,
                        max: 8000,
                        divisions: 80,
                        activeColor: zone.color,
                        onChanged: (val) {
                          setState(() {
                            _luxValue = val;
                          });
                        },
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Advice Card
              AppCard(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.lightbulb_outline_rounded,
                        color: AppColors.primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isArabic
                                ? 'كيفية القياس بدقة'
                                : 'How to Measure Accurately',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            isArabic
                                ? 'وجه كاميرا الجهاز نحو المكان الذي ستضع فيه نبتتك، في منتصف النهار للحصول على أدق قراءة.'
                                : 'Point your camera directly at the spot where your plant will sit during midday for best accuracy.',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LightZone {
  final String level;
  final String nameAr;
  final String nameEn;
  final String descAr;
  final String descEn;
  final IconData icon;
  final Color color;

  const _LightZone({
    required this.level,
    required this.nameAr,
    required this.nameEn,
    required this.descAr,
    required this.descEn,
    required this.icon,
    required this.color,
  });
}
