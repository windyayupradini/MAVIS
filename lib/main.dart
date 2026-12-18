import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'classifier.dart';
import 'conditions.dart';
import 'storage.dart';

const forest = Color(0xFF205139);
const deep = Color(0xFF102E22);
const sage = Color(0xFFE4EDE1);
const paper = Color(0xFFF6F8F2);
const ink = Color(0xFF20382B);
const muted = Color(0xFF617166);
const gold = Color(0xFFF4D17A);
const brandGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF102E22), Color(0xFF205139), Color(0xFF43805B)],
  stops: [0, .55, 1],
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'MAVIS',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: forest, surface: paper),
      scaffoldBackgroundColor: paper,
      appBarTheme: const AppBarTheme(
        backgroundColor: paper,
        foregroundColor: deep,
        elevation: 0,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 31,
          fontWeight: FontWeight.w800,
          color: deep,
          height: 1.12,
        ),
        headlineSmall: TextStyle(
          fontSize: 23,
          fontWeight: FontWeight.w800,
          color: deep,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
        bodyMedium: TextStyle(fontSize: 14, height: 1.5, color: ink),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: forest,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: forest,
          minimumSize: const Size(0, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          side: const BorderSide(color: forest),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFD4DED2)),
        ),
      ),
    ),
    home: const SplashScreen(),
  );
}

void notify(BuildContext context, String text) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
void openScreen(BuildContext context, Widget screen) =>
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
String pct(double value) =>
    '${(value * 100).toStringAsFixed(2).replaceAll('.', ',')}%';
String dateText(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} • ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 88, this.onDark = false});
  final double size;
  final bool onDark;
  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: onDark ? null : brandGradient,
        color: onDark ? const Color(0x0DA7D4A1) : null,
        border: Border.all(color: const Color(0x55D9E7BB)),
      ),
      child: Padding(
        padding: EdgeInsets.all(size * .095),
        child: const CustomPaint(painter: MangoMarkPainter()),
      ),
    ),
  );
}

// Vektor asli MAVIS: siluet mangga asimetris, bukan aset gambar eksternal.
class MangoMarkPainter extends CustomPainter {
  const MangoMarkPainter();
  @override
  void paint(Canvas c, Size s) {
    c.save();
    c.scale(s.width / 160, s.height / 160);
    c.translate(2, 8);
    final fruit =
        Path()
          ..moveTo(51, 32)
          ..cubicTo(26, 23, 7, 43, 11, 73)
          ..cubicTo(15, 108, 42, 137, 77, 145)
          ..cubicTo(100, 150, 120, 137, 132, 120)
          ..cubicTo(113, 126, 107, 113, 109, 95)
          ..cubicTo(114, 66, 97, 36, 75, 31)
          ..cubicTo(65, 28, 59, 34, 51, 32)
          ..close();
    c.drawPath(
      fruit,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFBE19A), Color(0xFFF2BE48), Color(0xFFD9912F)],
        ).createShader(const Rect.fromLTWH(10, 30, 122, 118)),
    );
    Paint line(Color color, double width) =>
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..strokeCap = StrokeCap.round;
    c.drawPath(
      Path()
        ..moveTo(23, 59)
        ..cubicTo(19, 87, 40, 118, 61, 127),
      line(const Color(0x59FFF1B5), 2),
    );
    c.drawPath(
      Path()
        ..moveTo(52, 33)
        ..quadraticBezierTo(54, 18, 68, 10),
      line(const Color(0xFFC3A267), 3.5),
    );
    final right =
        Path()
          ..moveTo(60, 21)
          ..cubicTo(76, -6, 112, -8, 144, 6)
          ..cubicTo(117, 28, 89, 38, 60, 21)
          ..close();
    c.drawPath(
      right,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFAFCE82), Color(0xFF538D4B)],
        ).createShader(const Rect.fromLTWH(60, 0, 84, 36)),
    );
    c.drawPath(
      Path()
        ..moveTo(65, 22)
        ..quadraticBezierTo(101, 11, 134, 7),
      line(const Color(0xCCDAE8AE), 1.2),
    );
    c.drawPath(
      Path()
        ..moveTo(53, 25)
        ..cubicTo(30, 29, 13, 15, 7, 0)
        ..cubicTo(30, -1, 47, 8, 53, 25)
        ..close(),
      Paint()..color = const Color(0xFF82AC64),
    );
    c.drawPath(
      Path()
        ..moveTo(14, 5)
        ..quadraticBezierTo(36, 14, 50, 23),
      line(const Color(0xFFC4DBA2), 1),
    );
    c.restore();
  }

  @override
  bool shouldRepaint(covariant MangoMarkPainter oldDelegate) => false;
}

// Hanya dipasang pada halaman akar, bukan halaman hasil/kamera/galeri.
class ExitGuard extends StatefulWidget {
  const ExitGuard({super.key, required this.child});
  final Widget child;
  @override
  State<ExitGuard> createState() => _ExitGuardState();
}

class _ExitGuardState extends State<ExitGuard> {
  bool dialogOpen = false;
  Future<void> confirmExit() async {
    if (dialogOpen) {
      return;
    }
    dialogOpen = true;
    try {
      final exit = await showDialog<bool>(
        context: context,
        builder:
            (dialogContext) => AlertDialog(
              icon: const Icon(Icons.logout_rounded, color: forest, size: 30),
              title: const Text('Keluar dari MAVIS?'),
              content: const Text(
                'Apakah Anda yakin ingin keluar dari aplikasi MAVIS?',
                textAlign: TextAlign.center,
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: const Text('Batal'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext, true),
                  child: const Text('Keluar'),
                ),
              ],
            ),
      );
      if (exit == true && mounted) {
        await SystemNavigator.pop();
      }
    } finally {
      dialogOpen = false;
    }
  }

  @override
  Widget build(BuildContext context) => PopScope<Object?>(
    canPop: false,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop) {
        confirmExit();
      }
    },
    child: widget.child,
  );
}

class Panel extends StatelessWidget {
  const Panel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = Colors.white,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(19),
      border: Border.all(color: const Color(0xFFE2E8DE)),
    ),
    child: child,
  );
}

class LocalPhoto extends StatelessWidget {
  const LocalPhoto(
    this.path, {
    super.key,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });
  final String path;
  final BoxFit fit;
  final double? width, height;
  @override
  Widget build(BuildContext context) => Image.file(
    File(path),
    fit: fit,
    width: width,
    height: height,
    errorBuilder:
        (_, __, ___) => Container(
          width: width,
          height: height,
          color: sage,
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image_outlined, color: muted),
        ),
  );
}

class LeafPhoto extends StatelessWidget {
  const LeafPhoto(this.condition, {super.key, this.fit = BoxFit.cover});
  final LeafCondition condition;
  final BoxFit fit;
  @override
  Widget build(BuildContext context) => Image.asset(
    condition.image,
    fit: fit,
    errorBuilder:
        (_, __, ___) => const ColoredBox(
          color: sage,
          child: Center(child: Icon(Icons.eco_outlined, color: forest)),
        ),
  );
}

// Gambar 3.7 — splash screen. Profil tersimpan menentukan tujuan berikutnya.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String? error;
  @override
  void initState() {
    super.initState();
    start();
  }

  Future<void> start() async {
    setState(() => error = null);
    try {
      await Future.wait([
        Store.instance.init(),
        Future<void>.delayed(const Duration(milliseconds: 1500)),
      ]);
      final profile = await Store.instance.profile();
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder:
              (_) => ExitGuard(
                child:
                    profile == null
                        ? const IntroductionScreen()
                        : MainLayout(profile: profile),
              ),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => error = 'Penyimpanan lokal belum dapat dibuka. $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: deep,
    body: DecoratedBox(
      decoration: const BoxDecoration(gradient: brandGradient),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: -60,
            left: -140,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0x16C7E2B4)),
              ),
            ),
          ),
          Positioned(
            bottom: -90,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0x09ABC99B),
                border: Border.all(color: const Color(0x22C7E2B4)),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 1),
                          duration: const Duration(milliseconds: 650),
                          builder:
                              (context, opacity, child) =>
                                  Opacity(opacity: opacity, child: child),
                          child: const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              BrandMark(size: 160, onDark: true),
                              SizedBox(height: 32),
                              Text(
                                'MAVIS',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 43,
                                  letterSpacing: 7,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'MANGO VISION',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  letterSpacing: 3.5,
                                  color: gold,
                                ),
                              ),
                              SizedBox(height: 18),
                              SizedBox(
                                width: 42,
                                child: Divider(color: gold, thickness: 1.3),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Identifikasi Penyakit Daun Mangga',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFFDDE9DC),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (error == null) ...[
                    const SizedBox.square(
                      dimension: 19,
                      child: CircularProgressIndicator(
                        color: gold,
                        strokeWidth: 2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Memuat aplikasi...',
                      style: TextStyle(color: Color(0xFFD0DFD0), fontSize: 12),
                    ),
                  ] else ...[
                    Text(
                      error!,
                      style: const TextStyle(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    TextButton(
                      onPressed: start,
                      child: const Text(
                        'Coba lagi',
                        style: TextStyle(color: gold),
                      ),
                    ),
                  ],
                  const SizedBox(height: 30),
                  const Text(
                    'Versi 1.0.0',
                    style: TextStyle(
                      color: Color(0xFFBBD2BB),
                      fontSize: 11,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

// Gambar 3.8 — tiga slide pengenalan.
class IntroductionScreen extends StatefulWidget {
  const IntroductionScreen({super.key});
  @override
  State<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  final controller = PageController();
  int index = 0;
  static const slides = [
    (
      Icons.eco_outlined,
      'Kenali daun mangga',
      'Identifikasi delapan kondisi daun mangga menggunakan MobileNetV4, langsung dari ponsel.',
    ),
    (
      Icons.photo_camera_outlined,
      'Ambil atau unggah foto',
      'Gunakan kamera atau galeri untuk memasukkan satu foto daun yang jelas.',
    ),
    (
      Icons.history_rounded,
      'Pahami dan simpan hasil',
      'Lihat hasil prediksi, informasi kondisi daun, dan simpan riwayat identifikasi secara lokal.',
    ),
  ];
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                const Column(
                  children: [
                    BrandMark(size: 52),
                    SizedBox(height: 5),
                    Text(
                      'MAVIS',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                        color: deep,
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${index + 1} / 3',
                    style: const TextStyle(color: muted),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (i) => setState(() => index = i),
                children:
                    slides
                        .map(
                          (slide) => LayoutBuilder(
                            builder:
                                (context, c) => SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height:
                                            (c.maxHeight * .54)
                                                .clamp(150.0, 340.0)
                                                .toDouble(),
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFF4F7EC),
                                              Color(0xFFD1E3CF),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            28,
                                          ),
                                        ),
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Container(
                                              width: 150,
                                              height: 150,
                                              decoration: const BoxDecoration(
                                                color: Color(0xFFC8DBC4),
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            Icon(
                                              slide.$1,
                                              size: 94,
                                              color: forest,
                                            ),
                                            const Positioned(
                                              right: 25,
                                              top: 25,
                                              child: Icon(
                                                Icons.auto_awesome,
                                                color: forest,
                                                size: 23,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 25),
                                      Text(
                                        slide.$2,
                                        style:
                                            Theme.of(
                                              context,
                                            ).textTheme.headlineLarge,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        slide.$3,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: muted,
                                          height: 1.6,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                          ),
                        )
                        .toList(),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: index == i ? 28 : 8,
                  decoration: BoxDecoration(
                    color: index == i ? forest : const Color(0xFFCDD9CB),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: () {
                if (index < 2) {
                  controller.nextPage(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                  );
                } else {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => const ExitGuard(child: ProfileScreen()),
                    ),
                  );
                }
              },
              child: Text(index == 2 ? 'Lanjut ke profil' : 'Lanjut'),
            ),
          ],
        ),
      ),
    ),
  );
}

// Gambar 3.9 — profil lokal hanya pada penggunaan pertama.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final name = TextEditingController();
  final form = GlobalKey<FormState>();
  String? photo;
  bool busy = false;
  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  Future<void> pick() async {
    try {
      final file = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (file != null && mounted) {
        setState(() => photo = file.path);
      }
    } catch (e) {
      if (mounted) {
        notify(context, 'Foto profil tidak dapat dibuka. $e');
      }
    }
  }

  Future<void> save() async {
    if (!form.currentState!.validate() || busy) {
      return;
    }
    setState(() => busy = true);
    try {
      await Store.instance.saveProfile(name.text.trim(), photo);
      final p = await Store.instance.profile();
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => ExitGuard(child: MainLayout(profile: p!)),
        ),
        (_) => false,
      );
    } catch (e) {
      if (mounted) {
        notify(context, 'Profil gagal disimpan. $e');
      }
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Profil pengguna')),
    body: SafeArea(
      child: Form(
        key: form,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'Mari berkenalan',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Lengkapi profil sebelum mulai menggunakan MAVIS.',
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 30),
            Center(
              child: CircleAvatar(
                radius: 61,
                backgroundColor: sage,
                child:
                    photo == null
                        ? const Icon(
                          Icons.person_outline,
                          size: 58,
                          color: forest,
                        )
                        : ClipOval(
                          child: LocalPhoto(photo!, width: 122, height: 122),
                        ),
              ),
            ),
            Center(
              child: TextButton.icon(
                onPressed: busy ? null : pick,
                icon: const Icon(Icons.add_a_photo_outlined),
                label: const Text('Unggah foto profil'),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Nama pengguna',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: name,
              enabled: !busy,
              textCapitalization: TextCapitalization.words,
              maxLength: 60,
              decoration: const InputDecoration(
                hintText: 'Masukkan nama Anda',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator:
                  (v) =>
                      v == null || v.trim().isEmpty ? 'Nama wajib diisi' : null,
            ),
            const SizedBox(height: 30),
            FilledButton(
              onPressed: busy ? null : save,
              child: Text(busy ? 'Menyimpan…' : 'Simpan & Mulai'),
            ),
            const SizedBox(height: 14),
            const Text(
              'Profil dan riwayat hanya disimpan pada perangkat ini.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: muted),
            ),
          ],
        ),
      ),
    ),
  );
}

// Gambar 3.10, 3.14, 3.15 — navigasi utama.
class MainLayout extends StatefulWidget {
  const MainLayout({super.key, required this.profile});
  final Map<String, Object?> profile;
  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int tab = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: switch (tab) {
        0 => HomeScreen(profile: widget.profile),
        1 => const HistoryScreen(),
        _ => const GuideScreen(),
      },
    ),
    bottomNavigationBar: NavigationBar(
      backgroundColor: Colors.white,
      indicatorColor: sage,
      selectedIndex: tab,
      onDestinationSelected: (i) => setState(() => tab = i),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded, color: forest),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.history_rounded),
          selectedIcon: Icon(Icons.history_rounded, color: forest),
          label: 'History',
        ),
        NavigationDestination(
          icon: Icon(Icons.menu_book_outlined),
          selectedIcon: Icon(Icons.menu_book_rounded, color: forest),
          label: 'Guide',
        ),
      ],
    ),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.profile});
  final Map<String, Object?> profile;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
    children: [
      Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: sage,
            child:
                profile['foto_profil'] == null
                    ? const Icon(Icons.person, color: forest)
                    : ClipOval(
                      child: LocalPhoto(
                        profile['foto_profil'] as String,
                        width: 48,
                        height: 48,
                      ),
                    ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Selamat datang,',
                  style: TextStyle(color: muted, fontSize: 12),
                ),
                Text(
                  profile['nama'] as String,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => openScreen(context, const AboutScreen()),
            child: const Text('Baca info'),
          ),
        ],
      ),
      const SizedBox(height: 22),
      Container(
        padding: const EdgeInsets.all(21),
        decoration: BoxDecoration(
          gradient: brandGradient,
          borderRadius: BorderRadius.circular(23),
        ),
        child: const Column(
          children: [
            BrandMark(size: 86, onDark: true),
            SizedBox(height: 12),
            Text(
              'M A V I S  /  MANGO VISION',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: gold,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 9),
            Text(
              'Kenali kondisi daun mangga',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w800,
                height: 1.13,
              ),
            ),
            SizedBox(height: 9),
            Text(
              'Identifikasi citra secara langsung di perangkat.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFDDE9DC),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      Text('Mulai identifikasi', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: ActionTile(
              icon: Icons.photo_camera_outlined,
              title: 'Ambil Foto',
              subtitle: 'Kamera',
              color: forest,
              onTap:
                  () => openScreen(context, const IdentifyScreen(camera: true)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ActionTile(
              icon: Icons.photo_library_outlined,
              title: 'Upload Gambar',
              subtitle: 'Galeri',
              color: const Color(0xFF53734F),
              onTap:
                  () =>
                      openScreen(context, const IdentifyScreen(camera: false)),
            ),
          ),
        ],
      ),
      const SizedBox(height: 25),
      Row(
        children: [
          Expanded(
            child: Text(
              'Kondisi daun',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const Text('8 kelas', style: TextStyle(color: muted, fontSize: 12)),
        ],
      ),
      const SizedBox(height: 6),
      const Text(
        'Ketuk kartu untuk membaca informasi.',
        style: TextStyle(color: muted),
      ),
      const SizedBox(height: 12),
      ...conditions.map(
        (c) => Padding(
          padding: const EdgeInsets.only(bottom: 9),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () => openScreen(context, ConditionScreen(condition: c)),
              child: Padding(
                padding: const EdgeInsets.all(9),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        width: 64,
                        height: 56,
                        child: LeafPhoto(c),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            c.description,
                            style: const TextStyle(color: muted, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: forest),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

class ActionTile extends StatelessWidget {
  const ActionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });
  final IconData icon;
  final String title, subtitle;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(19),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(19),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFDDE6D9)),
          borderRadius: BorderRadius.circular(19),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: sage,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 27, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 15,
                color: deep,
              ),
            ),
            Text(subtitle, style: const TextStyle(color: muted, fontSize: 12)),
          ],
        ),
      ),
    ),
  );
}

// Gambar 3.11 dan 3.12 — kamera bawaan Android/galeri, preview, inferensi, hasil.
class IdentifyScreen extends StatefulWidget {
  const IdentifyScreen({super.key, required this.camera});
  final bool camera;
  @override
  State<IdentifyScreen> createState() => _IdentifyScreenState();
}

class _IdentifyScreenState extends State<IdentifyScreen> {
  XFile? selected;
  Prediction? prediction;
  DateTime? time;
  bool busy = false;
  bool picking = false;
  bool stored = false;
  String? error;
  bool get locked => busy || picking;
  Future<void> pick() async {
    if (locked) {
      return;
    }
    setState(() => picking = true);
    try {
      final f = await ImagePicker().pickImage(
        source: widget.camera ? ImageSource.camera : ImageSource.gallery,
        preferredCameraDevice: CameraDevice.rear,
      );
      if (!mounted || f == null) {
        return;
      }
      setState(() {
        selected = f;
        prediction = null;
        time = null;
        error = null;
        stored = false;
      });
    } catch (e) {
      if (mounted) {
        setState(
          () =>
              error =
                  'Gambar tidak dapat diambil. Periksa izin dan coba lagi. $e',
        );
      }
    } finally {
      if (mounted) {
        setState(() => picking = false);
      }
    }
  }

  Future<void> identify() async {
    if (selected == null || locked) {
      return;
    }
    setState(() {
      busy = true;
      error = null;
      prediction = null;
      stored = false;
    });
    try {
      final bytes = await selected!.readAsBytes();
      final result = await Classifier.instance.predict(bytes);
      if (!mounted) {
        return;
      }
      setState(() {
        prediction = result;
        time = DateTime.now();
      });
    } catch (e) {
      if (mounted) {
        setState(
          () =>
              error =
                  'Identifikasi gagal. Pastikan citra JPG/PNG dapat dibuka dan model tersedia. $e',
        );
      }
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !locked,
    child: Scaffold(
      appBar: AppBar(
        title: Text(widget.camera ? 'Ambil Foto' : 'Deteksi Upload'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              widget.camera ? 'Foto daun mangga' : 'Unggah citra daun',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 7),
            Text(
              widget.camera
                  ? 'Arahkan kamera belakang ke satu daun dengan pencahayaan cukup.'
                  : 'Pilih satu foto daun mangga yang jelas dari galeri.',
              style: const TextStyle(color: muted),
            ),
            const SizedBox(height: 18),
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: AspectRatio(
                aspectRatio: 1,
                child:
                    selected == null
                        ? ColoredBox(
                          color: sage,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                widget.camera
                                    ? Icons.photo_camera_outlined
                                    : Icons.image_outlined,
                                color: forest,
                                size: 66,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Belum ada gambar',
                                style: TextStyle(color: muted),
                              ),
                            ],
                          ),
                        )
                        : ColoredBox(
                          color: Colors.white,
                          child: LocalPhoto(
                            selected!.path,
                            fit: BoxFit.contain,
                          ),
                        ),
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: locked ? null : pick,
              icon: Icon(
                widget.camera ? Icons.camera_alt_outlined : Icons.upload_file,
              ),
              label: Text(
                selected == null
                    ? (widget.camera ? 'Buka Kamera' : 'Upload Gambar')
                    : '${widget.camera ? 'Ambil' : 'Pilih'} Ulang',
              ),
            ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: selected == null || locked ? null : identify,
              icon:
                  busy
                      ? const SizedBox(
                        width: 19,
                        height: 19,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                      : const Icon(Icons.eco_outlined),
              label: Text(busy ? 'Memproses citra…' : 'Identifikasi'),
            ),
            if (error != null) ...[
              const SizedBox(height: 12),
              Text(
                error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (prediction != null) ...[
              const SizedBox(height: 16),
              Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'HASIL IDENTIFIKASI',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: muted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      conditions[prediction!.index].name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    Text('Confidence score: ${pct(prediction!.confidence)}'),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () async {
                          final saved = await Navigator.of(context).push<bool>(
                            MaterialPageRoute(
                              builder:
                                  (_) => ResultScreen(
                                    path: selected!.path,
                                    prediction: prediction!,
                                    time: time!,
                                    alreadySaved: stored,
                                    onSaved: () {
                                      if (mounted) {
                                        setState(() => stored = true);
                                      }
                                    },
                                  ),
                            ),
                          );
                          if (saved == true && mounted) {
                            setState(() => stored = true);
                          }
                        },
                        child: const Text('Lihat Hasil'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            const Text(
              'Hasil merupakan informasi awal, bukan diagnosis pasti. Gunakan foto daun mangga saja.',
              style: TextStyle(fontSize: 12, color: muted),
            ),
          ],
        ),
      ),
    ),
  );
}

class ConditionInfo extends StatelessWidget {
  const ConditionInfo({super.key, required this.condition});
  final LeafCondition condition;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final item in [
        (Icons.bug_report_outlined, 'Penyebab', condition.cause),
        (Icons.visibility_outlined, 'Gejala', condition.symptoms),
        (Icons.shield_outlined, 'Pencegahan', condition.prevention),
        (Icons.medical_services_outlined, 'Penanganan', condition.treatment),
      ]) ...[
        Panel(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: sage,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(item.$1, color: forest, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.$2,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 5),
                    Text(item.$3),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
      const Text(
        'Informasi gejala merujuk Bab II proposal (Ahmed dkk., 2023). Pencegahan dan penanganan merupakan panduan umum, bukan rekomendasi perlakuan spesifik.',
        style: TextStyle(fontSize: 11, color: muted),
      ),
    ],
  );
}

class ConditionScreen extends StatelessWidget {
  const ConditionScreen({super.key, required this.condition});
  final LeafCondition condition;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Informasi kondisi daun')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: 190,
            child: LeafPhoto(condition, fit: BoxFit.contain),
          ),
        ),
        const SizedBox(height: 16),
        Text(condition.name, style: Theme.of(context).textTheme.headlineSmall),
        Text(condition.description, style: const TextStyle(color: muted)),
        const SizedBox(height: 16),
        ConditionInfo(condition: condition),
      ],
    ),
  );
}

// Gambar 3.13 — prediksi satu kelas, confidence, empat informasi, simpan manual.
class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.path,
    required this.prediction,
    required this.time,
    this.saved = false,
    this.alreadySaved = false,
    this.onSaved,
  });
  final String path;
  final Prediction prediction;
  final DateTime time;
  final bool saved, alreadySaved;
  final VoidCallback? onSaved;
  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late bool saved = widget.saved || widget.alreadySaved;
  bool busy = false;
  Future<void> save() async {
    if (busy || saved) {
      return;
    }
    setState(() => busy = true);
    try {
      await Store.instance.saveResult(
        widget.path,
        widget.prediction,
        widget.time,
      );
      if (mounted) {
        setState(() => saved = true);
        widget.onSaved?.call();
        notify(context, 'Hasil identifikasi berhasil disimpan.');
      }
    } catch (e) {
      if (mounted) {
        notify(context, 'Hasil gagal disimpan. $e');
      }
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = conditions[widget.prediction.index];
    final isHealthy = widget.prediction.index == 5;
    return PopScope(
      canPop: !busy,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.saved ? 'Detail riwayat' : 'Hasil Deteksi'),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: 220,
                  child: ColoredBox(
                    color: Colors.white,
                    child: LocalPhoto(widget.path, fit: BoxFit.contain),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isHealthy ? sage : const Color(0xFFFFEAC9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isHealthy ? 'Kondisi sehat' : 'Indikasi gangguan',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: isHealthy ? forest : const Color(0xFF805715),
                        ),
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      c.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    Text(c.description, style: const TextStyle(color: muted)),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Expanded(child: Text('Confidence score')),
                        Text(
                          pct(widget.prediction.confidence),
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: forest,
                            fontSize: 19,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: widget.prediction.confidence,
                      color: forest,
                      backgroundColor: sage,
                      minHeight: 7,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${dateText(widget.time)}  |  Inferensi ${widget.prediction.ms} ms',
                      style: const TextStyle(fontSize: 12, color: muted),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'Confidence adalah keyakinan model, bukan tingkat keparahan penyakit.',
                      style: TextStyle(fontSize: 12, color: muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Informasi kondisi daun',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              ConditionInfo(condition: c),
              const SizedBox(height: 12),
              if (!widget.saved)
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed:
                            busy ? null : () => Navigator.of(context).pop(),
                        child: const Text('Kembali'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: busy || saved ? null : save,
                        icon: Icon(
                          saved ? Icons.check : Icons.bookmark_add_outlined,
                        ),
                        label: Text(
                          saved
                              ? 'Tersimpan'
                              : busy
                              ? 'Menyimpan…'
                              : 'Simpan',
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// Gambar 3.14 — riwayat, detail, dan penghapusan SQLite.
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Future<List<Map<String, Object?>>> rows = Store.instance.history();
  bool deleting = false;
  void reload() {
    final updatedRows = Store.instance.history();

    setState(() {
      rows = updatedRows;
    });
  }

  Future<void> remove(Map<String, Object?> row) async {
    if (deleting) {
      return;
    }
    final yes = await showDialog<bool>(
      context: context,
      builder:
          (c) => AlertDialog(
            title: const Text('Hapus riwayat?'),
            content: const Text(
              'Hasil identifikasi dan salinan foto ini akan dihapus dari MAVIS.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(c, false),
                child: const Text('Batal'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(c, true),
                child: const Text('Hapus'),
              ),
            ],
          ),
    );
    if (yes != true || !mounted) {
      return;
    }
    setState(() => deleting = true);
    try {
      await Store.instance.remove(row);
      if (mounted) {
        reload();
        notify(context, 'Riwayat berhasil dihapus.');
      }
    } catch (e) {
      if (mounted) {
        notify(context, 'Riwayat gagal dihapus. $e');
      }
    } finally {
      if (mounted) {
        setState(() => deleting = false);
      }
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) => FutureBuilder<List<Map<String, Object?>>>(
    future: rows,
    builder:
        (context, snap) => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'History',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ),
                IconButton(
                  onPressed: reload,
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Muat ulang',
                ),
              ],
            ),
            const Text(
              'Riwayat identifikasi yang tersimpan di perangkat.',
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 20),
            if (snap.connectionState != ConnectionState.done)
              const Center(child: CircularProgressIndicator())
            else if (snap.hasError)
              Panel(
                child: Column(
                  children: [
                    const Text('Riwayat tidak dapat dibuka.'),
                    TextButton(
                      onPressed: reload,
                      child: const Text('Coba lagi'),
                    ),
                  ],
                ),
              )
            else if (snap.data!.isEmpty)
              const Panel(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 26),
                  child: Column(
                    children: [
                      Icon(Icons.history, size: 52, color: forest),
                      SizedBox(height: 12),
                      Text(
                        'Belum ada riwayat',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Simpan hasil identifikasi untuk melihatnya di sini.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: muted),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...snap.data!.map((r) {
                final pred = Prediction(
                  r['id_kondisi'] as int,
                  (r['confidence_score'] as num).toDouble(),
                  r['inferensi_ms'] as int,
                );
                final date = DateTime.parse(r['waktu_identifikasi'] as String);
                final path = r['path_citra'] as String;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Panel(
                    padding: const EdgeInsets.all(9),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(11),
                          child: LocalPhoto(path, width: 68, height: 72),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: InkWell(
                            onTap:
                                () => openScreen(
                                  context,
                                  ResultScreen(
                                    path: path,
                                    prediction: pred,
                                    time: date,
                                    saved: true,
                                  ),
                                ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  conditions[pred.index].name,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                Text(
                                  'Confidence: ${pct(pred.confidence)}',
                                  style: const TextStyle(
                                    color: forest,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  dateText(date),
                                  style: const TextStyle(
                                    color: muted,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: deleting ? null : () => remove(r),
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Color(0xFF9C403B),
                          ),
                          tooltip: 'Hapus riwayat',
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        ),
  );
}

// Gambar 3.15 — panduan pemotretan dan penggunaan aplikasi.
class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text('Guide', style: Theme.of(context).textTheme.headlineLarge),
      const SizedBox(height: 6),
      const Text('Panduan menggunakan MAVIS', style: TextStyle(color: muted)),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: brandGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Row(
          children: [
            Icon(Icons.tips_and_updates_outlined, color: gold, size: 43),
            SizedBox(width: 14),
            Expanded(
              child: Text(
                'Foto yang jelas membantu model mengenali ciri daun.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      for (final item in [
        (
          Icons.eco_outlined,
          '1. Pilih satu daun',
          'Gunakan daun mangga. Hindari banyak objek dalam satu foto.',
        ),
        (
          Icons.light_mode_outlined,
          '2. Pastikan pencahayaan cukup',
          'Hindari bayangan pekat, pantulan, dan foto terlalu gelap.',
        ),
        (
          Icons.center_focus_strong,
          '3. Arahkan kamera',
          'Pastikan daun terlihat utuh, fokus, dan gejala tampak jelas.',
        ),
        (
          Icons.photo_camera_outlined,
          '4. Ambil atau unggah foto',
          'Gunakan menu Ambil Foto atau Upload Gambar, lalu tekan Identifikasi.',
        ),
        (
          Icons.fact_check_outlined,
          '5. Baca hasil',
          'Lihat nama kelas, confidence score, dan informasi kondisi daun.',
        ),
        (
          Icons.bookmark_add_outlined,
          '6. Simpan hasil',
          'Tekan Simpan dan buka History untuk melihat atau menghapus hasil.',
        ),
      ]) ...[
        Panel(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(item.$1, color: forest, size: 28),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.$2,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 5),
                    Text(item.$3),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
      const Text(
        'Aplikasi tidak mengukur tingkat keparahan, tidak mendeteksi objek di luar delapan kelas, dan tidak menggantikan pemeriksaan ahli.',
        style: TextStyle(fontSize: 12, color: muted),
      ),
    ],
  );
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Tentang MAVIS')),
    body: ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Center(child: BrandMark()),
        const SizedBox(height: 15),
        const Center(
          child: Text(
            'MAVIS · Mango Vision',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: deep,
            ),
          ),
        ),
        const Center(
          child: Text('Versi 1.0.0', style: TextStyle(color: muted)),
        ),
        const SizedBox(height: 22),
        const Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Identifikasi Penyakit Daun Mangga Berbasis Mobile dengan Penerapan MobileNetV4',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 12),
              Text(
                'Aplikasi tugas akhir D4 Manajemen Informatika, Universitas Negeri Surabaya. MAVIS membantu memperoleh informasi awal kondisi daun mangga berdasarkan citra digital.',
              ),
              SizedBox(height: 12),
              Text(
                'Model: MobileNetV4 Conv Small\nOptimizer: AdamW\nDataset: MLD24 (8 kelas)\nRuntime: ONNX Runtime\nBasis data: SQLite lokal',
              ),
              SizedBox(height: 12),
              Text(
                'Identifikasi berjalan di perangkat tanpa server. Model hanya mengenali kelas yang dilatih; gunakan hasil sebagai informasi awal.',
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
