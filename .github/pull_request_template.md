## Ringkasan

<!-- Masalah, perilaku sebelum/sesudah, modul dan lingkup perubahan. -->

## Tiket

<!-- Tautan Jira dan kriteria penerimaan yang dipenuhi. -->

## Cara uji

<!-- Lingkungan dev/staging, commit/image target, fixture anonim, perintah/langkah yang bisa diulang, dan hasil yang diharapkan. Untuk dokumentasi, tulis pemeriksaan dokumen yang relevan. -->

## Hasil uji

<!-- PASS/FAIL/BELUM DIUJI untuk tiap langkah; tautkan bukti tanpa rahasia atau data nyata. Jelaskan uji yang tidak relevan. -->

## Risiko dan pemulihan

<!-- Dampak schema, hak akses, dependensi, data, performa, serta cara kembali ke kondisi sebelumnya di dev/staging. -->

## Checklist

- [ ] Tiket ditugaskan; branch `feature/<modul>-<tiket>` menuju `migration/odoo-20`.
- [ ] Tidak ada kredensial, dump, filestore, atau data nyata dalam kode/bukti.
- [ ] Kompatibilitas target dan lisensi dependensi dibuktikan atau ditandai BELUM DIKETAHUI.
- [ ] Perubahan logika memiliki uji relevan; hasil CI dan pemeriksaan keamanan dicatat.
- [ ] Dampak obat (batch/ED) dan alkes (serial/lot) diuji atau N/A diberi alasan.
- [ ] Reviewer berbeda dari penulis; temuan dan pekerjaan tersisa tercatat.
- [ ] Perubahan hak akses/tindakan tak bisa dibatalkan memiliki persetujuan manusia jika diperlukan.
