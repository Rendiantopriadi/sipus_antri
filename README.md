🩺 SIPus Antri - Mobile Computing Project

SIPus Antri adalah aplikasi manajemen antrean puskesmas dan klinik kesehatan berbasis mobile. Aplikasi ini dirancang untuk mempermudah pasien melakukan pendaftaran, memilih poli tujuan, memantau nomor antrean secara real-time, dan mengoptimalkan efisiensi waktu tunggu pelayanan di fasilitas kesehatan lokal.

🔗 Tautan Desain Figma

📌 [https://www.figma.com/design/khbnBevviNPCwJZ228HlV/SiPus-Antri?node-id=0-1&t=8idPZ3uBqKt8Ko0F-1]

🚀 Fitur Utama (Halaman Login)

Implementasi gerbang depan sistem berfokus pada autentikasi yang aman dan interaktif:

Autentikasi Form Valid: Validasi gerbang depan secara real-time untuk memastikan format email/nomor handphone dan kata sandi diisi dengan benar sebelum dikirim ke server.

State Management "Remember Me": Menggunakan reaktivitas setState pada komponen Checkbox untuk mempertahankan preferensi login pengguna.

Pencegahan Kebocoran Memori (Memory-Safe): Implementasi pembersihan controller secara berkala melalui metode dispose() guna menghemat RAM perangkat.

Layout Responsif & Bebas Overflow: Tampilan UI diadaptasi menggunakan scroll view fleksibel agar aman digunakan pada berbagai resolusi layar tanpa eror kebocoran piksel.

🏛️ Arsitektur Proyek: Model-View-Controller (MVC)

Proyek ini mengadopsi pola desain clean code MVC untuk pemisahan tanggung jawab yang jelas (Separation of Concerns):
'''text
sipus_antri/
└── lib/
    ├── controllers/      # Logika bisnis & validasi (login_controller.dart)
    ├── models/           # Pemodelan entitas data (user_model.dart)
    ├── views/            # Render antarmuka UI pengguna (login_page.dart)
    └── main.dart         # Entry point aplikasi Flutter
'''

Model (user_model.dart): Mengurus pemetaan data kredensial akun pengguna.

View (login_page.dart): Bertanggung jawab merender antarmuka pengguna, kolom input, tombol interaktif, dan visualisasi status validasi.

Controller (login_controller.dart): Menangani logika validasi input formulir, menangkap input teks, dan mengontrol state Remember Me.

🛠️ Langkah Menjalankan Aplikasi Secara Lokal

Kloning repositori ini ke komputer Anda:

git clone https://github.com/Rendiantopriadi/sipus_antri.git


Masuk ke direktori proyek:

cd sipus_antri


Unduh seluruh dependensi Flutter:

flutter pub get


Jalankan aplikasi pada perangkat emulator, fisik, atau browser:

flutter run -d chrome


Disusun oleh Rendiantopriadi sebagai pemenuhan syarat penilaian Ujian Tengah Semester (UTS) mata kuliah Mobile Computing.
