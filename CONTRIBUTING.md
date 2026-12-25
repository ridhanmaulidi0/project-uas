# Panduan Kontribusi

Terima kasih sudah berkontribusi di project **BagiKelompok**. Ikuti alur berikut agar repo tetap rapi dan minim konflik.

## 1. Alur Branch & Pull Request
- **`main` selalu stabil:** jangan commit atau push langsung ke `main`.
- **Branch per fitur:** buat branch baru dari `main` terbaru dengan format `feature/<nama-fitur>`, `fix/<nama-bug>`, `docs/<topik>`, atau `ci/<topik>`.
- **Isolasi folder fitur:** kerjakan kode fitur di dalam `lib/features/<nama-fitur>/`. Hindari mengubah folder fitur anggota lain.
- **File bersama lewat PR:** perubahan pada `lib/main.dart`, `lib/features/home/home_page.dart`, atau `pubspec.yaml` wajib lewat Pull Request.

## 2. Mulai Mengerjakan Fitur
```bash
git checkout main
git pull origin main
git checkout -b feature/<nama-fitur>
```

## 3. Sebelum Membuat Pull Request
Pastikan kode sudah bersih dan lolos pengecekan:
```bash
flutter pub get
flutter analyze
flutter test
```

## 4. Format Pesan Commit
Gunakan awalan singkat agar riwayat commit mudah dibaca:
- `feat:` fitur baru
- `fix:` perbaikan bug
- `docs:` dokumentasi / README
- `refactor:` perapian kode tanpa ubah perilaku
- `ci:` konfigurasi GitHub Actions / workflow
- `chore:` pemeliharaan umum

Contoh:
```text
feat: tambah halaman urutan presentasi
```
