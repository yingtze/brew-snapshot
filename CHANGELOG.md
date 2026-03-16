# Changelog

Semua perubahan penting pada project ini akan didokumentasikan di file ini.

Format berdasarkan [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
dan project ini mengikuti [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

---

## [1.0.0] - 2025-01-01

### Added
- 🎉 Rilis perdana `brew-snapshot`

**Commands**
- `export` — export taps, formulae (`brew leaves`), casks, dan MAS apps ke satu `Brewfile`
- `restore` — install ulang semua packages dari `Brewfile` via `brew bundle install`, lengkap dengan konfirmasi interaktif dan preview jumlah packages
- `diff` — bandingkan isi `Brewfile` dengan environment saat ini via `brew bundle check`
- `info` — tampilkan statistik lengkap environment Homebrew aktif (versi, jumlah formulae, casks, taps, MAS apps)
- `version` — tampilkan versi script
- `help` — tampilkan panduan penggunaan lengkap

**Flags**
- `--output <path>` — tentukan lokasi file export (default: `~/Brewfile`)
- `--input <path>` — tentukan lokasi `Brewfile` untuk restore/diff (default: `~/Brewfile`)
- `--no-casks` — lewati export/restore Cask apps
- `--no-mas` — lewati Mac App Store apps
- `--no-taps` — lewati Homebrew taps
- `--verbose` — tampilkan output detail setiap item yang diproses

**Tooling**
- `install.sh` — installer ke `/usr/local/bin` dengan dukungan `sudo` otomatis
- `uninstall.sh` — uninstaller bersih tanpa menghapus `Brewfile` pengguna

**Lainnya**
- Header metadata otomatis di Brewfile: tanggal export dan hostname
- Validasi keberadaan `Homebrew` dan `mas` sebelum proses berjalan
- Output berwarna dengan emoji status (info, success, warn, error)
- Pesan error deskriptif dengan saran tindak lanjut
- Kompatibel dengan macOS 12 Monterey ke atas

---

[Unreleased]: https://github.com/yingtze/brew-snapshot/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/yingtze/brew-snapshot/releases/tag/v1.0.0
