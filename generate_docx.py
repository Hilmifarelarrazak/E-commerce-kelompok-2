#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Generate Laporan Dikampus Aja ke format DOCX
"""

from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.style import WD_STYLE_TYPE

def add_heading(doc, text, level):
    """Add heading dengan formatting"""
    heading = doc.add_heading(text, level=level)
    heading.alignment = WD_ALIGN_PARAGRAPH.LEFT
    return heading

def add_paragraph(doc, text, bold=False):
    """Add paragraph dengan formatting"""
    para = doc.add_paragraph(text)
    if bold:
        para.runs[0].bold = True
    return para

def add_bullet(doc, text):
    """Add bullet point"""
    return doc.add_paragraph(text, style='List Bullet')

def main():
    print("Generating DOCX report...")
    
    # Create document
    doc = Document()
    
    # Setup page margins
    sections = doc.sections
    for section in sections:
        section.top_margin = Inches(1)
        section.bottom_margin = Inches(1)
        section.left_margin = Inches(1)
        section.right_margin = Inches(1)
    
    # === COVER ===
    title = doc.add_heading('LAPORAN ANALISIS PROYEK', 0)
    title.alignment = WD_ALIGN_PARAGRAPH.CENTER
    
    title2 = doc.add_heading('DIKAMPUS AJA', 0)
    title2.alignment = WD_ALIGN_PARAGRAPH.CENTER
    
    subtitle = doc.add_paragraph('Platform Digital Marketplace Kampus')
    subtitle.alignment = WD_ALIGN_PARAGRAPH.CENTER
    
    subtitle2 = doc.add_paragraph('Sistem Pemesanan Kuliner & Layanan Fotokopi Online')
    subtitle2.alignment = WD_ALIGN_PARAGRAPH.CENTER
    
    doc.add_page_break()
    
    # === 1. RINGKASAN EKSEKUTIF ===
    add_heading(doc, '1. RINGKASAN EKSEKUTIF', 1)
    
    add_paragraph(doc, 'Dikampus Aja adalah platform marketplace digital berbasis web yang dirancang khusus untuk ekosistem kampus. Platform ini mengintegrasikan layanan pemesanan kuliner (makanan & minuman), layanan fotokopi/print dokumen, dan penjualan produk mahasiswa dalam satu sistem terpadu.')
    
    add_paragraph(doc, 'Tujuan utama platform adalah mengurangi waktu antrean mahasiswa saat jam istirahat, memberikan kemudahan pemesanan online, dan meningkatkan efisiensi operasional tenant kampus.')
    
    # === 2. DESKRIPSI SISTEM ===
    add_heading(doc, '2. DESKRIPSI SISTEM', 1)
    
    add_heading(doc, '2.1 Latar Belakang', 2)
    add_paragraph(doc, 'Mahasiswa sering menghadapi masalah waktu istirahat yang terbatas (20-30 menit) namun harus antre panjang di kantin. Proses fotokopi dokumen juga memakan waktu dan sering terkendala keharusan membawa flashdisk yang rawan virus. Dikampus Aja hadir sebagai solusi digitalisasi layanan kampus untuk mengatasi permasalahan tersebut.')
    
    add_heading(doc, '2.2 Target Pengguna', 2)
    add_bullet(doc, 'Mahasiswa - sebagai konsumen utama yang memesan produk dan layanan')
    add_bullet(doc, 'Tenant/Pemilik Warung - sebagai penjual yang mengelola produk dan pesanan')
    add_bullet(doc, 'Petugas Fotokopi - sebagai penyedia layanan print/fotokopi dokumen')
    add_bullet(doc, 'Admin Kampus - sebagai pengelola sistem dan verifikator tenant')
    
    # === 3. FITUR UTAMA ===
    add_heading(doc, '3. FITUR-FITUR SISTEM', 1)
    
    add_heading(doc, '3.1 Fitur untuk Mahasiswa', 2)
    add_bullet(doc, 'Registrasi dan login akun mahasiswa')
    add_bullet(doc, 'Browsing produk berdasarkan kategori (Makanan, Minuman, Snack, ATK, Produk Mahasiswa)')
    add_bullet(doc, 'Pencarian produk dan tenant')
    add_bullet(doc, 'Keranjang belanja dengan multiple item dari satu tenant')
    add_bullet(doc, 'Checkout dan pemesanan dengan catatan khusus')
    add_bullet(doc, 'Tracking status pesanan (Menunggu → Diproses → Siap Diambil → Selesai)')
    add_bullet(doc, 'Upload file untuk layanan fotokopi/print online')
    add_bullet(doc, 'Pemilihan jenis layanan print (Hitam Putih, Warna, Fotokopi, Jilid, Scan)')
    add_bullet(doc, 'Riwayat pesanan makanan dan print')
    
    add_heading(doc, '3.2 Fitur untuk Tenant/Penjual', 2)
    add_bullet(doc, 'Registrasi tenant dengan verifikasi admin')
    add_bullet(doc, 'Dashboard statistik pesanan (baru, diproses, selesai)')
    add_bullet(doc, 'Manajemen produk (tambah, edit, hapus, upload foto)')
    add_bullet(doc, 'Manajemen stok produk')
    add_bullet(doc, 'Update status pesanan real-time')
    add_bullet(doc, 'Profil tenant (nama, deskripsi, lokasi, foto, status buka/tutup)')
    add_bullet(doc, 'Kategori tenant (Warung, Kantin, Usaha Mahasiswa, Fotokopi/Print)')
    
    add_heading(doc, '3.3 Fitur untuk Petugas Fotokopi', 2)
    add_bullet(doc, 'Dashboard pesanan print/fotokopi masuk')
    add_bullet(doc, 'Download file yang diunggah mahasiswa')
    add_bullet(doc, 'Update estimasi harga berdasarkan file')
    add_bullet(doc, 'Update status pengerjaan print')
    add_bullet(doc, 'Manajemen layanan dan harga (Print HitPut, Print Warna, Fotokopi, Jilid, Scan)')
    
    add_heading(doc, '3.4 Fitur untuk Admin', 2)
    add_bullet(doc, 'Dashboard statistik sistem (total user, tenant, produk, pesanan)')
    add_bullet(doc, 'Verifikasi tenant baru (Approve/Reject)')
    add_bullet(doc, 'Manajemen kategori produk')
    add_bullet(doc, 'Manajemen user (mahasiswa, tenant, admin)')
    add_bullet(doc, 'Laporan transaksi dan pesanan')
    
    # === 4. ALUR SISTEM ===
    add_heading(doc, '4. ALUR SISTEM', 1)
    
    add_heading(doc, '4.1 Alur Pemesanan Makanan/Minuman', 2)
    for i, step in enumerate([
        'Mahasiswa login ke sistem',
        'Browse produk dari tenant yang diinginkan',
        'Tambahkan produk ke keranjang belanja',
        'Checkout pesanan dengan catatan (opsional)',
        'Pesanan masuk ke tenant dengan status "Menunggu"',
        'Tenant memproses pesanan → status "Diproses"',
        'Makanan siap → tenant ubah status "Siap Diambil"',
        'Mahasiswa ambil pesanan di lokasi tenant',
        'Tenant konfirmasi → status "Selesai"',
        'Pembayaran dilakukan saat pengambilan (Bayar saat mengambil pesanan)'
    ], 1):
        add_paragraph(doc, f'{i}. {step}')
    
    add_heading(doc, '4.2 Alur Layanan Fotokopi/Print', 2)
    for i, step in enumerate([
        'Mahasiswa login dan akses menu Fotokopi',
        'Upload file dokumen (PDF/DOCX/gambar)',
        'Pilih jenis layanan (Print Hitam Putih/Warna/Fotokopi/Jilid/Scan)',
        'Tentukan jumlah dan catatan khusus',
        'Submit pesanan print',
        'Petugas fotokopi terima notifikasi dan download file',
        'Petugas input estimasi harga dan ubah status "Diproses"',
        'Dokumen selesai dicetak → status "Siap Diambil"',
        'Mahasiswa ambil dokumen di loket fotokopi',
        'Petugas konfirmasi → status "Selesai"'
    ], 1):
        add_paragraph(doc, f'{i}. {step}')
    
    add_heading(doc, '4.3 Alur Registrasi Tenant Baru', 2)
    for i, step in enumerate([
        'Pemilik usaha register dengan role "Tenant"',
        'Isi data tenant (nama usaha, jenis, lokasi, deskripsi)',
        'Upload foto tenant (opsional)',
        'Submit registrasi → status "Pending"',
        'Admin review data tenant di panel verifikasi',
        'Admin approve → status "Terverifikasi" (tenant bisa berjualan)',
        'Admin reject → status "Ditolak" (tenant tidak bisa berjualan)',
        'Tenant terverifikasi dapat menambah produk dan menerima pesanan'
    ], 1):
        add_paragraph(doc, f'{i}. {step}')
    
    # === 5. STRUKTUR DATABASE ===
    add_heading(doc, '5. STRUKTUR DATABASE', 1)
    
    add_paragraph(doc, 'Database bernama "dikampus_aja" terdiri dari 7 tabel utama dengan relasi yang terstruktur:')
    
    add_heading(doc, '5.1 Tabel users', 2)
    add_paragraph(doc, 'Menyimpan data pengguna sistem dengan 4 role berbeda.')
    add_paragraph(doc, 'Kolom: id_user (PK), nama, username (unique), email (unique), password (hashed), role (enum: mahasiswa/tenant/fotokopi/admin), created_at')
    
    add_heading(doc, '5.2 Tabel tenants', 2)
    add_paragraph(doc, 'Menyimpan data tenant/penjual yang terdaftar.')
    add_paragraph(doc, 'Kolom: id_tenant (PK), id_user (FK→users), nama_tenant, jenis_tenant, deskripsi, lokasi, foto, buka (boolean), status_verifikasi (enum: pending/terverifikasi/ditolak), created_at')
    
    add_heading(doc, '5.3 Tabel categories', 2)
    add_paragraph(doc, 'Menyimpan kategori produk (Makanan, Minuman, Snack, ATK, Fotokopi, Produk Mahasiswa).')
    add_paragraph(doc, 'Kolom: id_kategori (PK), nama_kategori, created_at')
    
    add_heading(doc, '5.4 Tabel products', 2)
    add_paragraph(doc, 'Menyimpan produk yang dijual oleh tenant.')
    add_paragraph(doc, 'Kolom: id_produk (PK), id_tenant (FK→tenants), id_kategori (FK→categories), nama_produk, deskripsi, harga, stok, foto, status (enum: aktif/nonaktif), created_at')
    
    add_heading(doc, '5.5 Tabel orders', 2)
    add_paragraph(doc, 'Menyimpan data pesanan makanan/minuman mahasiswa.')
    add_paragraph(doc, 'Kolom: id_order (PK), id_user (FK→users), id_tenant (FK→tenants), total, catatan, status (enum: menunggu/diproses/siap_diambil/selesai/dibatalkan), metode_pembayaran, created_at')
    
    add_heading(doc, '5.6 Tabel order_details', 2)
    add_paragraph(doc, 'Menyimpan detail item dalam setiap pesanan.')
    add_paragraph(doc, 'Kolom: id_detail (PK), id_order (FK→orders, CASCADE), id_produk (FK→products), jumlah, harga, subtotal')
    
    add_heading(doc, '5.7 Tabel print_orders', 2)
    add_paragraph(doc, 'Menyimpan pesanan fotokopi/print dokumen.')
    add_paragraph(doc, 'Kolom: id_print (PK), id_user (FK→users), id_tenant (FK→tenants), nama_file, jenis_layanan, jumlah, catatan, estimasi_harga, status, created_at')
    
    add_heading(doc, '5.8 Tabel print_services', 2)
    add_paragraph(doc, 'Menyimpan jenis layanan print/fotokopi dan harganya.')
    add_paragraph(doc, 'Kolom: id_layanan (PK), id_tenant (FK→tenants, CASCADE), nama_layanan, harga, aktif (boolean)')
    
    # === 6. TEKNOLOGI ===
    add_heading(doc, '6. TEKNOLOGI YANG DIGUNAKAN', 1)
    
    add_heading(doc, '6.1 Backend', 2)
    add_bullet(doc, 'PHP 8.3.14 - Server-side scripting')
    add_bullet(doc, 'MySQL 9.1.0 - Relational database management')
    add_bullet(doc, 'Session-based authentication')
    add_bullet(doc, 'Prepared statements untuk SQL injection prevention')
    add_bullet(doc, 'Password hashing dengan bcrypt (password_hash PHP)')
    
    add_heading(doc, '6.2 Frontend', 2)
    add_bullet(doc, 'HTML5 & CSS3 custom styling')
    add_bullet(doc, 'Responsive design untuk mobile dan desktop')
    add_bullet(doc, 'JavaScript untuk interaksi dinamis')
    
    add_heading(doc, '6.3 Server & Deployment', 2)
    add_bullet(doc, 'Apache Web Server (via XAMPP/WAMP)')
    add_bullet(doc, 'Local development environment')
    add_bullet(doc, 'File upload handling untuk gambar produk dan dokumen print')
    
    # === 7. KEAMANAN ===
    add_heading(doc, '7. ASPEK KEAMANAN', 1)
    
    add_bullet(doc, 'Password Hashing: Semua password di-hash menggunakan bcrypt dengan cost factor 10-12')
    add_bullet(doc, 'SQL Injection Prevention: Menggunakan prepared statements dengan bind parameter')
    add_bullet(doc, 'XSS Prevention: Output HTML di-escape dengan htmlspecialchars()')
    add_bullet(doc, 'File Upload Security: Validasi tipe file, ukuran maksimal 2MB, cek MIME type')
    add_bullet(doc, 'Session Management: Session-based authentication dengan role-based access control')
    add_bullet(doc, 'Authorization: Fungsi need() untuk memastikan user memiliki role yang sesuai')
    add_bullet(doc, 'Unique Constraints: Username dan email dijamin unique di database level')
    
    # === 8. REQUIREMENTS ===
    add_heading(doc, '8. KEBUTUHAN SISTEM (REQUIREMENTS)', 1)
    
    add_heading(doc, '8.1 Functional Requirements', 2)
    add_bullet(doc, 'FR-01: Sistem harus dapat mengelola 4 role pengguna')
    add_bullet(doc, 'FR-02: Mahasiswa dapat browse, search, dan order produk')
    add_bullet(doc, 'FR-03: Mahasiswa dapat upload file dan request layanan print/fotokopi')
    add_bullet(doc, 'FR-04: Tenant dapat mengelola produk (CRUD) dengan foto dan stok')
    add_bullet(doc, 'FR-05: Tenant dapat update status pesanan secara bertahap')
    add_bullet(doc, 'FR-06: Petugas fotokopi dapat download file, estimasi harga, dan proses print')
    add_bullet(doc, 'FR-07: Admin dapat verifikasi tenant baru (approve/reject)')
    add_bullet(doc, 'FR-08: Admin dapat mengelola kategori dan user')
    add_bullet(doc, 'FR-09: Sistem harus menampilkan status pesanan real-time')
    add_bullet(doc, 'FR-10: Sistem harus mendukung pembayaran saat pengambilan pesanan')
    
    add_heading(doc, '8.2 Non-Functional Requirements', 2)
    add_bullet(doc, 'NFR-01: Response time halaman < 3 detik untuk koneksi lokal')
    add_bullet(doc, 'NFR-02: Sistem harus responsive di desktop dan mobile')
    add_bullet(doc, 'NFR-03: Password harus ter-enkripsi dengan algoritma bcrypt')
    add_bullet(doc, 'NFR-04: Upload file maksimal 2MB untuk mencegah server overload')
    add_bullet(doc, 'NFR-05: Database menggunakan foreign key constraints untuk data integrity')
    add_bullet(doc, 'NFR-06: Sistem harus menggunakan charset UTF-8 untuk mendukung Bahasa Indonesia')
    
    # === 9. UI/UX ===
    add_heading(doc, '9. ANTARMUKA PENGGUNA (UI/UX)', 1)
    
    add_heading(doc, '9.1 Desain Visual', 2)
    add_paragraph(doc, 'Website menggunakan desain modern dengan pendekatan editorial minimalis. Terdapat hero section dengan search bar prominent, trust badges, category chips, dan feature rows dengan layout alternating.')
    
    add_heading(doc, '9.2 Komponen UI Utama', 2)
    add_bullet(doc, 'Hero Section dengan search bar dan visual showcase')
    add_bullet(doc, 'Category filter chips untuk navigasi cepat')
    add_bullet(doc, 'Product cards dengan foto, nama, harga, dan stok')
    add_bullet(doc, 'Tenant cards dengan status buka/tutup')
    add_bullet(doc, 'Status badges berwarna untuk tracking')
    add_bullet(doc, 'Dashboard dengan statistik cards')
    add_bullet(doc, 'Data tables untuk manajemen')
    add_bullet(doc, 'FAQ accordion section')
    
    # === 10. STATUS IMPLEMENTASI ===
    add_heading(doc, '10. STATUS IMPLEMENTASI', 1)
    
    add_paragraph(doc, 'Sistem sudah dalam kondisi fully functional dengan fitur berikut terimplementasi:')
    
    add_bullet(doc, '✓ Sistem autentikasi dan otorisasi multi-role')
    add_bullet(doc, '✓ CRUD produk dengan upload gambar')
    add_bullet(doc, '✓ Keranjang belanja dan checkout')
    add_bullet(doc, '✓ Manajemen pesanan dengan status workflow')
    add_bullet(doc, '✓ Upload file dan layanan fotokopi online')
    add_bullet(doc, '✓ Dashboard untuk semua role user')
    add_bullet(doc, '✓ Verifikasi tenant oleh admin')
    add_bullet(doc, '✓ Search dan filter produk')
    add_bullet(doc, '✓ Responsive design untuk mobile')
    
    add_paragraph(doc, 'Data dummy: 11 user, 8 tenant terverifikasi, 16 produk aktif, sample transaksi.')
    
    # === 11. KELEBIHAN ===
    add_heading(doc, '11. KELEBIHAN SISTEM', 1)
    
    add_bullet(doc, 'Solusi Terintegrasi: Menggabungkan kuliner, fotokopi, dan marketplace dalam satu platform')
    add_bullet(doc, 'Hemat Waktu: Mahasiswa tidak perlu antre panjang')
    add_bullet(doc, 'Paperless Print: Upload file online tanpa flashdisk')
    add_bullet(doc, 'Verifikasi Resmi: Hanya tenant terverifikasi kampus yang bisa berjualan')
    add_bullet(doc, 'Real-time Status: Tracking pesanan lengkap')
    add_bullet(doc, 'Role-based Access: Dashboard sesuai kebutuhan')
    add_bullet(doc, 'Keamanan Terjaga: Implementasi security best practices')
    add_bullet(doc, 'Local First: Dirancang untuk ekosistem kampus Indonesia')
    
    # === 12. REKOMENDASI ===
    add_heading(doc, '12. REKOMENDASI PENGEMBANGAN LANJUTAN', 1)
    
    add_bullet(doc, 'Integrasi Payment Gateway (e-wallet, transfer bank)')
    add_bullet(doc, 'Notifikasi push/email saat status pesanan berubah')
    add_bullet(doc, 'Rating dan review produk/tenant')
    add_bullet(doc, 'Laporan penjualan dan analytics untuk tenant')
    add_bullet(doc, 'Export laporan ke PDF/Excel')
    add_bullet(doc, 'Sistem loyalty points atau voucher diskon')
    add_bullet(doc, 'API untuk integrasi mobile app')
    add_bullet(doc, 'Advanced search dengan filter harga dan rating')
    add_bullet(doc, 'QR Code untuk verifikasi pengambilan pesanan')
    
    # === 13. KESIMPULAN ===
    add_heading(doc, '13. KESIMPULAN', 1)
    
    add_paragraph(doc, 'Dikampus Aja adalah solusi digital marketplace yang komprehensif untuk mengatasi permasalahan waktu dan efisiensi di lingkungan kampus. Sistem ini berhasil mengintegrasikan tiga layanan utama dengan implementasi yang solid mencakup keamanan, role-based access control, dan user experience yang intuitif.')
    
    add_paragraph(doc, 'Dengan arsitektur database yang terstruktur, clean code dengan prepared statements, dan desain UI yang modern, sistem ini siap digunakan di lingkungan kampus lokal. Pengembangan lebih lanjut dapat fokus pada integrasi pembayaran online, notifikasi real-time, dan analytics.')
    
    add_paragraph(doc, 'Platform ini memiliki potensi besar untuk meningkatkan produktivitas mahasiswa, efisiensi operasional tenant, dan menciptakan ekosistem digital kampus yang lebih modern dan terkoneksi.')
    
    # Save document
    output_path = 'Laporan_Dikampus_Aja.docx'
    doc.save(output_path)
    
    print(f"✓ Laporan DOCX berhasil dibuat: {output_path}")
    print(f"  Total pages: ~{len(doc.sections)} sections")
    print(f"  Total paragraphs: {len(doc.paragraphs)}")

if __name__ == '__main__':
    main()
