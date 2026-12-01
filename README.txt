DailyTask v2.0 — To-Do List dengan sinkronisasi cloud opsional

ISI FOLDER
- index.html           Aplikasi web
- supabase_setup.sql   SQL untuk membuat tabel dan aturan keamanan
- README.txt           Panduan pemasangan

1. JALANKAN LOKAL
Ekstrak ZIP, lalu buka index.html menggunakan Chrome atau Edge.
Internet dibutuhkan untuk memuat library Supabase dan melakukan sinkronisasi.
Tanpa konfigurasi/login cloud, aplikasi tetap menyimpan data di browser lokal.

2. SIAPKAN SUPABASE GRATIS
a. Buat akun/proyek di https://supabase.com
b. Di dashboard proyek, buka SQL Editor.
c. Buka file supabase_setup.sql, salin seluruh isinya ke SQL Editor, lalu jalankan.
d. Buka Project Settings > API (atau API Keys).
e. Salin Project URL dan anon/public key (atau publishable key).
   JANGAN gunakan service_role/secret key.

3. HUBUNGKAN DAILYTask
a. Buka DailyTask > Pengaturan & backup.
b. Di bagian Akun & sinkronisasi cloud, isi Project URL dan anon/publishable key.
c. Klik Hubungkan.
d. Masukkan email dan password, lalu pilih Buat akun.
e. Jika Supabase meminta verifikasi email, buka email verifikasi dahulu.
f. Setelah itu masuk menggunakan email dan password yang sama di perangkat lain.
   Gunakan Project URL dan key yang sama pada laptop dan HP.

4. GITHUB PAGES
Upload isi folder ini ke root repository GitHub (pastikan index.html berada di root).
Aktifkan Settings > Pages > Deploy from a branch > main > /(root).
Buka alamat GitHub Pages dari laptop dan HP.
Setiap perangkat harus login ke akun DailyTask yang sama.

PENTING TENTANG SINKRONISASI
- Login pertama pada akun baru mengunggah data lokal browser tersebut ke cloud.
- Setelah login, data cloud menjadi sumber data untuk akun itu dan dimuat ke perangkat.
- Perubahan tugas/pengaturan disimpan lokal lalu dikirim ke cloud secara otomatis dengan jeda singkat.
- Untuk menghindari bentrok, usahakan tidak mengedit tugas yang sama secara bersamaan di dua perangkat.
- Backup JSON tetap tersedia di menu Pengaturan.
- Tanpa login, data tetap lokal dan tidak disinkronkan.
- Konfigurasi Project URL dan anon/publishable key disimpan di browser. Anon/publishable key memang digunakan pada frontend; keamanan data bergantung pada Row Level Security (RLS) yang dibuat oleh SQL.
- Jangan pernah memasukkan service_role key ke aplikasi, GitHub, atau membagikannya.
- Supabase Free memiliki batas pemakaian dan kebijakan jeda proyek tidak aktif; periksa halaman pricing terbaru.

CATATAN
Aplikasi ini memakai Supabase JS v2 dari CDN, jadi perlu internet untuk login dan sinkronisasi.
Pengingat tetap muncul ketika aplikasi dibuka; browser tidak menjamin notifikasi saat aplikasi ditutup.
