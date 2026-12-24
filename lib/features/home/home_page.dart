import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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

  void showMessage(BuildContext context, String title) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Menu $title belum dibuat')));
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
        onTap: () => showMessage(context, menu.title),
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
              child: const Row(
                children: [
                  Icon(Icons.people_outline, size: 30),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '0 nama terisi',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('Isi nama dulu sebelum memakai menu lain'),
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
