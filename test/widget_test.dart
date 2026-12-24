import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:project_uas/features/update/update_checker.dart';
import 'package:project_uas/main.dart';

void main() {
  test('Perbandingan versi update berjalan dengan benar', () {
    expect(isNewerVersion('v1.0.1', '1.0.0'), isTrue);
    expect(isNewerVersion('v1.0.10', '1.0.2'), isTrue);
    expect(isNewerVersion('v2.0.0', '1.9.9'), isTrue);
    expect(isNewerVersion('v1.0.0', '1.0.0'), isFalse);
    expect(isNewerVersion('v1.0.0', '1.0.1'), isFalse);
  });

  testWidgets('Menu awal dan Input Nama berjalan', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    expect(find.text('BagiKelompok'), findsOneWidget);
    expect(find.text('0 nama terisi'), findsOneWidget);
    expect(find.text('Input Nama'), findsOneWidget);
    expect(find.text('Bagi Kelompok'), findsOneWidget);
    expect(find.text('Urutan Presentasi'), findsOneWidget);
    expect(find.text('Pengacak Nama'), findsOneWidget);
    expect(find.text('Bagi Pasangan'), findsOneWidget);

    await tester.tap(find.text('Bagi Kelompok'));
    await tester.pump();
    expect(find.text('Isi nama dulu sebelum memakai menu lain'), findsWidgets);

    await tester.tap(find.text('Input Nama'));
    await tester.pumpAndSettle();

    expect(
      find.text('Pisahkan nama dengan koma atau baris baru.'),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextField), 'Damsi, Nanda, Ridhan');
    await tester.pump();
    expect(find.text('3 nama terisi'), findsOneWidget);

    await tester.tap(find.text('Simpan Nama'));
    await tester.pumpAndSettle();

    expect(find.text('3 nama terisi'), findsOneWidget);
    expect(find.text('Nama siap dipakai di menu lain'), findsOneWidget);

    await tester.tap(find.text('Bagi Kelompok'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Menu Bagi Kelompok belum dibuat'), findsOneWidget);

    await tester.tap(find.text('Pengacak Nama'));
    await tester.pumpAndSettle();

    expect(find.text('Belum diacak'), findsOneWidget);
    expect(find.text('3 nama tersedia'), findsOneWidget);

    await tester.tap(find.text('Tanpa pengulangan'));
    await tester.pump();
    expect(find.text('3 dari 3 nama tersisa'), findsOneWidget);

    for (var i = 0; i < 3; i++) {
      await tester.tap(find.text('Acak Nama'));
      await tester.pump();
    }

    expect(find.text('0 dari 3 nama tersisa'), findsOneWidget);
    expect(find.text('Riwayat Terpilih (3)'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pump();
    expect(find.text('Belum diacak'), findsOneWidget);
    expect(find.text('3 dari 3 nama tersisa'), findsOneWidget);
  });
}
