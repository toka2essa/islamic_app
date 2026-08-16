import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:islamic_app/app/app_pages.dart';
import 'package:islamic_app/core/theme/font_theme.dart';

/// Helper to convert English digits to Arabic digits
String toArabicNumbers(String input) {
  const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  for (int i = 0; i < english.length; i++) {
    input = input.replaceAll(english[i], arabic[i]);
  }
  return input;
}

/// 1. Top Header Widget (Matching Exact HTML Specification)
class HomeTopHeader extends StatelessWidget {
  const HomeTopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Main Title Header (Right Side in RTL)
            const Text(
              'السلام عليكم، حيّاك الله',
              style: TextStyle(
                fontFamily: AppFonts.serifText,
                fontSize: 20,
                fontWeight: AppFonts.bold,
                color: Color(0xFF3D2A1C),
              ),
            ),

            // Bell Button (Left Side in RTL)
            InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1E6CF),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0x1F3D2A1C)),
                ),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  color: Color(0xFF5C2116),
                  size: 20,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Date Pill Row
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFF1E6CF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            toArabicNumbers('${_getArabicWeekday(DateTime.now().weekday)}، ${DateTime.now().day} ${_getArabicMonth(DateTime.now().month)} ${DateTime.now().year} — ٣ ربيع الأول ١٤٤٨هـ'),
            style: const TextStyle(
              fontFamily: AppFonts.sans,
              fontSize: 11,
              fontWeight: AppFonts.medium,
              color: Color(0xFF93816D),
            ),
          ),
        ),
      ],
    );
  }

  static String _getArabicWeekday(int weekday) {
    switch (weekday) {
      case DateTime.monday: return 'الإثنين';
      case DateTime.tuesday: return 'الثلاثاء';
      case DateTime.wednesday: return 'الأربعاء';
      case DateTime.thursday: return 'الخميس';
      case DateTime.friday: return 'الجمعة';
      case DateTime.saturday: return 'السبت';
      case DateTime.sunday: return 'الأحد';
      default: return '';
    }
  }

  static String _getArabicMonth(int month) {
    switch (month) {
      case 1: return 'يناير';
      case 2: return 'فبراير';
      case 3: return 'مارس';
      case 4: return 'أبريل';
      case 5: return 'مايو';
      case 6: return 'يونيو';
      case 7: return 'يوليو';
      case 8: return 'أغسطس';
      case 9: return 'سبتمبر';
      case 10: return 'أكتوبر';
      case 11: return 'نوفمبر';
      case 12: return 'ديسمبر';
      default: return '';
    }
  }
}

/// Signature Element: Prayer Sun Arc Painter matching exact HTML specification
class PrayerArcPainter extends CustomPainter {
  final int activeIndex;
  final double pulseValue;

  PrayerArcPainter({required this.activeIndex, required this.pulseValue});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Arc Path
    final path = Path();
    final startPt = Offset(25, h * 0.92);
    final control1Pt = Offset(130, h * 0.15);
    final control2Pt = Offset(260, h * 0.15);
    final endPt = Offset(w - 25, h * 0.92);

    path.moveTo(startPt.dx, startPt.dy);
    path.cubicTo(control1Pt.dx, control1Pt.dy, control2Pt.dx, control2Pt.dy, endPt.dx, endPt.dy);

    // Gradient Paint
    final gradient = const LinearGradient(
      colors: [
        Color(0xFF331209), // Isha
        Color(0xFFC9502C), // Maghrib
        Color(0xFFEB9457), // Asr
        Color(0xFFF2DEA3), // Dhuhr
        Color(0xFFF0C9A0), // Fajr
      ],
    );

    final paint = Paint()
      ..shader = gradient.createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, paint);

    // Positions for 5 prayers along the curve
    final List<Offset> nodes = [
      Offset(w - 25, h * 0.92), // Fajr
      Offset(w * 0.72, h * 0.28), // Dhuhr
      Offset(w * 0.50, h * 0.16), // Asr
      Offset(w * 0.28, h * 0.28), // Maghrib
      Offset(25, h * 0.92), // Isha
    ];

    final List<Color> colors = const [
      Color(0xFFF0C9A0),
      Color(0xFFF2DEA3),
      Color(0xFFEB9457),
      Color(0xFFC9502C),
      Color(0xFF331209),
    ];

    for (int i = 0; i < nodes.length; i++) {
      final isNext = i == activeIndex;

      if (isNext) {
        // Pulsing Ring
        final pulseRadius = 13.0 + (pulseValue * 8.0);
        final pulseOpacity = (1.0 - pulseValue).clamp(0.0, 0.6);

        final pulsePaint = Paint()
          ..color = const Color(0xFFC9502C).withValues(alpha: pulseOpacity)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0;

        canvas.drawCircle(nodes[i], pulseRadius, pulsePaint);

        // Core Glowing Node
        final activePaint = Paint()..color = const Color(0xFFC9502C);
        final whiteBorder = Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5;

        canvas.drawCircle(nodes[i], 10.0, activePaint);
        canvas.drawCircle(nodes[i], 10.0, whiteBorder);
      } else {
        // Normal Node
        final nodePaint = Paint()..color = colors[i];
        final borderPaint = Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0;

        canvas.drawCircle(nodes[i], 6.0, nodePaint);
        canvas.drawCircle(nodes[i], 6.0, borderPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant PrayerArcPainter oldDelegate) =>
      oldDelegate.activeIndex != activeIndex || oldDelegate.pulseValue != pulseValue;
}

/// 2. Prayer Header Card: Signature Sun Arc + Overlapping Info Card + Mini Strip
class HomePrayerHeaderCard extends StatefulWidget {
  const HomePrayerHeaderCard({super.key});

  @override
  State<HomePrayerHeaderCard> createState() => _HomePrayerHeaderCardState();
}

class _HomePrayerHeaderCardState extends State<HomePrayerHeaderCard>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  late AnimationController _pulseController;
  late DateTime _now;

  double _lat = 30.0444; // Cairo
  double _lng = 31.2357;
  int _methodId = 5;
  String _locationName = 'القاهرة، مصر';

  List<Map<String, dynamic>> _prayers = [
    {'name': 'الفجر', 'time': '04:49', 'displayTime': '٠٤:٤٩ ص', 'hour': 4, 'minute': 49},
    {'name': 'الظهر', 'time': '12:59', 'displayTime': '١٢:٥٩ م', 'hour': 12, 'minute': 59},
    {'name': 'العصر', 'time': '16:36', 'displayTime': '٠٤:٣٦ م', 'hour': 16, 'minute': 36},
    {'name': 'المغرب', 'time': '19:30', 'displayTime': '٠٧:٣٠ م', 'hour': 19, 'minute': 30},
    {'name': 'العشاء', 'time': '20:59', 'displayTime': '٠٨:٥٩ م', 'hour': 20, 'minute': 59},
  ];

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {
          _now = DateTime.now();
        });
      }
    });

    _fetchGPSLocationAndPrayerTimes();
  }

  @override
  void dispose() {
    _timer.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  int _getNextPrayerIndex() {
    for (int i = 0; i < _prayers.length; i++) {
      final pTime = DateTime(
        _now.year,
        _now.month,
        _now.day,
        (_prayers[i]['hour'] as int?) ?? 0,
        (_prayers[i]['minute'] as int?) ?? 0,
      );
      if (_now.isBefore(pTime)) {
        return i;
      }
    }
    return 0; // After Isha, next is Fajr
  }

  Future<void> _fetchGPSLocationAndPrayerTimes() async {
    try {
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.medium),
      ).timeout(const Duration(seconds: 4));
      _fetchPrayerTimesByCoordinates(
        latitude: pos.latitude,
        longitude: pos.longitude,
        methodId: _methodId,
        locationLabel: 'موقعي الحالي',
      );
    } catch (_) {
      _fetchPrayerTimesByCoordinates(
        latitude: _lat,
        longitude: _lng,
        methodId: _methodId,
        locationLabel: _locationName,
      );
    }
  }

  Future<void> _fetchPrayerTimesByCoordinates({
    required double latitude,
    required double longitude,
    required int methodId,
    required String locationLabel,
  }) async {
    try {
      final url = Uri.parse(
        'https://api.aladhan.com/v1/timings?latitude=$latitude&longitude=$longitude&method=$methodId',
      );
      final response = await http.get(url).timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];
        List<Map<String, dynamic>> parsed = [
          _parseItem('الفجر', timings['Fajr']),
          _parseItem('الظهر', timings['Dhuhr']),
          _parseItem('العصر', timings['Asr']),
          _parseItem('المغرب', timings['Maghrib']),
          _parseItem('العشاء', timings['Isha']),
        ];

        if (mounted) {
          setState(() {
            _prayers = parsed;
            _lat = latitude;
            _lng = longitude;
            _methodId = methodId;
            _locationName = locationLabel;
          });
        }
      }
    } catch (_) {}
  }

  Map<String, dynamic> _parseItem(String name, String? rawTime) {
    if (rawTime == null) {
      return {'name': name, 'time': '12:00', 'displayTime': '١٢:٠٠ م', 'hour': 12, 'minute': 0};
    }
    final clean = rawTime.split(' ').first;
    final parts = clean.split(':');
    final h = int.tryParse(parts[0]) ?? 12;
    final m = int.tryParse(parts[1]) ?? 0;
    final isPm = h >= 12;
    final displayH = h % 12 == 0 ? 12 : h % 12;
    final period = isPm ? 'م' : 'ص';
    final formattedH = displayH.toString().padLeft(2, '0');
    final formattedM = m.toString().padLeft(2, '0');
    final displayTime = toArabicNumbers('$formattedH:$formattedM $period');

    return {
      'name': name,
      'time': clean,
      'displayTime': displayTime,
      'hour': h,
      'minute': m,
    };
  }

  String _getTimeOfDayBackgroundImage(int nextPrayerIdx) {
    switch (nextPrayerIdx) {
      case 1: // Next is Dhuhr -> Current period: Fajr to Dhuhr
        return 'assets/images/fajr_to_dhuhr_banner.jpg';
      case 2: // Next is Asr -> Current period: Dhuhr to Asr
        return 'assets/images/dhuhr_to_asr_banner.jpg';
      case 3: // Next is Maghrib -> Current period: Asr to Maghrib
        return 'assets/images/adhkar_dusk_banner.jpg';
      case 4: // Next is Isha -> Current period: Maghrib to Isha
      case 0: // Next is Fajr -> Current period: Isha to Fajr
      default:
        return 'assets/images/maghrib_to_fajr_banner.jpg';
    }
  }

  Alignment _getImageAlignment(String imagePath) {
    if (imagePath.contains('fajr_to_dhuhr')) {
      return const Alignment(0, -0.4); // Center Robin bird & morning sky
    } else if (imagePath.contains('dhuhr_to_asr')) {
      return const Alignment(0, 0.45); // Center desert dunes, pyramids & traveler
    } else if (imagePath.contains('maghrib_to_fajr')) {
      return const Alignment(0, 0.1); // Center full moon, flying birds & purple forest lake
    }
    return Alignment.center;
  }

  @override
  Widget build(BuildContext context) {
    final nextIdx = _getNextPrayerIndex();
    final nextPrayer = _prayers[nextIdx];
    final String nextName = nextPrayer['name'] ?? 'المغرب';
    final String nextTime = nextPrayer['displayTime'] ?? '٠٧:٣٠ م';
    final String activeBgImage = _getTimeOfDayBackgroundImage(nextIdx);
    final Alignment imgAlignment = _getImageAlignment(activeBgImage);

    DateTime pTime = DateTime(
      _now.year,
      _now.month,
      _now.day,
      (nextPrayer['hour'] as int?) ?? 12,
      (nextPrayer['minute'] as int?) ?? 0,
    );
    if (pTime.isBefore(_now)) {
      pTime = pTime.add(const Duration(days: 1));
    }
    final diff = pTime.difference(_now);
    final hours = diff.inHours;
    final mins = diff.inMinutes.remainder(60);
    final secs = diff.inSeconds.remainder(60);
    final countdownStr = toArabicNumbers(
      'متبقي ${hours.toString().padLeft(2, '0')} س و ${mins.toString().padLeft(2, '0')} د و ${secs.toString().padLeft(2, '0')} ث على الأذان',
    );

    return Column(
      children: [
        // 1. Main Prayer Info Card with Dynamic Alignment, Extra Height & Vivid Image Clarity
        Container(
          height: 255,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Smooth Animated Image Switcher with Custom Picture Alignment
              Positioned.fill(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 1200),
                  switchInCurve: Curves.easeInOut,
                  switchOutCurve: Curves.easeInOut,
                  child: Image.asset(
                    activeBgImage,
                    key: ValueKey<String>(activeBgImage),
                    alignment: imgAlignment,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              ),

              // Ultra-Light Gradient Overlay for Vivid Image Brilliance and White Text Reading
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withValues(alpha: 0.35),
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.50),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),

              // Card Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Tag Badge (Centered)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Color(0xFFC9502C),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'الصلاة القادمة',
                            style: TextStyle(
                              fontFamily: AppFonts.sans,
                              fontSize: 11,
                              fontWeight: AppFonts.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Prayer Name & Crisp White Time
                    Column(
                      children: [
                        Text(
                          'صلاة $nextName',
                          style: const TextStyle(
                            fontFamily: AppFonts.serifText,
                            fontSize: 20,
                            fontWeight: AppFonts.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(color: Colors.black, blurRadius: 10, offset: Offset(0, 2)),
                            ],
                          ),
                        ),

                        // Crisp White Prayer Time (No Yellow!)
                        Text(
                          nextTime,
                          style: const TextStyle(
                            fontFamily: AppFonts.serifText,
                            fontSize: 46,
                            fontWeight: AppFonts.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(color: Colors.black, blurRadius: 14, offset: Offset(0, 3)),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Bottom Row: Countdown Pill & Location
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.access_time_rounded,
                                size: 12,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                countdownStr,
                                style: const TextStyle(
                                  fontFamily: AppFonts.sans,
                                  fontSize: 11,
                                  fontWeight: AppFonts.medium,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 5),

                        // Location Line
                        InkWell(
                          onTap: _openLocationPicker,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 12,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _locationName,
                                style: const TextStyle(
                                  fontFamily: AppFonts.sans,
                                  fontSize: 11,
                                  fontWeight: AppFonts.bold,
                                  color: Colors.white,
                                  shadows: [
                                    Shadow(color: Colors.black, blurRadius: 6),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

          // 3. Prayer Strip Mini Pills (RTL: Fajr Right -> Isha Left)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: List.generate(_prayers.length, (i) {
              final index = i; // 0 = Fajr (Right in RTL), 1 = Dhuhr, 2 = Asr, 3 = Maghrib, 4 = Isha (Left in RTL)
              final bool isActive = index == nextIdx;
              final item = _prayers[index];

              return Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 4),
                  decoration: BoxDecoration(
                    gradient: isActive
                        ? const LinearGradient(
                            colors: [Color(0xFF5C2116), Color(0xFFC9502C)],
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                          )
                        : null,
                    color: isActive ? null : const Color(0xFFF1E6CF),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isActive ? const Color(0xFF5C2116) : const Color(0x1F3D2A1C),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        item['name'] ?? '',
                        style: TextStyle(
                          fontFamily: AppFonts.sans,
                          fontSize: 10,
                          fontWeight: isActive ? AppFonts.bold : AppFonts.medium,
                          color: isActive ? const Color(0xFFF2DEA3) : const Color(0xFF93816D),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item['displayTime'] ?? '',
                        style: TextStyle(
                          fontFamily: AppFonts.serifText,
                          fontSize: 12,
                          fontWeight: AppFonts.bold,
                          color: isActive ? Colors.white : const Color(0xFF3D2A1C),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  void _openLocationPicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => LocationAndMethodPickerSheet(
        currentLocationName: _locationName,
        currentMethodId: _methodId,
        onGPSSelect: _fetchGPSLocationAndPrayerTimes,
        onSelect: (lat, lng, methodId, locationName, methodName) {
          _fetchPrayerTimesByCoordinates(
            latitude: lat,
            longitude: lng,
            methodId: methodId,
            locationLabel: locationName,
          );
        },
      ),
    );
  }
}

/// 1. Sunrise Scene Painter (أذكار الصباح)
class AdhkarDawnPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Glowing Sun
    final sunCenter = Offset(w * 0.5, h * 0.7);
    final sunGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white,
          const Color(0xFFF2DEA3),
          const Color(0xFFF2DEA3).withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: sunCenter, radius: 60));

    canvas.drawCircle(sunCenter, 60, sunGlow);

    // Sun Rays
    final rayPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.25)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 8; i++) {
      final angle = (i * 22.5 - 90) * 3.14159 / 180;
      final dx = sunCenter.dx + 45 * cos(angle);
      final dy = sunCenter.dy + 45 * sin(angle);
      canvas.drawLine(sunCenter, Offset(dx, dy), rayPaint);
    }

    // Rolling Hills
    final hillPaint1 = Paint()..color = const Color(0xFF5C2116).withValues(alpha: 0.55);
    final hillPath1 = Path()
      ..moveTo(0, h)
      ..quadraticBezierTo(w * 0.25, h * 0.6, w * 0.5, h * 0.75)
      ..quadraticBezierTo(w * 0.75, h * 0.9, w, h * 0.8)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(hillPath1, hillPaint1);

    final hillPaint2 = Paint()..color = const Color(0xFF331209).withValues(alpha: 0.7);
    final hillPath2 = Path()
      ..moveTo(0, h)
      ..quadraticBezierTo(w * 0.3, h * 0.8, w * 0.6, h * 0.85)
      ..quadraticBezierTo(w * 0.85, h * 0.7, w, h * 0.85)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(hillPath2, hillPaint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 2. Crescent & Minaret Night Scene Painter (أذكار المساء)
class AdhkarDuskPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Glowing Crescent Moon
    final moonCenter = Offset(w * 0.65, h * 0.35);
    final moonPaint = Paint()..color = const Color(0xFFF2DEA3);
    final moonCut = Paint()..color = const Color(0xFF331209);

    canvas.drawCircle(moonCenter, 16, moonPaint);
    canvas.drawCircle(Offset(moonCenter.dx + 6, moonCenter.dy - 4), 14, moonCut);

    // Stars
    final starPaint = Paint()..color = Colors.white.withValues(alpha: 0.8);
    final List<Offset> stars = [
      Offset(w * 0.2, h * 0.25),
      Offset(w * 0.35, h * 0.15),
      Offset(w * 0.15, h * 0.4),
      Offset(w * 0.45, h * 0.3),
      Offset(w * 0.8, h * 0.2),
      Offset(w * 0.9, h * 0.4),
    ];
    for (var s in stars) {
      canvas.drawCircle(s, 1.5, starPaint);
    }

    // Minaret Silhouette
    final minaretPaint = Paint()..color = const Color(0xFF1F0A05).withValues(alpha: 0.85);
    final mPath = Path()
      ..moveTo(w * 0.45, h)
      ..lineTo(w * 0.45, h * 0.65)
      ..lineTo(w * 0.48, h * 0.65)
      ..lineTo(w * 0.48, h * 0.4)
      ..lineTo(w * 0.465, h * 0.35)
      ..lineTo(w * 0.45, h * 0.4)
      ..lineTo(w * 0.45, h * 0.65)
      ..lineTo(w * 0.42, h * 0.65)
      ..lineTo(w * 0.42, h)
      ..close();
    canvas.drawPath(mPath, minaretPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 3. SMART BOARD Widget ("لوحتك اليوم" - Matching Exact Mockup Specification)
class HomeSmartBoardCard extends StatefulWidget {
  const HomeSmartBoardCard({super.key});

  @override
  State<HomeSmartBoardCard> createState() => _HomeSmartBoardCardState();
}

class _HomeSmartBoardCardState extends State<HomeSmartBoardCard> {
  int _boardIndex = 0; // Default to "أذكار المساء"

  static final List<Map<String, String>> _ayahsPool = const [
    {
      'text': '﴿لَا يُكَلِّفُ اللَّهُ نَفْسًا إِلَّا وُسْعَهَا﴾',
      'tafsir': 'تفسيرها: ربنا مايحمّلكيش فوق طاقتك — راحة نفسية'
    },
    {
      'text': '﴿وَبَشِّرِ الصَّابِرِينَ﴾',
      'tafsir': 'تفسيرها: الصبر نهايته بشارة من ربنا'
    },
    {
      'text': '﴿إِنَّ مَعَ الْعُسْرِ يُسْرًا﴾',
      'tafsir': 'تفسيرها: بعد كل ضيقة فيه فرَج جاي'
    },
    {
      'text': '﴿فَاذْكُرُونِي أَذْكُرْكُمْ﴾',
      'tafsir': 'تفسيرها: لما تفتكري ربنا في يومك، هو فاكرك برضه'
    },
    {
      'text': '﴿وَهُوَ مَعَكُمْ أَيْنَ مَا كُنتُمْ﴾',
      'tafsir': 'تفسيرها: مهما حسّيتي بالوحدة، ربنا معاكي'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final todayAyah = _ayahsPool[DateTime.now().day % _ayahsPool.length];

    final List<Map<String, dynamic>> boardStates = [
      {
        'title': 'أذكار المساء',
        'sub': 'قبل صلاة المغرب • ٠٧:٣٦ م',
        'badge': '✔ ١٠٠ %',
        'image': 'assets/images/maghrib_to_fajr_banner.jpg',
        'route': AppPages.duas,
      },
      {
        'title': 'أذكار الصباح',
        'sub': 'بعد صلاة الفجر • ٠٥:١٥ ص',
        'badge': 'ابدأي الآن',
        'image': 'assets/images/fajr_to_dhuhr_banner.jpg',
        'route': AppPages.duas,
      },
      {
        'title': 'المسبحة الإلكترونية',
        'sub': 'سبحان الله وبحمده • ٣٣ مرة',
        'badge': 'تسبيح',
        'image': 'assets/images/dhuhr_to_asr_banner.jpg',
        'route': AppPages.sebha,
      },
      {
        'title': 'آية اليوم',
        'sub': todayAyah['text']!,
        'badge': 'تدبّر',
        'image': 'assets/images/adhkar_dusk_banner.jpg',
        'route': AppPages.quran,
      },
    ];

    final s = boardStates[_boardIndex];
    final String bgImage = s['image'] as String;

    return Column(
      children: [
        // Section Header: Title "لوحتك اليوم"
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'لوحتك اليوم',
              style: TextStyle(
                fontFamily: AppFonts.sans,
                fontSize: 16,
                fontWeight: AppFonts.bold,
                color: Color(0xFF3D2A1C),
              ),
            ),
            Row(
              children: List.generate(boardStates.length, (i) {
                final bool isSelected = i == _boardIndex;
                return InkWell(
                  onTap: () {
                    setState(() {
                      _boardIndex = i;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: isSelected ? 16 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFC9502C) : const Color(0x333D2A1C),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Single Dynamic Full-Bleed Image Card Container (Matching Mockup)
        InkWell(
          onTap: () => context.push(s['route'] as String),
          borderRadius: BorderRadius.circular(22),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: Container(
              key: ValueKey<int>(_boardIndex),
              height: 185,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Full-Bleed Background Image Artwork
                  Positioned.fill(
                    child: Image.asset(
                      bgImage,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Dark Bottom Gradient Vignette Overlay for Text Legibility
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withValues(alpha: 0.2),
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.82),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),

                  // Left Arrow Navigation Button (<)
                  Positioned(
                    left: 12,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _boardIndex = (_boardIndex - 1 + boardStates.length) % boardStates.length;
                          });
                        },
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.35),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white24),
                          ),
                          child: const Icon(
                            Icons.chevron_left_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Right Arrow Navigation Button (>)
                  Positioned(
                    right: 12,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _boardIndex = (_boardIndex + 1) % boardStates.length;
                          });
                        },
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.35),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white24),
                          ),
                          child: const Icon(
                            Icons.chevron_right_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Bottom Info Row: Title + Subtitle on Right, Pill Badge on Left
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 16,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Title & Subtitle Info (Right aligned in RTL)
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                s['title'] as String,
                                style: const TextStyle(
                                  fontFamily: AppFonts.serifText,
                                  fontSize: 20,
                                  fontWeight: AppFonts.bold,
                                  color: Colors.white,
                                  shadows: [
                                    Shadow(color: Colors.black, blurRadius: 8, offset: Offset(0, 2)),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                s['sub'] as String,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: AppFonts.sans,
                                  fontSize: 11.5,
                                  fontWeight: AppFonts.medium,
                                  color: Colors.white.withValues(alpha: 0.9),
                                  shadows: const [
                                    Shadow(color: Colors.black54, blurRadius: 4),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Pill Badge (Left in RTL, matching mockup ✔ 100%)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Text(
                            s['badge'] as String,
                            style: const TextStyle(
                              fontFamily: AppFonts.sans,
                              fontSize: 12,
                              fontWeight: AppFonts.bold,
                              color: Color(0xFF331209),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// 4. App Features Grid (Matching Exact HTML Specification)
class HomeGridFeatures extends StatelessWidget {
  const HomeGridFeatures({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> features = [
      {
        'title': 'أسماء الله الحسنى',
        'icon': Icons.auto_awesome_rounded,
        'route': AppPages.allahNames,
      },
      {
        'title': 'الأدعية والأذكار',
        'icon': Icons.volunteer_activism_rounded,
        'route': AppPages.duas,
      },
      {
        'title': 'القرآن الكريم',
        'icon': Icons.menu_book_rounded,
        'route': AppPages.quran,
      },
      {
        'title': 'الشهور الهجرية',
        'icon': Icons.calendar_month_rounded,
        'route': AppPages.islamicMonths,
      },
      {
        'title': 'الأحداث الإسلامية',
        'icon': Icons.event_note_rounded,
        'route': AppPages.islamicEvents,
      },
      {
        'title': 'المسبحة الإلكترونية',
        'icon': Icons.fingerprint_rounded,
        'route': AppPages.sebha,
      },
    ];

    return Column(
      children: [
        // Section Head
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'أدوات ومميزات التطبيق',
              style: TextStyle(
                fontFamily: AppFonts.sans,
                fontSize: 16,
                fontWeight: AppFonts.bold,
                color: Color(0xFF3D2A1C),
              ),
            ),
            InkWell(
              onTap: () {},
              child: const Text(
                'عرض الكل ‹',
                style: TextStyle(
                  fontFamily: AppFonts.sans,
                  fontSize: 12,
                  fontWeight: AppFonts.medium,
                  color: Color(0xFF93816D),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.92,
            crossAxisSpacing: 10,
            mainAxisSpacing: 12,
          ),
          itemCount: features.length,
          itemBuilder: (context, index) {
            final item = features[index];
            return InkWell(
              onTap: () => context.push(item['route'] as String),
              borderRadius: BorderRadius.circular(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF5C2116), Color(0xFFC9502C)],
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF5C2116).withValues(alpha: 0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Icon(
                      item['icon'] as IconData,
                      size: 20,
                      color: const Color(0xFFF2DEA3),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['title'] as String,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppFonts.sans,
                      fontSize: 11.5,
                      fontWeight: AppFonts.bold,
                      color: Color(0xFF3D2A1C),
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

/// 5. Bottom Navigation Bar Widget (Matching Exact HTML Specification)
class HomeBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int index) onItemTapped;

  const HomeBottomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {'icon': Icons.home_rounded, 'label': 'الرئيسية'},
      {'icon': Icons.volunteer_activism_rounded, 'label': 'الأذكار'},
      {'icon': Icons.menu_book_rounded, 'label': 'القرآن'},
      {'icon': Icons.grid_view_rounded, 'label': 'المزيد'},
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFFAF4E6),
        border: Border(
          top: BorderSide(color: Color(0x1F3D2A1C), width: 1.0),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final bool isSelected = selectedIndex == index;
              final item = items[index];

              return InkWell(
                onTap: () => onItemTapped(index),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item['icon'] as IconData,
                      color: isSelected
                          ? const Color(0xFFC9502C)
                          : const Color(0xFF93816D),
                      size: 20,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontFamily: AppFonts.sans,
                        fontSize: 11,
                        fontWeight: isSelected ? AppFonts.bold : AppFonts.medium,
                        color: isSelected
                            ? const Color(0xFFC9502C)
                            : const Color(0xFF93816D),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

/// Bottom Sheet for Location & Prayer Calculation Method Selector
class LocationAndMethodPickerSheet extends StatefulWidget {
  final String currentLocationName;
  final int currentMethodId;
  final Function(double lat, double lng, int methodId, String locationName, String methodName) onSelect;
  final VoidCallback onGPSSelect;

  const LocationAndMethodPickerSheet({
    super.key,
    required this.currentLocationName,
    required this.currentMethodId,
    required this.onSelect,
    required this.onGPSSelect,
  });

  @override
  State<LocationAndMethodPickerSheet> createState() => _LocationAndMethodPickerSheetState();
}

class _LocationAndMethodPickerSheetState extends State<LocationAndMethodPickerSheet> {
  String _searchQuery = '';

  final List<Map<String, dynamic>> _cities = const [
    {'name': 'القاهرة، مصر', 'lat': 30.0444, 'lng': 31.2357, 'method': 5, 'methodName': 'الهيئة المصرية العامة للمساحة'},
    {'name': 'الإسكندرية، مصر', 'lat': 31.2001, 'lng': 29.9187, 'method': 5, 'methodName': 'الهيئة المصرية العامة للمساحة'},
    {'name': 'مكة المكرمة، السعودية', 'lat': 21.3891, 'lng': 39.8579, 'method': 4, 'methodName': 'جامعة أم القرى بمكة'},
    {'name': 'المدينة المنورة، السعودية', 'lat': 24.5247, 'lng': 39.5692, 'method': 4, 'methodName': 'جامعة أم القرى بمكة'},
    {'name': 'الرياض، السعودية', 'lat': 24.7136, 'lng': 46.6753, 'method': 4, 'methodName': 'جامعة أم القرى بمكة'},
    {'name': 'دبي، الإمارات العربية', 'lat': 25.2048, 'lng': 55.2708, 'method': 16, 'methodName': 'إمارة دبي'},
    {'name': 'أبو ظبي، الإمارات العربية', 'lat': 24.4539, 'lng': 54.3773, 'method': 16, 'methodName': 'إمارة دبي'},
    {'name': 'القدس الشريف، فلسطين', 'lat': 31.7683, 'lng': 35.2137, 'method': 22, 'methodName': 'وزارة الأوقاف الفلسطينية'},
    {'name': 'عمان، الأردن', 'lat': 31.9539, 'lng': 35.9106, 'method': 21, 'methodName': 'وزارة الأوقاف الأردنية'},
    {'name': 'دمشق، سوريا', 'lat': 33.5138, 'lng': 36.2765, 'method': 3, 'methodName': 'رابطة العالم الإسلامي'},
    {'name': 'بغداد، العراق', 'lat': 33.3152, 'lng': 44.3661, 'method': 3, 'methodName': 'رابطة العالم الإسلامي'},
    {'name': 'إسطنبول، تركيا', 'lat': 41.0082, 'lng': 28.9784, 'method': 13, 'methodName': 'رئاسة الشؤون الدينية التركية'},
    {'name': 'الكويت العاصمة، الكويت', 'lat': 29.3759, 'lng': 47.9774, 'method': 9, 'methodName': 'دولة الكويت'},
    {'name': 'الدوحة، قطر', 'lat': 25.2854, 'lng': 51.5310, 'method': 10, 'methodName': 'دولة قطر'},
    {'name': 'الدار البيضاء، المغرب', 'lat': 33.5731, 'lng': -7.5898, 'method': 20, 'methodName': 'وزارة الأوقاف المغربية'},
    {'name': 'الجزائر العاصمة، الجزائر', 'lat': 36.7538, 'lng': 3.0588, 'method': 18, 'methodName': 'وزارة الشؤون الدينية بالجزائر'},
    {'name': 'تونس العاصمة، تونس', 'lat': 36.8065, 'lng': 10.1815, 'method': 19, 'methodName': 'وزارة الشؤون الدينية بتونس'},
    {'name': 'مسقط، عمان', 'lat': 23.5880, 'lng': 58.3829, 'method': 3, 'methodName': 'رابطة العالم الإسلامي'},
    {'name': 'المنامة، البحرين', 'lat': 26.2285, 'lng': 50.5860, 'method': 3, 'methodName': 'رابطة العالم الإسلامي'},
    {'name': 'لندن، المملكة المتحدة', 'lat': 51.5074, 'lng': -0.1278, 'method': 3, 'methodName': 'رابطة العالم الإسلامي'},
    {'name': 'نيويورك، الولايات المتحدة', 'lat': 40.7128, 'lng': -74.0060, 'method': 2, 'methodName': 'ISNA (شمال أمريكا)'},
    {'name': 'Mountain View, United States', 'lat': 37.3861, 'lng': -122.0839, 'method': 2, 'methodName': 'ISNA (شمال أمريكا)'},
  ];

  @override
  Widget build(BuildContext context) {
    final filteredCities = _cities.where((c) {
      final name = c['name'].toString().toLowerCase();
      return name.contains(_searchQuery.toLowerCase());
    }).toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.78,
      decoration: const BoxDecoration(
        color: Color(0xFFFAF4E6),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 44,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'تغيير الموقع وطريقة الحساب',
            style: TextStyle(
              fontFamily: AppFonts.sans,
              fontSize: 16,
              fontWeight: AppFonts.bold,
              color: Color(0xFF3D2A1C),
            ),
          ),
          const SizedBox(height: 14),

          // GPS Auto Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
                widget.onGPSSelect();
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFC9502C).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFC9502C), width: 1.2),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.my_location_rounded,
                      color: Color(0xFFC9502C),
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'تحديد موقعي تلقائياً عبر (GPS)',
                      style: TextStyle(
                        fontFamily: AppFonts.sans,
                        fontSize: 13,
                        fontWeight: AppFonts.bold,
                        color: Color(0xFFC9502C),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Search Field
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: 'ابحث عن مدينتك...',
                hintStyle: const TextStyle(
                  fontFamily: AppFonts.sans,
                  fontSize: 13,
                  color: Color(0xFF93816D),
                ),
                prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF5C2116)),
                filled: true,
                fillColor: const Color(0xFFF1E6CF),
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // City List
          Expanded(
            child: ListView.builder(
              itemCount: filteredCities.length,
              itemBuilder: (context, index) {
                final city = filteredCities[index];
                final isCurrent = city['name'] == widget.currentLocationName;

                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
                  title: Text(
                    city['name'] as String,
                    style: TextStyle(
                      fontFamily: AppFonts.sans,
                      fontSize: 13.5,
                      fontWeight: isCurrent ? AppFonts.bold : AppFonts.medium,
                      color: isCurrent ? const Color(0xFFC9502C) : const Color(0xFF3D2A1C),
                    ),
                  ),
                  subtitle: Text(
                    city['methodName'] as String,
                    style: const TextStyle(
                      fontFamily: AppFonts.sans,
                      fontSize: 11,
                      color: Color(0xFF93816D),
                    ),
                  ),
                  trailing: isCurrent
                      ? const Icon(Icons.check_circle_rounded, color: Color(0xFFC9502C))
                      : null,
                  onTap: () {
                    Navigator.pop(context);
                    widget.onSelect(
                      city['lat'] as double,
                      city['lng'] as double,
                      city['method'] as int,
                      city['name'] as String,
                      city['methodName'] as String,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
