# Generate Laporan Proyek Dikampus Aja - DOCX
$outputPath = Join-Path $PSScriptRoot "Laporan_Dikampus_Aja.docx"

try {
    # Buat Word Application
    Write-Host "Membuat Word Application..." -ForegroundColor Cyan
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    
    Write-Host "Membuat dokumen baru..." -ForegroundColor Cyan
    $doc = $word.Documents.Add()
    $selection = $word.Selection
    
    Write-Host "Menulis konten..." -ForegroundColor Cyan
    
    # === COVER ===
    $selection.Style = "Title"
    $selection.TypeText("LAPORAN ANALISIS PROYEK")
    $selection.TypeParagraph()
    $selection.Style = "Title"
    $selection.TypeText("DIKAMPUS AJA")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Style = "Normal"
    $selection.TypeText("Platform Digital Marketplace Kampus")
    $selection.TypeParagraph()
    $selection.TypeText("Sistem Pemesanan Kuliner & Layanan Fotokopi Online")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # === 1. RINGKASAN EKSEKUTIF ===
    $selection.Style = "Heading 1"
    $selection.TypeText("1. RINGKASAN EKSEKUTIF")
    $selection.TypeParagraph()
    
    $selection.Style = "Normal"
    $selection.TypeText("Dikampus Aja adalah platform marketplace digital berbasis web yang dirancang khusus untuk ekosistem kampus. Platform ini mengintegrasikan layanan pemesanan kuliner, layanan fotokopi/print dokumen, dan penjualan produk mahasiswa dalam satu sistem terpadu.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.TypeText("Tujuan utama platform adalah mengurangi waktu antrean mahasiswa saat jam istirahat, memberikan kemudahan pemesanan online, dan meningkatkan efisiensi operasional tenant kampus.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # === 2. DESKRIPSI SISTEM ===
    $selection.Style = "Heading 1"
    $selection.TypeText("2. DESKRIPSI SISTEM")
    $selection.TypeParagraph()
    
    $selection.Style = "Heading 2"
    $selection.TypeText("2.1 Latar Belakang")
    $selection.TypeParagraph()
    
    $selection.Style = "Normal"
    $selection.TypeText("Mahasiswa sering menghadapi masalah waktu istirahat yang terbatas namun harus antre panjang di kantin. Proses fotokopi dokumen juga memakan waktu dan sering terkendala keharusan membawa flashdisk yang rawan virus. Dikampus Aja hadir sebagai solusi digitalisasi layanan kampus untuk mengatasi permasalahan tersebut.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Style = "Heading 2"
    $selection.TypeText("2.2 Target Pengguna")
    $selection.TypeParagraph()
    
    $selection.Style = "Normal"
    $selection.Range.ListFormat.ApplyBulletDefault()
    $selection.TypeText("Mahasiswa - sebagai konsumen utama yang memesan produk dan layanan")
    $selection.TypeParagraph()
    $selection.TypeText("Tenant/Pemilik Warung - sebagai penjual yang mengelola produk dan pesanan")
    $selection.TypeParagraph()
    $selection.TypeText("Petugas Fotokopi - sebagai penyedia layanan print/fotokopi dokumen")
    $selection.TypeParagraph()
    $selection.TypeText("Admin Kampus - sebagai pengelola sistem dan verifikator tenant")
    $selection.TypeParagraph()
    $selection.Range.ListFormat.RemoveNumbers()
    $selection.TypeParagraph()
    
    # === 3. FITUR UTAMA ===
    $selection.Style = "Heading 1"
    $selection.TypeText("3. FITUR-FITUR SISTEM")
    $selection.TypeParagraph()
    
    $selection.Style = "Heading 2"
    $selection.TypeText("3.1 Fitur untuk Mahasiswa")
    $selection.TypeParagraph()
    
    $selection.Style = "Normal"
    $selection.Range.ListFormat.ApplyBulletDefault()
    $selection.TypeText("Registrasi dan login akun mahasiswa")
    $selection.TypeParagraph()
    $selection.TypeText("Browsing produk berdasarkan kategori")
    $selection.TypeParagraph()
    $selection.TypeText("Pencarian produk dan tenant")
    $selection.TypeParagraph()
    $selection.TypeText("Keranjang belanja dengan multiple item dari satu tenant")
    $selection.TypeParagraph()
    $selection.TypeText("Checkout dan pemesanan dengan catatan khusus")
    $selection.TypeParagraph()
    $selection.TypeText("Tracking status pesanan real-time")
    $selection.TypeParagraph()
    $selection.TypeText("Upload file untuk layanan fotokopi/print online")
    $selection.TypeParagraph()
    $selection.TypeText("Pemilihan jenis layanan print")
    $selection.TypeParagraph()
    $selection.TypeText("Riwayat pesanan makanan dan print")
    $selection.TypeParagraph()
    $selection.Range.ListFormat.RemoveNumbers()
    $selection.TypeParagraph()
    
    Write-Host "Menyimpan dokumen..." -ForegroundColor Cyan
    $doc.SaveAs([ref]$outputPath, [ref]16)
    
    Write-Host "Menutup dokumen..." -ForegroundColor Cyan
    $doc.Close()
    $word.Quit()
    
    [System.Runtime.Interopservices.Marshal]::ReleaseComObject($selection) | Out-Null
    [System.Runtime.Interopservices.Marshal]::ReleaseComObject($doc) | Out-Null
    [System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
    [System.GC]::Collect()
    [System.GC]::WaitForPendingFinalizers()
    
    Write-Host "✓ Laporan berhasil dibuat: $outputPath" -ForegroundColor Green
}
catch {
    Write-Host "✗ Error: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Stack Trace: $($_.Exception.StackTrace)" -ForegroundColor Yellow
    
    # Jika Word COM gagal, coba buat RTF sebagai alternatif
    Write-Host "`nMencoba alternatif: membuat file RTF..." -ForegroundColor Cyan
    
    $rtfPath = Join-Path $PSScriptRoot "Laporan_Dikampus_Aja.rtf"
    
    $rtfContent = @"
{\rtf1\ansi\deff0
{\fonttbl{\f0 Calibri;}{\f1 Calibri;}}
{\colortbl;\red0\green0\blue0;}
{\stylesheet{\s0\sb240\sa120\keepn\b\f1\fs32 heading 1;}{\s1\sb120\sa120\keepn\b\f1\fs28 heading 2;}}

\pard\qc\sb240\sa240\b\fs48 LAPORAN ANALISIS PROYEK\par
\fs48 DIKAMPUS AJA\par
\b0\fs24\par
Platform Digital Marketplace Kampus\par
Sistem Pemesanan Kuliner & Layanan Fotokopi Online\par
\par

\pard\s0\sb240\sa120\b\fs32 1. RINGKASAN EKSEKUTIF\par
\pard\sb120\sa120\b0\fs24 Dikampus Aja adalah platform marketplace digital berbasis web yang dirancang khusus untuk ekosistem kampus. Platform ini mengintegrasikan layanan pemesanan kuliner, layanan fotokopi/print dokumen, dan penjualan produk mahasiswa dalam satu sistem terpadu.\par
\par
Tujuan utama platform adalah mengurangi waktu antrean mahasiswa saat jam istirahat, memberikan kemudahan pemesanan online, dan meningkatkan efisiensi operasional tenant kampus.\par
\par

\pard\s0\sb240\sa120\b\fs32 2. DESKRIPSI SISTEM\par
\pard\s1\sb120\sa120\b\fs28 2.1 Latar Belakang\par
\pard\sb120\sa120\b0\fs24 Mahasiswa sering menghadapi masalah waktu istirahat yang terbatas namun harus antre panjang di kantin. Dikampus Aja hadir sebagai solusi digitalisasi layanan kampus.\par
\par

\pard\s1\sb120\sa120\b\fs28 2.2 Target Pengguna\par
\pard\sb120\sa120\b0\fs24
{\pntext\f2\'B7\tab}{\*\pn\pnlvlblt\pnf2\pnindent0{\pntxtb\'B7}}\fi-360\li720 Mahasiswa - konsumen utama\par
{\pntext\f2\'B7\tab}Tenant/Pemilik Warung - penjual\par
{\pntext\f2\'B7\tab}Petugas Fotokopi - penyedia layanan print\par
{\pntext\f2\'B7\tab}Admin Kampus - pengelola sistem\par
\pard\par

\pard\s0\sb240\sa120\b\fs32 3. FITUR-FITUR SISTEM\par
\pard\s1\sb120\sa120\b\fs28 3.1 Fitur untuk Mahasiswa\par
\pard\sb120\sa120\b0\fs24
{\pntext\f2\'B7\tab}{\*\pn\pnlvlblt\pnf2\pnindent0{\pntxtb\'B7}}\fi-360\li720 Registrasi dan login\par
{\pntext\f2\'B7\tab}Browse produk by kategori\par
{\pntext\f2\'B7\tab}Search produk dan tenant\par
{\pntext\f2\'B7\tab}Keranjang belanja\par
{\pntext\f2\'B7\tab}Checkout dengan catatan\par
{\pntext\f2\'B7\tab}Tracking status pesanan\par
{\pntext\f2\'B7\tab}Upload file fotokopi\par
\pard\par
}
"@
    
    $rtfContent | Out-File -FilePath $rtfPath -Encoding ASCII
    Write-Host "✓ File RTF alternatif dibuat: $rtfPath" -ForegroundColor Green
    Write-Host "  Buka file RTF dengan Microsoft Word, lalu Save As DOCX" -ForegroundColor Yellow
}
