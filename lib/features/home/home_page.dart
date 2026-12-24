import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../input_nama/input_nama_page.dart';
import '../pengacak_nama/pengacak_nama_page.dart';
import '../update/update_checker.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> names = [];

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _checkUpdate();
    }
  }

  Future<void> _checkUpdate() async {
    final info = await checkForUpdate();
    if (!mounted || info == null) return;

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Tersedia'),
        content: Text(
          'Versi baru ${info.latestVersion} tersedia '
          '(saat ini v$currentAppVersion). Unduh sekarang?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Nanti'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              launchUrl(
                Uri.parse(info.downloadUrl),
                mode: LaunchMode.externalApplication,
              );
            },
            child: const Text('Unduh Update'),
          ),
        ],
      ),
    );
  }

  static const menus = [
    Menu(
      'Bagi Kelompok',
      'Bagi nama ke beberapa kelompok',
      Icons.groups_outlined,
    ),
    Menu(
      'Urutan Presentasi',
      'Acak urutan tampil',
      Icons.present_to_all_outlined,
    ),
    Menu('Pengacak Nama', 'Pilih satu nama secara acak', Icons.shuffle),
    Menu(
      'Bagi Pasangan',
      'Bagi nama menjadi pasangan',
      Icons.people_alt_outlined,
    ),
  ];

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> openInputNama() async {
    final result = await Navigator.push<List<String>>(
      context,
      MaterialPageRoute(builder: (_) => InputNamaPage(names: names)),
    );

    if (result != null) {
      setState(() => names = result);
    }
  }

  void openMenu(Menu menu) {
    if (menu.title == 'Input Nama') {
      openInputNama();
    } else if (names.isEmpty) {
      showMessage('Isi nama dulu sebelum memakai menu lain');
    } else if (menu.title == 'Pengacak Nama') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PengacakNamaPage(names: names)),
      );
    } else {
      showMessage('Menu ${menu.title} belum dibuat');
    }
  }

  Widget iconBox(IconData icon, {bool dark = false}) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: dark ? Colors.blue : const Color(0xFFE2E9FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, color: dark ? Colors.white : Colors.blueGrey),
    );
  }

  Widget menuCard(BuildContext context, Menu menu, {bool wide = false}) {
    final title = Text(
      menu.title,
      style: TextStyle(fontSize: wide ? 20 : 16, fontWeight: FontWeight.bold),
    );
    final description = Text(
      menu.description,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(color: Colors.black54),
    );

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0xFFD8DEE9)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => openMenu(menu),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: wide
              ? Row(
                  children: [
                    iconBox(menu.icon),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          title,
                          const SizedBox(height: 4),
                          description,
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 18),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    iconBox(menu.icon),
                    const Spacer(),
                    title,
                    const SizedBox(height: 5),
                    description,
                  ],
                ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
          children: [
            Row(
              children: [
                iconBox(Icons.groups, dark: true),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'BagiKelompok',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Bagi nama secara acak dan adil',
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFDCE7FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.people_outline, size: 30),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${names.length} nama terisi',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          names.isEmpty
                              ? 'Isi nama dulu sebelum memakai menu lain'
                              : 'Nama siap dipakai di menu lain',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            menuCard(
              context,
              const Menu(
                'Input Nama',
                'Isi atau ubah daftar nama',
                Icons.group_add_outlined,
              ),
              wide: true,
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: menus.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: 214,
              ),
              itemBuilder: (context, index) => menuCard(context, menus[index]),
            ),
          ],
        ),
      ),
    );
  }
}

class Menu {
  const Menu(this.title, this.description, this.icon);

  final String title;
  final String description;
  final IconData icon;
}
