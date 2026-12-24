import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';

import 'package:project_uas/main.dart';

void main() {
  testWidgets('Page menu awal menampilkan lima menu', (tester) async {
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

    expect(find.text('Menu Bagi Kelompok belum dibuat'), findsOneWidget);
  });
}
