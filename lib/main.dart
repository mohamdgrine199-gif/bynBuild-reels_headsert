import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const ReelsRemoteApp());

class ReelsRemoteApp extends StatelessWidget {
  const ReelsRemoteApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'تحكم Reels بالسماعة',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFE1306C),
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: const Color(0xFF101014),
        ),
        home: const HomePage(),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const channel = MethodChannel('reels_remote/accessibility');

  Future<void> _openSettings() async {
    try {
      await channel.invokeMethod('openAccessibilitySettings');
    } on PlatformException {
      // The user can still open Accessibility manually in Android Settings.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تحكم Reels بالسماعة')),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(22),
            children: [
              const SizedBox(height: 18),
              const Icon(Icons.headphones_rounded, size: 82,
                  color: Color(0xFFE1306C)),
              const SizedBox(height: 18),
              const Text('تحكّم في الفيديوهات بأزرار السماعة',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text(
                'ارفع الصوت من زر السماعة للانتقال إلى Reel التالي، '
                'واخفض الصوت للرجوع إلى Reel السابق، دون لمس الهاتف.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.6, color: Colors.white70),
              ),
              const SizedBox(height: 28),
              Card(
                color: const Color(0xFF202027),
                child: const Padding(
                  padding: EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('طريقة الاستعمال', style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 14),
                      _Instruction(icon: Icons.volume_up, title: 'زر رفع الصوت',
                          detail: 'يمرّر إلى الفيديو التالي ⬆️'),
                      SizedBox(height: 12),
                      _Instruction(icon: Icons.volume_down, title: 'زر خفض الصوت',
                          detail: 'يرجع إلى الفيديو السابق ⬇️'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: _openSettings,
                icon: const Icon(Icons.settings_accessibility),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('تفعيل خدمة التحكم'),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'بعد الضغط: افتح خدمة «Reels Headset Remote» من إعدادات '
                'إمكانية الوصول وفعّلها. ارجع إلى Instagram وافتح Reels. '
                'قد تختلف الاستجابة حسب نوع السماعة والهاتف.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60, height: 1.6, fontSize: 13),
              ),
              const SizedBox(height: 16),
              const Text(
                'ملاحظة: عند تفعيل الخدمة، يتم استخدام زري الصوت للتنقل '
                'بدلاً من تغيير مستوى الصوت أثناء عمل الخدمة.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.orangeAccent, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Instruction extends StatelessWidget {
  const _Instruction({required this.icon, required this.title, required this.detail});
  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) => Row(children: [
        Icon(icon, size: 30, color: const Color(0xFFE1306C)),
        const SizedBox(width: 13),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(detail, style: const TextStyle(color: Colors.white70)),
          ],
        )),
      ]);
}
