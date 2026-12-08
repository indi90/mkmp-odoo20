# Panduan porting Odoo 12 → Odoo 20 Community — v0

Tanggal: 8 Desember 2026. Tiket: [MO1T2-7](https://ndroindi90.atlassian.net/browse/MO1T2-7).
Status: versi awal untuk review; bukan bukti kompatibilitas atau kesiapan produksi.

## 1. Batas kerja dan bukti target

Strategi proyek adalah instalasi bersih dan migrasi data yang disetujui, bukan upgrade database Odoo 12 langsung di tempat. Lingkup mencakup obat dan alkes. Saldo awal cutover direncanakan per 1 Januari 2028; histori transaksi penuh bukan lingkup migrasi saldo awal.

Sebelum porting setiap modul, catat repository sumber, commit/tag, lisensi, dependensi, versi Python/PostgreSQL serta commit atau image digest target yang benar-benar diuji. Baseline target Odoo 20 dan kompatibilitas API dalam panduan ini: **BELUM DIKETAHUI** sampai bukti source/runtime ditautkan pada tiket. Nama image atau laporan instalasi saja tidak membuktikan kompatibilitas.

Baca source dan dokumentasi resmi yang cocok dengan baseline tersebut; rekam URL serta file/baris untuk setiap keputusan API. Checklist ini adalah daftar pemeriksaan, bukan klaim bahwa suatu API sudah dihapus atau diganti.

## 2. Pilih lingkup dari inventaris

Gunakan hasil MO1T2-6 yang disetujui untuk menetapkan modul, owner, urutan dependensi dan kriteria penerimaan. Untuk setiap modul, pilih: gunakan fitur inti, gunakan port pihak ketiga yang tervalidasi, port custom, atau ajukan penghapusan. Jangan menghapus fungsi/data berdasarkan dugaan. Kebutuhan fungsional berasal dari MO1T2-9; kontrol obat dan alkes ditelusurkan ke MO1T2-10 dan MO1T2-17.

| Kolom wajib | Isi |
|---|---|
| Modul/tiket/owner | Nama teknis, tautan Jira, penanggung jawab |
| Asal dan lisensi | Repository, commit sumber, izin penggunaan |
| Dependensi | Modul dan versi target beserta bukti ketersediaan |
| Keputusan | Inti/pihak ketiga/custom/usulan hapus dan alasannya |
| Perubahan | API lama → target, sumber file/baris, dampak data |
| Verifikasi | Skenario, fixture anonim, hasil dan tautan bukti |
| Ketidakpastian | BELUM DIKETAHUI, pemilik tindak lanjut |

## 3. Alur branch dan PR

1. Mulai dari `migration/odoo-20` yang terbaru; buat `feature/<modul>-<tiket>`.
2. Batasi perubahan pada tiket yang ditugaskan. Commit kecil dengan referensi tiket.
3. Buka PR ke `migration/odoo-20`; isi ringkasan, tiket, cara uji dan hasil uji sesuai template.
4. Reviewer selain penulis memeriksa logika, keamanan, performa dan dampak schema. Perbaiki temuan lewat branch feature.
5. Catat hasil pemeriksaan dan keputusan review sebelum merge sesuai kewenangan proyek. Panduan ini tidak memberi izin merge atau deploy.

Tidak ada push langsung ke `main` atau `migration/odoo-20` setelah satu commit inisialisasi yang disetujui Endro. Tidak melakukan force push, penghapusan data, atau perubahan hak akses tanpa persetujuan manusia. Deploy produksi hanya oleh manusia.

## 4. Pemeriksaan teknis per modul

- **Manifest dan dependensi:** validasi metadata, lisensi, dependency graph, urutan data, aset dan paket eksternal terhadap baseline.
- **Python/ORM:** cocokkan model, field, method override, decorator, compute/inverse/search, constraints, default, onchange, domain/context, serta semantik operasi multi-record dengan source target.
- **Data dan XML ID:** petakan model/field lama ke target; validasi referensi eksternal, urutan load dan noupdate. Pisahkan konversi data dari porting kode.
- **Views/XML:** periksa parent view, XPath, modifiers, action, menu, domain dan widget; uji tampilan serta perilaku dengan role yang berbeda.
- **Frontend:** periksa bundle assets, import, registry, service/component dan template yang tersedia pada target; uji build aset dan console.
- **QWeb/laporan:** periksa template, escaping, akses, multi-company, PDF, jumlah, pajak, pembulatan, batch/ED serta serial/lot memakai fixture anonim.
- **Keamanan:** uji ACL dan pembatasan record menurut mekanisme baseline target; tinjau sudo, controller/RPC, ekspor, attachment dan akses lintas perusahaan. Uji penolakan akses, bukan hanya keberhasilan.
- **SQL/performa:** gunakan parameter untuk SQL, utamakan ORM untuk write, jelaskan kebutuhan SQL langsung; periksa query berulang, batch, index dan volume representatif.
- **Integrasi:** dokumentasikan kontrak request/response, autentikasi, retry, idempotensi dan cara menonaktifkan pengiriman eksternal pada dev/staging.

Jangan mengganti API secara mekanis hanya karena berbeda versi. Untuk area yang terpengaruh, telusuri perubahan antarversi 12→13 sampai 19→20 dan simpan bukti yang relevan; belum ditelusuri berarti BELUM DIKETAHUI.

## 5. Uji pada dev/staging

Untuk setiap PR kode, catat baseline dan perintah aktual yang dapat diulang:

1. Lint/analisis statis sesuai konfigurasi CI yang telah disetujui.
2. Install modul beserta dependensi pada database uji bersih.
3. Update modul pada database uji yang sudah dipasang; periksa XML ID, data dan perubahan schema.
4. Jalankan unit/integration test untuk logika yang berubah, constraint, hak akses positif/negatif, multi-company dan laporan.
5. Jalankan skenario obat dan alkes yang terdampak: penerimaan, stok per batch/ED atau serial/lot, pemilihan FEFO bila dipersyaratkan, penyaluran, retur, recall dan ketertelusuran. Nomor izin edar/kelompok alkes diuji jika termasuk pemetaan yang disetujui.
6. Catat PASS/FAIL/BELUM DIUJI, expected/actual, durasi dan bukti anonim. N/A harus disertai alasan.

Perintah Odoo, nama database uji dan job CI yang berlaku: **BELUM DIKETAHUI** sampai baseline dan PR CI MO1T2-8 diverifikasi. Jangan menuliskan hasil hijau tanpa menjalankan uji. PR dokumentasi cukup mencatat pemeriksaan dokumen; bukan klaim lulus uji runtime.

## 6. Migrasi data dan pemulihan

Gunakan mapping sumber→target yang disetujui dengan aturan wajib, satuan, pembulatan, relasi, deduplikasi dan penanganan error. Pada data anonim, buktikan pemrosesan ulang tidak menggandakan data; simpan catatan batch dan error tanpa nilai sensitif. Rekonsiliasi jumlah record, saldo, kuantitas/nilai stok, batch/ED dan serial/lot sesuai kriteria tiket.

Sebelum uji yang mengubah data, pastikan snapshot/backup dev/staging dan prosedur pemulihannya tersedia. Catat titik pemulihan, pemilik, langkah dan hasil restore yang diuji. Menghapus database yang bukan dibuat sendiri memerlukan persetujuan. Jangan menyentuh produksi atau mengekspor data nyata ke repo/log/lampiran.

## 7. Gerbang review dan usulan proteksi

Siap review bila lingkup dan baseline jelas, bukti uji relevan tersedia, data sensitif tidak bocor, asal lisensi diketahui, dan temuan penting ditutup atau dicatat untuk keputusan. CI yang gagal tidak boleh disebut lulus; temuan keamanan tinggi harus diselesaikan sebelum persetujuan.

**Usulan saja — belum diterapkan, menunggu Endro:** proteksi `main` dan `migration/odoo-20`, wajib PR/reviewer selain penulis, larangan force push/penghapusan branch, serta pemeriksaan CI wajib setelah nama job dan pipeline stabil. Detail jumlah approval dan aturan bypass perlu keputusan Endro. Dokumen ini tidak mengubah hak akses GitHub.

UAT CDOB/CDAKB mengikuti strategi QA: Endro menguji, APJ sebagai reviewer kedua; identitas APJ dan jadwal dikonfirmasi pada tiket terkait. Bot tidak menandai tiket Selesai.

## 8. Laporan tiket

- Status: SELESAI / SEBAGIAN / BLOCKED (bedakan laporan kerja dari status workflow).
- Dikerjakan: maksimal 5 butir.
- Bukti: PR, commit, log uji atau file/baris.
- Risiko/temuan: termasuk hal BELUM DIKETAHUI.
- Butuh keputusan dari: Endro.

Jika terblokir lebih dari satu siklus, eskalasi dengan label BLOCKED dan penyebab. Kriteria proteksi branch MO1T2-7 tetap terbuka sampai Endro menyetujui penerapannya.
