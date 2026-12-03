import 'package:flutter/material.dart';

void main() => runApp(const SquadFinderApp());

const bg = Color(0xFF101713);
const panel = Color(0xFF1B2720);
const accent = Color(0xFFFF8A24);
const green = Color(0xFF9DBB68);

class SquadFinderApp extends StatelessWidget {
  const SquadFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SquadFinder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: accent, secondary: green, surface: panel,
        ),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true, fillColor: panel,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none),
          hintStyle: const TextStyle(color: Colors.white54),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(children: [
      Positioned.fill(child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Color(0xFF39483B), Color(0xFF17221B), bg]),
        ),
      )),
      Positioned.fill(child: Opacity(opacity: .18, child: CustomPaint(painter: GridPainter()))),
      SafeArea(child: Padding(
        padding: const EdgeInsets.all(26),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Spacer(),
          const Icon(Icons.shield_moon_outlined, size: 78, color: green),
          const SizedBox(height: 18),
          const Text('SQUADFINDER', textAlign: TextAlign.center,
            style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: 3)),
          const SizedBox(height: 10),
          const Text('Takımını bul. Oyuna hazır ol.', textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 16)),
          const Spacer(),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: accent, foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 17)),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AuthScreen(register: true))),
            child: const Text('HESAP OLUŞTUR', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: green),
              padding: const EdgeInsets.symmetric(vertical: 17)),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AuthScreen(register: false))),
            child: const Text('GİRİŞ YAP'),
          ),
          const SizedBox(height: 22),
        ]),
      )),
    ]),
  );
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = green.withOpacity(.25)..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 34) { canvas.drawLine(Offset(x, 0), Offset(x, size.height), p); }
    for (double y = 0; y < size.height; y += 34) { canvas.drawLine(Offset(0, y), Offset(size.width, y), p); }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AuthScreen extends StatefulWidget {
  final bool register;
  const AuthScreen({super.key, required this.register});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final name = TextEditingController(), email = TextEditingController(), password = TextEditingController();
  @override
  void dispose() { name.dispose(); email.dispose(); password.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('SQUADFINDER')),
    body: ListView(padding: const EdgeInsets.all(22), children: [
      Text(widget.register ? 'Hesabını oluştur' : 'Tekrar hoş geldin',
        style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Takımını bulmak için bilgilerini gir.', style: TextStyle(color: Colors.white60)),
      const SizedBox(height: 25),
      if (widget.register) ...[
        TextField(controller: name, decoration: const InputDecoration(hintText: 'Oyuncu adı', prefixIcon: Icon(Icons.person_outline))),
        const SizedBox(height: 14),
      ],
      TextField(controller: email, keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(hintText: 'E-posta', prefixIcon: Icon(Icons.email_outlined))),
      const SizedBox(height: 14),
      TextField(controller: password, obscureText: true,
        decoration: const InputDecoration(hintText: 'Şifre', prefixIcon: Icon(Icons.lock_outline))),
      const SizedBox(height: 24),
      FilledButton(
        style: FilledButton.styleFrom(backgroundColor: accent, foregroundColor: Colors.black, padding: const EdgeInsets.all(17)),
        onPressed: () {
          if (email.text.trim().isEmpty || password.text.isEmpty || (widget.register && name.text.trim().isEmpty)) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Lütfen tüm alanları doldur.')));
            return;
          }
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const HomeScreen()), (_) => false);
        },
        child: Text(widget.register ? 'HESAP OLUŞTUR' : 'GİRİŞ YAP'),
      ),
      if (!widget.register)
        TextButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Şifre sıfırlama, hesap sistemi bağlandığında etkinleşecek.'))),
          child: const Text('ŞİFREMİ UNUTTUM')),
      const SizedBox(height: 12),
      const Text('Demo sürüm: giriş bilgileri henüz sunucuya kaydedilmez.',
        textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 12)),
    ]),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  final players = const [
    Player('NightWolf', 'Türkiye', 'Agresif', 'Squad', '4.2', true),
    Player('TacticTR', 'Avrupa', 'Taktiksel', 'Duo', '3.1', true),
    Player('MaviKurt', 'Asya', 'Eğlenceli', 'Squad', '2.7', false),
  ];
  @override
  Widget build(BuildContext context) {
    final titles = ['Oyuncu bul', 'Takım ilanları', 'Profil'];
    return Scaffold(
      appBar: AppBar(title: Text('SQUADFINDER • ${titles[tab]}'),
        actions: [IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Bildirimler yakında eklenecek.'))), icon: const Icon(Icons.notifications_none))]),
      body: IndexedStack(index: tab, children: [
        _playersPage(), _teamsPage(), _profilePage(),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'Oyuncular'),
          NavigationDestination(icon: Icon(Icons.flag_outlined), label: 'İlanlar'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
      floatingActionButton: tab == 1 ? FloatingActionButton.extended(
        backgroundColor: accent, foregroundColor: Colors.black,
        onPressed: () => _newTeamDialog(), icon: const Icon(Icons.add), label: const Text('İlan aç'),
      ) : null,
    );
  }

  Widget _playersPage() => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Takım arkadaşını keşfet', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 14),
    TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Oyuncu adı ara')),
    const SizedBox(height: 12),
    Wrap(spacing: 8, runSpacing: 8, children: ['PUBG Mobile', 'PUBG PC', 'Türkiye', 'Avrupa', 'Asya'].map(
      (e) => Chip(label: Text(e), backgroundColor: panel)).toList()),
    const SizedBox(height: 10),
    ...players.map((p) => PlayerCard(player: p)),
  ]);

  Widget _teamsPage() => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Aktif takım ilanları', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 14),
    const TeamCard(title: 'Akşam ranked ekibi', detail: 'PUBG Mobile • Türkiye • Squad', host: 'NightWolf', slots: '2/4'),
    const TeamCard(title: 'Sakin ve taktiksel oyun', detail: 'PUBG PC • Avrupa • Duo', host: 'TacticTR', slots: '1/2'),
  ]);

  Widget _profilePage() => ListView(padding: const EdgeInsets.all(20), children: [
    const CircleAvatar(radius: 42, backgroundColor: panel, child: Icon(Icons.person, size: 45, color: green)),
    const SizedBox(height: 12),
    const Text('Yeni Oyuncu', textAlign: TextAlign.center, style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 20),
    ...['Oyuncu adı: Yeni Oyuncu', 'Yaş: Belirtilmedi', 'KD: -', 'Seviye: -',
      'Oyun modu: Squad', 'Mikrofon: Açık', 'Oyun tarzı: Eğlenceli',
      'Sunucu: Türkiye', 'Platform: PUBG Mobile'].map((s) => Card(color: panel, child: ListTile(title: Text(s)))),
    OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil düzenleme sonraki sürümde eklenecek.'))),
      icon: const Icon(Icons.edit), label: const Text('Profili düzenle')),
  ]);

  void _newTeamDialog() {
    final c = TextEditingController();
    showDialog(context: context, builder: (_) => AlertDialog(
      backgroundColor: panel, title: const Text('Takım ilanı oluştur'),
      content: TextField(controller: c, decoration: const InputDecoration(hintText: 'Örn. Akşam ranked ekibi')),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Vazgeç')),
        FilledButton(onPressed: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(
            c.text.trim().isEmpty ? 'İlan başlığı gerekli.' : 'Demo: “${c.text}” ilanı hazırlandı. Sunucu bağlantısı henüz yok.')));
        }, child: const Text('Oluştur'))],
    ));
  }
}

class Player {
  final String name, server, style, mode, kd;
  final bool online;
  const Player(this.name, this.server, this.style, this.mode, this.kd, this.online);
}

class PlayerCard extends StatelessWidget {
  final Player player;
  const PlayerCard({super.key, required this.player});
  @override
  Widget build(BuildContext context) => Card(
    color: panel, margin: const EdgeInsets.only(bottom: 10),
    child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        CircleAvatar(backgroundColor: const Color(0xFF344638), child: Text(player.name.substring(0, 1))),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(player.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          Text(player.online ? '● Çevrimiçi' : '○ Çevrimdışı',
            style: TextStyle(color: player.online ? green : Colors.white54, fontSize: 12)),
        ])),
        Text('KD ${player.kd}', style: const TextStyle(color: green, fontWeight: FontWeight.bold)),
      ]),
      const SizedBox(height: 12),
      Text('${player.server} • ${player.style} • ${player.mode}'),
      const SizedBox(height: 10),
      Align(alignment: Alignment.centerRight, child: FilledButton.tonal(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${player.name} oyuncusuna davet demo olarak hazırlandı.'))),
        child: const Text('Davet gönder'))),
    ])),
  );
}

class TeamCard extends StatelessWidget {
  final String title, detail, host, slots;
  const TeamCard({super.key, required this.title, required this.detail, required this.host, required this.slots});
  @override
  Widget build(BuildContext context) => Card(color: panel, margin: const EdgeInsets.only(bottom: 12),
    child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 7), Text(detail, style: const TextStyle(color: Colors.white70)),
      const SizedBox(height: 7), Text('Lider: $host  •  Kontenjan: $slots', style: const TextStyle(color: green)),
      const SizedBox(height: 10), Align(alignment: Alignment.centerRight, child: FilledButton.tonal(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Katılma başvurusu demo olarak gönderildi.'))),
        child: const Text('Katılma isteği gönder'))),
    ])),
  );
}
