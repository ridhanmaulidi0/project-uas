import 'package:material_ui/material_ui.dart';

class InputNamaPage extends StatefulWidget {
  const InputNamaPage({super.key, required this.names});

  final List<String> names;

  @override
  State<InputNamaPage> createState() => _InputNamaPageState();
}

class _InputNamaPageState extends State<InputNamaPage> {
  late final TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.names.join('\n'));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  List<String> get names {
    return controller.text
        .split(RegExp(r'[,\n]'))
        .map((name) => name.trim())
        .where((name) => name.isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Nama')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pisahkan nama dengan koma atau baris baru.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Nama hanya disimpan selama aplikasi dibuka.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              minLines: 8,
              maxLines: null,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'Contoh: Damsi, Nanda, Ridhan',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text('${names.length} nama terisi'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                onPressed: () => Navigator.pop(context, names),
                icon: const Icon(Icons.save_outlined),
                label: const Text('Simpan Nama'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () {
                  controller.clear();
                  setState(() {});
                },
                icon: const Icon(Icons.delete_outline),
                label: const Text('Hapus Semua'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
