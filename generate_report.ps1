# Generate Laporan Proyek Dikampus Aja - DOCX
$outputPath = Join-Path $PSScriptRoot "Laporan_Dikampus_Aja.docx"

# Buat Word Application
$word = New-Object -ComObject Word.Application
$word.Visible = $false

# Buat dokumen baru
$doc = $word.Documents.Add()
$selection = $word.Selection

# Fungsi helper
function Add-Heading($text, $level) {
    $selection.Style = "Heading $level"
    $selection.TypeText($text)
    $selection.TypeParagraph()
}

function Add-Paragraph($text) {
    $selection.Style = "Normal"
    $selection.TypeText($text)
    $selection.TypeParagraph()
}

function Add-BulletPoint($text) {
    $selection.Range.ListFormat.ApplyBulletDefault()
    $selection.TypeText($text)
    $selection.TypeParagraph()
}

function Remove-Bullet() {
    $selection.Range.ListFormat.RemoveNumbers()
}

# === COVER / JUDUL ===
$selection.Style = "Title"
$selection.TypeText("LAPORAN ANALISIS PROYEK")
$selection.TypeParagraph()
$selection.Style = "Title"
$selection.TypeText("DIKAMPUS AJA")
$selection.TypeParagraph()
$selection.TypeParagraph()

Add-Paragraph "Platform Digital Marketplace Kampus"
Add-Paragraph "Sistem Pemesanan Kuliner & Layanan Fotokopi Online"
$selection.TypeParagraph()
$selection.TypeParagraph()

# === 1. RINGKASAN EKSEKUTIF ===
Add-Heading "1. RINGKASAN EKSEKUTIF" 1

Add-Paragraph "Dikampus Aja adalah platform marketplace digital berbasis web yang dirancang khusus untuk ekosistem kampus. Platform ini mengintegrasikan layanan pemesanan kuliner (makanan & minuman), layanan fotokopi/print dokumen, dan penjualan produk mahasiswa dalam satu sistem terpadu."

Add-Paragraph "Tujuan utama platform adalah mengurangi waktu antrean mahasiswa saat jam istirahat, memberikan kemudahan pemesanan online, dan meningkatkan efisiensi operasional tenant kampus."

$selection.TypeParagraph()

# === 2. DESKRIPSI SISTEM ===
Add-Heading "2. DESKRIPSI SISTEM" 1

Add-Heading "2.1 Latar Belakang" 2
Add-Paragraph "Mahasiswa sering menghadapi masalah waktu istirahat yang terbatas (20-30 menit) namun harus antre panjang di kantin. Proses fotokopi dokumen juga memakan waktu dan sering terkendala keharusan membawa flashdisk yang rawan virus. Dikampus Aja hadir sebagai solusi digitalisasi layanan kampus untuk mengatasi permasalahan tersebut."

$selection.TypeParagraph()

Add-Heading "2.2 Target Pengguna" 2
Add-BulletPoint "Mahasiswa - sebagai konsumen utama yang memesan produk dan layanan"
Add-BulletPoint "Tenant/Pemilik Warung - sebagai penjual yang mengelola produk dan pesanan"
Add-BulletPoint "Petugas Fotokopi - sebagai penyedia layanan print/fotokopi dokumen"
Add-BulletPoint "Admin Kampus - sebagai pengelola sistem dan verifikator tenant"
Remove-Bullet

$selection.TypeParagraph()

# === 3. FITUR UTAMA ===
Add-Heading "3. FITUR-FITUR SISTEM" 1

Add-Heading "3.1 Fitur untuk Mahasiswa" 2
Add-BulletPoint "Registrasi dan login akun mahasiswa"
Add-BulletPoint "Browsing produk berdasarkan kategori (Makanan, Minuman, Snack, ATK, Produk Mahasiswa)"
Add-BulletPoint "Pencarian produk dan tenant"
Add-BulletPoint "Keranjang belanja dengan multiple item dari satu tenant"
Add-BulletPoint "Checkout dan pemesanan dengan catatan khusus"
Add-BulletPoint "Tracking status pesanan (Menunggu → Diproses → Siap Diambil → Selesai)"
Add-BulletPoint "Upload file untuk layanan fotokopi/print online"
Add-BulletPoint "Pemilihan jenis layanan print (Hitam Putih, Warna, Fotokopi, Jilid, Scan)"
Add-BulletPoint "Riwayat pesanan makanan dan print"
Remove-Bullet

$selection.TypeParagraph()

Add-Heading "3.2 Fitur untuk Tenant/Penjual" 2
Add-BulletPoint "Registrasi tenant dengan verifikasi admin"
Add-BulletPoint "Dashboard statistik pesanan (baru, diproses, selesai)"
Add-BulletPoint "Manajemen produk (tambah, edit, hapus, upload foto)"
Add-BulletPoint "Manajemen stok produk"
Add-BulletPoint "Update status pesanan real-time"
Add-BulletPoint "Profil tenant (nama, deskripsi, lokasi, foto, status buka/tutup)"
Add-BulletPoint "Kategori tenant (Warung, Kantin, Usaha Mahasiswa, Fotokopi/Print)"
Remove-Bullet

$selection.TypeParagraph()

Add-Heading "3.3 Fitur untuk Petugas Fotokopi" 2
Add-BulletPoint "Dashboard pesanan print/fotokopi masuk"
Add-BulletPoint "Download file yang diunggah mahasiswa"
Add-BulletPoint "Update estimasi harga berdasarkan file"
Add-BulletPoint "Update status pengerjaan print"
Add-BulletPoint "Manajemen layanan dan harga (Print HitPut, Print Warna, Fotokopi, Jilid, Scan)"
Remove-Bullet

$selection.TypeParagraph()

Add-Heading "3.4 Fitur untuk Admin" 2
Add-BulletPoint "Dashboard statistik sistem (total user, tenant, produk, pesanan)"
Add-BulletPoint "Verifikasi tenant baru (Approve/Reject)"
Add-BulletPoint "Manajemen kategori produk"
Add-BulletPoint "Manajemen user (mahasiswa, tenant, admin)"
Add-BulletPoint "Laporan transaksi dan pesanan"
Remove-Bullet

$selection.TypeParagraph()

# === 4. ALUR SISTEM ===
Add-Heading "4. ALUR SISTEM" 1

Add-Heading "4.1 Alur Pemesanan Makanan/Minuman" 2
Add-Paragraph "1. Mahasiswa login ke sistem"
Add-Paragraph "2. Browse produk dari tenant yang diinginkan"
Add-Paragraph "3. Tambahkan produk ke keranjang belanja"
Add-Paragraph "4. Checkout pesanan dengan catatan (opsional)"
Add-Paragraph "5. Pesanan masuk ke tenant dengan status 'Menunggu'"
Add-Paragraph "6. Tenant memproses pesanan → status 'Diproses'"
Add-Paragraph "7. Makanan siap → tenant ubah status 'Siap Diambil'"
Add-Paragraph "8. Mahasiswa ambil pesanan di lokasi tenant"
Add-Paragraph "9. Tenant konfirmasi → status 'Selesai'"
Add-Paragraph "10. Pembayaran dilakukan saat pengambilan (Bayar saat mengambil pesanan)"

$selection.TypeParagraph()

Add-Heading "4.2 Alur Layanan Fotokopi/Print" 2
Add-Paragraph "1. Mahasiswa login dan akses menu Fotokopi"
Add-Paragraph "2. Upload file dokumen (PDF/DOCX/gambar)"
Add-Paragraph "3. Pilih jenis layanan (Print Hitam Putih/Warna/Fotokopi/Jilid/Scan)"
Add-Paragraph "4. Tentukan jumlah dan catatan khusus"
Add-Paragraph "5. Submit pesanan print"
Add-Paragraph "6. Petugas fotokopi terima notifikasi dan download file"
Add-Paragraph "7. Petugas input estimasi harga dan ubah status 'Diproses'"
Add-Paragraph "8. Dokumen selesai dicetak → status 'Siap Diambil'"
Add-Paragraph "9. Mahasiswa ambil dokumen di loket fotokopi"
Add-Paragraph "10. Petugas konfirmasi → status 'Selesai'"

$selection.TypeParagraph()

Add-Heading "4.3 Alur Registrasi Tenant Baru" 2
Add-Paragraph "1. Pemilik usaha register dengan role 'Tenant'"
Add-Paragraph "2. Isi data tenant (nama usaha, jenis, lokasi, deskripsi)"
Add-Paragraph "3. Upload foto tenant (opsional)"
Add-Paragraph "4. Submit registrasi → status 'Pending'"
Add-Paragraph "5. Admin review data tenant di panel verifikasi"
Add-Paragraph "6. Admin approve → status 'Terverifikasi' (tenant bisa berjualan)"
Add-Paragraph "7. Admin reject → status 'Ditolak' (tenant tidak bisa berjualan)"
Add-Paragraph "8. Tenant terverifikasi dapat menambah produk dan menerima pesanan"

$selection.TypeParagraph()

# === 5. STRUKTUR DATABASE ===
Add-Heading "5. STRUKTUR DATABASE" 1

Add-Paragraph "Database bernama 'dikampus_aja' terdiri dari 7 tabel utama dengan relasi yang terstruktur:"

$selection.TypeParagraph()

Add-Heading "5.1 Tabel users" 2
Add-Paragraph "Menyimpan data pengguna sistem dengan 4 role berbeda."
Add-Paragraph "Kolom: id_user (PK), nama, username (unique), email (unique), password (hashed), role (enum: mahasiswa/tenant/fotokopi/admin), created_at"

$selection.TypeParagraph()

Add-Heading "5.2 Tabel tenants" 2
Add-Paragraph "Menyimpan data tenant/penjual yang terdaftar."
Add-Paragraph "Kolom: id_tenant (PK), id_user (FK→users), nama_tenant, jenis_tenant, deskripsi, lokasi, foto, buka (boolean), status_verifikasi (enum: pending/terverifikasi/ditolak), created_at"

$selection.TypeParagraph()

Add-Heading "5.3 Tabel categories" 2
Add-Paragraph "Menyimpan kategori produk (Makanan, Minuman, Snack, ATK, Fotokopi, Produk Mahasiswa)."
Add-Paragraph "Kolom: id_kategori (PK), nama_kategori, created_at"

$selection.TypeParagraph()

Add-Heading "5.4 Tabel products" 2
Add-Paragraph "Menyimpan produk yang dijual oleh tenant."
Add-Paragraph "Kolom: id_produk (PK), id_tenant (FK→tenants), id_kategori (FK→categories), nama_produk, deskripsi, harga, stok, foto, status (enum: aktif/nonaktif), created_at"

$selection.TypeParagraph()

Add-Heading "5.5 Tabel orders" 2
Add-Paragraph "Menyimpan data pesanan makanan/minuman mahasiswa."
Add-Paragraph "Kolom: id_order (PK), id_user (FK→users), id_tenant (FK→tenants), total, catatan, status (enum: menunggu/diproses/siap_diambil/selesai/dibatalkan), metode_pembayaran, created_at"

$selection.TypeParagraph()

Add-Heading "5.6 Tabel order_details" 2
Add-Paragraph "Menyimpan detail item dalam setiap pesanan."
Add-Paragraph "Kolom: id_detail (PK), id_order (FK→orders, CASCADE), id_produk (FK→products), jumlah, harga, subtotal"

$selection.TypeParagraph()

Add-Heading "5.7 Tabel print_orders" 2
Add-Paragraph "Menyimpan pesanan fotokopi/print dokumen."
Add-Paragraph "Kolom: id_print (PK), id_user (FK→users), id_tenant (FK→tenants), nama_file, jenis_layanan, jumlah, catatan, estimasi_harga, status (enum: menunggu/diproses/siap_diambil/selesai/dibatalkan), created_at"

$selection.TypeParagraph()

Add-Heading "5.8 Tabel print_services" 2
Add-Paragraph "Menyimpan jenis layanan print/fotokopi dan harganya."
Add-Paragraph "Kolom: id_layanan (PK), id_tenant (FK→tenants, CASCADE), nama_layanan, harga, aktif (boolean)"

$selection.TypeParagraph()

# === 6. TEKNOLOGI ===
Add-Heading "6. TEKNOLOGI YANG DIGUNAKAN" 1

Add-Heading "6.1 Backend" 2
Add-BulletPoint "PHP 8.3.14 - Server-side scripting"
Add-BulletPoint "MySQL 9.1.0 - Relational database management"
Add-BulletPoint "Session-based authentication"
Add-BulletPoint "Prepared statements untuk SQL injection prevention"
Add-BulletPoint "Password hashing dengan bcrypt (password_hash PHP)"
Remove-Bullet

$selection.TypeParagraph()

Add-Heading "6.2 Frontend" 2
Add-BulletPoint "HTML5 & CSS3 custom styling"
Add-BulletPoint "Responsive design untuk mobile dan desktop"
Add-BulletPoint "JavaScript untuk interaksi dinamis (FAQ accordion, search)"
Remove-Bullet

$selection.TypeParagraph()

Add-Heading "6.3 Server & Deployment" 2
Add-BulletPoint "Apache Web Server (via XAMPP/WAMP)"
Add-BulletPoint "Local development environment"
Add-BulletPoint "File upload handling untuk gambar produk dan dokumen print"
Remove-Bullet

$selection.TypeParagraph()

# === 7. KEAMANAN ===
Add-Heading "7. ASPEK KEAMANAN" 1

Add-BulletPoint "Password Hashing: Semua password di-hash menggunakan bcrypt dengan cost factor 10-12"
Add-BulletPoint "SQL Injection Prevention: Menggunakan prepared statements dengan bind parameter"
Add-BulletPoint "XSS Prevention: Output HTML di-escape dengan htmlspecialchars()"
Add-BulletPoint "File Upload Security: Validasi tipe file, ukuran maksimal 2MB, cek MIME type dengan getimagesize()"
Add-BulletPoint "Session Management: Session-based authentication dengan role-based access control"
Add-BulletPoint "Authorization: Fungsi need() untuk memastikan user memiliki role yang sesuai"
Add-BulletPoint "Unique Constraints: Username dan email dijamin unique di database level"
Remove-Bullet

$selection.TypeParagraph()

# === 8. REQUIREMENTS ===
Add-Heading "8. KEBUTUHAN SISTEM (REQUIREMENTS)" 1

Add-Heading "8.1 Functional Requirements" 2
Add-BulletPoint "FR-01: Sistem harus dapat mengelola 4 role pengguna (mahasiswa, tenant, fotokopi, admin)"
Add-BulletPoint "FR-02: Mahasiswa dapat browse, search, dan order produk dari tenant"
Add-BulletPoint "FR-03: Mahasiswa dapat upload file dan request layanan print/fotokopi"
Add-BulletPoint "FR-04: Tenant dapat mengelola produk (CRUD) dengan foto dan stok"
Add-BulletPoint "FR-05: Tenant dapat update status pesanan secara bertahap"
Add-BulletPoint "FR-06: Petugas fotokopi dapat download file, estimasi harga, dan proses print"
Add-BulletPoint "FR-07: Admin dapat verifikasi tenant baru (approve/reject)"
Add-BulletPoint "FR-08: Admin dapat mengelola kategori dan user"
Add-BulletPoint "FR-09: Sistem harus menampilkan status pesanan real-time"
Add-BulletPoint "FR-10: Sistem harus mendukung pembayaran saat pengambilan pesanan"
Remove-Bullet

$selection.TypeParagraph()

Add-Heading "8.2 Non-Functional Requirements" 2
Add-BulletPoint "NFR-01: Response time halaman < 3 detik untuk koneksi lokal"
Add-BulletPoint "NFR-02: Sistem harus responsive di desktop dan mobile"
Add-BulletPoint "NFR-03: Password harus ter-enkripsi dengan algoritma bcrypt"
Add-BulletPoint "NFR-04: Upload file maksimal 2MB untuk mencegah server overload"
Add-BulletPoint "NFR-05: Database menggunakan foreign key constraints untuk data integrity"
Add-BulletPoint "NFR-06: Sistem harus menggunakan charset UTF-8 untuk mendukung Bahasa Indonesia"
Add-BulletPoint "NFR-07: Interface menggunakan Bahasa Indonesia untuk user lokal kampus"
Remove-Bullet

$selection.TypeParagraph()

# === 9. USER INTERFACE ===
Add-Heading "9. ANTARMUKA PENGGUNA (UI/UX)" 1

Add-Heading "9.1 Desain Visual" 2
Add-Paragraph "Website menggunakan desain modern dengan pendekatan editorial minimalis. Terdapat hero section dengan search bar prominent, trust badges, category chips, dan feature rows dengan layout alternating. Menggunakan color scheme yang bersih dengan aksen warna untuk status badges."

$selection.TypeParagraph()

Add-Heading "9.2 Komponen UI Utama" 2
Add-BulletPoint "Hero Section dengan search bar dan visual showcase"
Add-BulletPoint "Category filter chips untuk navigasi cepat"
Add-BulletPoint "Product cards dengan foto, nama, harga, dan stok"
Add-BulletPoint "Tenant cards dengan status buka/tutup"
Add-BulletPoint "Status badges berwarna (Menunggu/Diproses/Siap Diambil/Selesai/Dibatalkan)"
Add-BulletPoint "Dashboard dengan statistik cards"
Add-BulletPoint "Data tables untuk manajemen pesanan dan produk"
Add-BulletPoint "Form upload file dengan preview"
Add-BulletPoint "FAQ accordion section"
Add-BulletPoint "Testimonials grid"
Remove-Bullet

$selection.TypeParagraph()

# === 10. STATUS IMPLEMENTASI ===
Add-Heading "10. STATUS IMPLEMENTASI" 1

Add-Paragraph "Berdasarkan analisis kode dan database, sistem sudah dalam kondisi fully functional dengan fitur-fitur berikut telah terimplementasi:"

Add-BulletPoint "✓ Sistem autentikasi dan otorisasi multi-role"
Add-BulletPoint "✓ CRUD produk dengan upload gambar"
Add-BulletPoint "✓ Keranjang belanja dan checkout"
Add-BulletPoint "✓ Manajemen pesanan dengan status workflow"
Add-BulletPoint "✓ Upload file dan layanan fotokopi online"
Add-BulletPoint "✓ Dashboard untuk semua role user"
Add-BulletPoint "✓ Verifikasi tenant oleh admin"
Add-BulletPoint "✓ Search dan filter produk berdasarkan kategori"
Add-BulletPoint "✓ Responsive design untuk mobile"
Remove-Bullet

$selection.TypeParagraph()

Add-Paragraph "Data dummy sudah tersedia dengan 11 user, terdiri dari 1 admin, 7 tenant, 2 mahasiswa, 1 fotokopi. Terdapat 8 tenant terverifikasi, 16 produk aktif, dan sample transaksi."

$selection.TypeParagraph()

# === 11. KELEBIHAN ===
Add-Heading "11. KELEBIHAN SISTEM" 1

Add-BulletPoint "Solusi Terintegrasi: Menggabungkan kuliner, fotokopi, dan marketplace mahasiswa dalam satu platform"
Add-BulletPoint "Hemat Waktu: Mahasiswa tidak perlu antre panjang, cukup pesan lebih awal"
Add-BulletPoint "Paperless Print: Upload file online tanpa perlu flashdisk fisik"
Add-BulletPoint "Verifikasi Resmi: Hanya tenant terverifikasi kampus yang bisa berjualan"
Add-BulletPoint "Real-time Status: Tracking pesanan dari menunggu hingga siap diambil"
Add-BulletPoint "Role-based Access: Setiap user role memiliki dashboard dan fitur sesuai kebutuhan"
Add-BulletPoint "Keamanan Terjaga: Implementasi prepared statements, password hashing, dan validasi file"
Add-BulletPoint "Local First: Dirancang spesifik untuk ekosistem kampus lokal Indonesia"
Remove-Bullet

$selection.TypeParagraph()

# === 12. AREA PENGEMBANGAN ===
Add-Heading "12. REKOMENDASI PENGEMBANGAN LANJUTAN" 1

Add-BulletPoint "Integrasi Payment Gateway seperti e-wallet dan transfer bank untuk pembayaran online"
Add-BulletPoint "Notifikasi push/email saat status pesanan berubah"
Add-BulletPoint "Rating dan review produk/tenant oleh mahasiswa"
Add-BulletPoint "Laporan penjualan dan analytics untuk tenant"
Add-BulletPoint "Export laporan ke PDF/Excel untuk admin"
Add-BulletPoint "Sistem loyalty points atau voucher diskon"
Add-BulletPoint "Chatbot atau live chat untuk customer support"
Add-BulletPoint "API untuk integrasi mobile app Android dan iOS"
Add-BulletPoint "Advanced search dengan filter harga, rating, dan lokasi"
Add-BulletPoint "Scheduled order untuk pemesanan di waktu tertentu"
Remove-Bullet

$selection.TypeParagraph()

# === 13. KESIMPULAN ===
Add-Heading "13. KESIMPULAN" 1

Add-Paragraph "Dikampus Aja adalah solusi digital marketplace yang komprehensif untuk mengatasi permasalahan waktu dan efisiensi di lingkungan kampus. Sistem ini berhasil mengintegrasikan tiga layanan utama yaitu kuliner, fotokopi, dan marketplace mahasiswa dengan implementasi yang solid mencakup keamanan, role-based access control, dan user experience yang intuitif."

Add-Paragraph "Dengan arsitektur database yang terstruktur, clean code dengan prepared statements, dan desain UI yang modern, sistem ini siap digunakan di lingkungan kampus lokal. Pengembangan lebih lanjut dapat fokus pada integrasi pembayaran online, notifikasi real-time, dan analytics untuk meningkatkan value proposition bagi seluruh stakeholder."

Add-Paragraph "Platform ini memiliki potensi besar untuk meningkatkan produktivitas mahasiswa, efisiensi operasional tenant, dan menciptakan ekosistem digital kampus yang lebih modern dan terkoneksi."

# Save dokumen
$doc.SaveAs([ref]$outputPath, [ref]16)  # 16 = wdFormatDocumentDefault (.docx)
$doc.Close()
$word.Quit()

# Cleanup COM objects
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($selection) | Out-Null
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($doc) | Out-Null
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
[System.GC]::Collect()
[System.GC]::WaitForPendingFinalizers()

Write-Host "✓ Laporan berhasil dibuat: $outputPath" -ForegroundColor Green
