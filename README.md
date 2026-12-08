# MKMP — Migrasi Odoo 12 ke Odoo 20 Community

Repositori proyek PT. Mitra Keluarga Mandiri Papua (PBF): instalasi bersih target Odoo 20 Community dan migrasi data yang disetujui. Lingkup meliputi obat dan alat kesehatan.

## Alur kontribusi

- Kerjakan tiket yang ditugaskan; gunakan branch `feature/<modul>-<tiket>` dan Pull Request menuju `migration/odoo-20`.
- Setelah inisialisasi, tidak ada push langsung ke `main` atau `migration/odoo-20`.
- PR memuat ringkasan, tiket, cara uji, dan hasil uji.
- Kerja bot hanya di dev/staging. Deploy produksi dilakukan manusia.
- Jangan commit kredensial, dump database, filestore, atau data nyata pelanggan/obat/alkes. Gunakan fixture anonim.
- Proteksi branch masih usulan dan memerlukan persetujuan Endro.

## Status awal

Inisialisasi terkait [MO1T2-7](https://ndroindi90.atlassian.net/browse/MO1T2-7). Endro menyetujui satu commit awal langsung ke `main` berisi README.md dan .gitignore pada 8 Desember 2026, kemudian pembuatan `migration/odoo-20` dari commit tersebut. Inisialisasi otomatis GitHub menghasilkan commit `b2affd7a975a85e1a0cd1ead4d4f27f2b07cdee5` dengan README kosong, kemudian operasi gagal. Agar batas satu commit langsung tetap dipatuhi, isi README dan .gitignore dilengkapi lewat PR MO1T2-7.

Panduan: [Porting v0](docs/porting-v0.md). Format kontribusi: [template PR](.github/pull_request_template.md). Baseline runtime, kompatibilitas modul, dan hasil pengujian harus dibuktikan sebelum dinyatakan siap.
