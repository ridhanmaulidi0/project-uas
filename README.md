<div align="center">

![PROJECT UAS](assets/header.svg)

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=black)
![iOS](https://img.shields.io/badge/iOS-555555?style=for-the-badge&logo=apple&logoColor=white)
![Web](https://img.shields.io/badge/Web-FF9800?style=for-the-badge&logo=googlechrome&logoColor=white)

Project Flutter untuk Ujian Akhir Semester oleh tim 5 orang. Satu codebase, satu repo, satu fitur per orang.

</div>

---

![TEAM](assets/h-team.svg)

![Team Tiers](assets/team-tiers.svg)

| No | Nama | Tier | Fitur |
| :-: | :--- | :--- | :--- |
| 1 | Ahmad Norrouhy | Wood | *TBD* |
| 2 | Damsi | Stone | *TBD* |
| 3 | Muhammad Husain Haekal | Iron | *TBD* |
| 4 | Nanda Alrezel Rifanie | Gold | *TBD* |
| 5 | Ridhan Maulidi | Diamond | *TBD* |

![TECH STACK](assets/h-stack.svg)

![Tech Stack](assets/tech-stack.svg)

| Teknologi | Keterangan |
| :--- | :--- |
| **Flutter 3.50.1** | Framework UI |
| **Dart 3.14.0** | Bahasa pemrograman |
| **Android / iOS / Web** | Target build |

![FEATURES](assets/h-features.svg)

1. **Fitur 1** - *diisi tim*
2. **Fitur 2** - *diisi tim*
3. **Fitur 3** - *diisi tim*
4. **Fitur 4** - *diisi tim*
5. **Fitur 5** - *diisi tim*

> [!NOTE]
> Daftar fitur di atas masih berupa slot kosong. Isi tiap slot setelah pembagian fitur tim diputuskan, jangan mengarang deskripsi aplikasi di sini.

![SETUP](assets/h-setup.svg)

**Prasyarat:** Flutter SDK `3.50.1` (atau versi yang kompatibel) dan Dart `3.14.0`.

```bash
# 1. Install dependencies
flutter pub get

# 2. Jalankan aplikasi
flutter run

# 3. Cek analisis kode
flutter analyze
```

![STRUCTURE](assets/h-structure.svg)

```text
├── lib/
│   ├── main.dart
│   └── features/
│       └── <nama-fitur>/
│           └── ...
├── test/
│   └── widget_test.dart
└── assets/
    ├── header.svg
    ├── h-team.svg
    ├── h-stack.svg
    ├── h-features.svg
    ├── h-setup.svg
    ├── h-structure.svg
    ├── h-workflow.svg
    ├── team-tiers.svg
    ├── tech-stack.svg
    └── footer.svg
```

![WORKFLOW](assets/h-workflow.svg)

- **Jaga `main` tetap stabil:** branch `main` hanya berisi versi yang sudah berjalan. Jangan coding langsung di `main`.
- **Gunakan branch fitur:** tiap anggota bekerja di branch `feature/<nama-fitur>` masing-masing.
- **Isolasi folder fitur:** tiap fitur memiliki folder sendiri di `lib/features/<nama-fitur>/`. Jangan mengubah folder fitur anggota lain.
- **Merge lewat Pull Request:** lakukan merge ke `main` melalui PR setelah fitur selesai dites.
- **Koordinasi file bersama:** perubahan pada file bersama (`main.dart`, routes, `pubspec.yaml`) wajib melalui Pull Request, bukan diubah langsung secara diam-diam.

---

<div align="center">

![PROJECT UAS - 2026](assets/footer.svg)

</div>
