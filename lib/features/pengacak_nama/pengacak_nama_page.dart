import 'dart:math';

import 'package:material_ui/material_ui.dart';

class PengacakNamaPage extends StatefulWidget {
  const PengacakNamaPage({
    super.key,
    required this.names,
    this.random,
  });

  final List<String> names;
  final Random? random;

  @override
  State<PengacakNamaPage> createState() => _PengacakNamaPageState();
}

class _PengacakNamaPageState extends State<PengacakNamaPage> {
  late final Random _random;
  late List<String> _remaining;
  final List<String> _history = [];
  String? _selectedName;
  bool _noRepeat = false;

  @override
  void initState() {
    super.initState();
    _random = widget.random ?? Random();
    _remaining = List<String>.from(widget.names);
  }

  bool get _canPick =>
      widget.names.isNotEmpty && (!_noRepeat || _remaining.isNotEmpty);

  void _pickName() {
    if (!_canPick) return;

    final pool = _noRepeat ? _remaining : widget.names;
    final index = _random.nextInt(pool.length);
    final picked = pool[index];

    setState(() {
      _selectedName = picked;
      _history.insert(0, picked);
      if (_noRepeat) {
        _remaining.removeAt(index);
      }
    });
  }

  void _reset() {
    setState(() {
      _remaining = List<String>.from(widget.names);
      _history.clear();
      _selectedName = null;
    });
  }

  void _toggleNoRepeat(bool value) {
    setState(() {
      _noRepeat = value;
      _remaining = List<String>.from(widget.names);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengacak Nama')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFD8DEE9)),
            ),
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E9FF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.shuffle, color: Colors.blue),
                ),
                const SizedBox(height: 16),
                Text(
                  _selectedName == null ? 'Hasil Acak' : 'Nama Terpilih',
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 8),
                Text(
                  _selectedName ?? 'Belum diacak',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: _selectedName == null ? 22 : 30,
                    fontWeight: FontWeight.bold,
                    color: _selectedName == null ? Colors.black45 : Colors.blue,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  _noRepeat
                      ? '${_remaining.length} dari ${widget.names.length} nama tersisa'
                      : '${widget.names.length} nama tersedia',
                  style: const TextStyle(color: Colors.black54),
                ),
                if (_noRepeat && _remaining.isEmpty) ...[
                  const SizedBox(height: 8),
                  const Text(
                    'Semua nama sudah terpilih. Tekan Reset untuk mengulang.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.orange),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFD8DEE9)),
            ),
            child: SwitchListTile(
              title: const Text('Tanpa pengulangan'),
              subtitle: const Text('Nama yang sudah terpilih tidak keluar lagi'),
              value: _noRepeat,
              onChanged: _toggleNoRepeat,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton.icon(
              onPressed: _canPick ? _pickName : null,
              icon: const Icon(Icons.shuffle),
              label: const Text('Acak Nama'),
            ),
          ),
          if (_history.isNotEmpty) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: _reset,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Riwayat Terpilih (${_history.length})',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: Color(0xFFD8DEE9)),
              ),
              child: Column(
                children: [
                  for (var i = 0; i < _history.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 14,
                        backgroundColor: const Color(0xFFE2E9FF),
                        child: Text(
                          '${_history.length - i}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(_history[i]),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
