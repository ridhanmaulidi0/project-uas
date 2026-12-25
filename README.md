<div align="center">

![PROJECT UAS](assets/header.svg)

<br/>

![Flutter](https://img.shields.io/badge/FLUTTER-3.50.1-02569B?style=for-the-badge&logo=flutter&logoColor=54C5F8&labelColor=2B2B2B)
![Dart](https://img.shields.io/badge/DART-3.14.0-0175C2?style=for-the-badge&logo=dart&logoColor=40C4FF&labelColor=2B2B2B)
![Android](https://img.shields.io/badge/ANDROID-APK-2E8B57?style=for-the-badge&logo=android&logoColor=5CE896&labelColor=2B2B2B)
![Web](https://img.shields.io/badge/WEB-BROWSER-D97706?style=for-the-badge&logo=googlechrome&logoColor=FFE082&labelColor=2B2B2B)
![Players](https://img.shields.io/badge/PLAYERS-5%2F5-4EA832?style=for-the-badge&labelColor=2B2B2B)
![License](https://img.shields.io/badge/LICENSE-MIT-7C3AED?style=for-the-badge&labelColor=2B2B2B)
[![CI Check](https://github.com/ridhanmaulidi0/project-uas/actions/workflows/ci-check.yml/badge.svg)](https://github.com/ridhanmaulidi0/project-uas/actions/workflows/ci-check.yml)

<br/>

> **World Seed:** Project Flutter untuk **Ujian Akhir Semester**, dibuat tim **5 orang**.
> Satu codebase, satu repo, satu fitur per orang.
>
> **Jalankan lewat web:** https://ridhanmaulidi0.github.io/project-uas/

</div>

![XP Divider](assets/divider.svg)

![TEAM](assets/h-team.svg)

<div align="center">

| Slot | Player | Fitur | Status |
| :---: | :---: | :---: | :---: |
| `01` | **Ahmad Norrouhy** | `TBD` | ![Pending](https://img.shields.io/badge/SLOT-OPEN-8B8B8B?style=flat-square&labelColor=2B2B2B) |
| `02` | **Damsi** | `Menu Awal & Input Nama` | ![Done](https://img.shields.io/badge/STATUS-DONE-4EA832?style=flat-square&labelColor=2B2B2B) |
| `03` | **Muhammad Husain Haekal** | `TBD` | ![Pending](https://img.shields.io/badge/SLOT-OPEN-8B8B8B?style=flat-square&labelColor=2B2B2B) |
| `04` | **Nanda Alrezel Rifanie** | `Pengacak Nama` | ![Done](https://img.shields.io/badge/STATUS-DONE-4EA832?style=flat-square&labelColor=2B2B2B) |
| `05` | **Ridhan Maulidi** | `TBD` | ![Pending](https://img.shields.io/badge/SLOT-OPEN-8B8B8B?style=flat-square&labelColor=2B2B2B) |

</div>

![XP Divider](assets/divider.svg)

![TECH STACK](assets/h-stack.svg)

<div align="center">

![Tech Stack Inventory](assets/tech-stack.svg)

| Item | Versi / Target | Keterangan |
| :---: | :---: | :---: |
| **Flutter** | `3.50.1` | Framework UI |
| **Dart** | `3.14.0` | Bahasa pemrograman |
| **Target Build** | `Android` / `Web` | Android dan browser |

</div>

![XP Divider](assets/divider.svg)

![FEATURES](assets/h-features.svg)

<div align="center">

| Crafting Slot | Fitur | Keterangan |
| :---: | :---: | :---: |
| `1` | **Input Nama** | Isi daftar nama |
| `2` | **Bagi Kelompok** | Bagi nama ke kelompok |
| `3` | **Urutan Presentasi** | Acak urutan presentasi |
| `4` | **Pengacak Nama** | Pilih satu nama acak |
| `5` | **Bagi Pasangan** | Bagi nama berpasangan |

</div>

> [!NOTE]
> Aplikasi **BagiKelompok** tidak memakai database; daftar nama hanya tersimpan sementara selama aplikasi dibuka. Menu Awal dan Input Nama dikerjakan Damsi, Pengacak Nama oleh Nanda, dan 3 fitur lainnya oleh anggota tim lain.

![XP Divider](assets/divider.svg)

![SETUP](assets/h-setup.svg)

**Syarat:** Flutter SDK `3.50.1` atau yang kompatibel, Dart `3.14.0`.

```bash
# 1. Install dependencies
flutter pub get

# 2. Jalankan aplikasi
flutter run

# 3. Cek lint & analisis kode
flutter analyze
```

![XP Divider](assets/divider.svg)

![STRUCTURE](assets/h-structure.svg)

```text
.
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── lib/
│   ├── main.dart
│   └── features/
│       ├── home/
│       ├── input_nama/
│       ├── pengacak_nama/
│       └── <nama-fitur>/
├── test/
│   └── widget_test.dart
├── assets/
│   ├── header.svg
│   ├── divider.svg
│   ├── h-team.svg
│   ├── h-stack.svg
│   ├── h-features.svg
│   ├── h-setup.svg
│   ├── h-structure.svg
│   ├── h-workflow.svg
│   ├── tech-stack.svg
│   └── footer.svg
└── README.md
```

![XP Divider](assets/divider.svg)

![WORKFLOW](assets/h-workflow.svg)

> **Aturan Server (Git Workflow Tim 5 Orang):**

1. **`main` selalu stabil:** `main` hanya berisi versi yang sudah jalan. Jangan coding langsung di `main`.
2. **Branch per fitur:** tiap orang kerja di branch `feature/<nama-fitur>` masing-masing.
3. **Isolasi folder fitur:** tiap fitur punya folder sendiri di `lib/features/<nama-fitur>/`. Jangan sentuh folder fitur teman.
4. **Wajib Pull Request:** merge ke `main` lewat pull request, setelah dites.
5. **File bersama lewat PR:** file bersama (`main.dart`, routes, `pubspec.yaml`) diubah lewat pull request, bukan diam-diam.

```bash
# Contoh mulai mengerjakan fitur baru
git checkout -b feature/<nama-fitur>
```

<br/>

<div align="center">

![PROJECT UAS - 2026](assets/footer.svg)

</div>
