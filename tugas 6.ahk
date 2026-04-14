F3::
    SetKeyDelay, 60, 40 ; Sedikit lebih lambat agar DOSBox tidak tertinggal

    ; 1. Inisialisasi
    SendEvent mount c K:\kuliah\orakom\dosbox{Enter}
    SendEvent c:{Enter}
    SendEvent debugx{Enter}
    
    ; 2. Masuk mode Assemble di 100
    SendEvent a 100{Enter}
    
    ; --- BAGIAN KODE (Instruksi) ---
    SendEvent mov ah, 09{Enter}
    SendEvent mov dx, 10C{Enter}  ; Kita arahkan DX ke alamat teks (offset 10C)
    SendEvent int 21{Enter}
    SendEvent int 20{Enter}       ; Selesai dengan aman
    SendEvent {Enter}             ; Keluar sebentar dari mode assemble
    
    ; 3. Masukkan Data Teks di Alamat 10C
    SendEvent a 10C{Enter}
    ; Hapus tanda "$" di baris-baris tengah, ganti dengan tanda kutip penutup saja
    SendEvent db "PROVINSI JAWA TENGAH", 0D, 0A{Enter}
    SendEvent db "KABUPATEN SEMARANG", 0D, 0A{Enter}
    SendEvent db "NIK : A11.2025.16309", 0D, 0A{Enter}
    SendEvent db "Nama : Renarta caylen", 0D, 0A{Enter}
    SendEvent db "Tempat/TGL Lahir : KAB SEMARANG, 22-12-2005", 0D, 0A{Enter}
    SendEvent db "Jenis Kelamin : LAKI-LAKI", 0D, 0A{Enter}
    SendEvent db "Alamat : JL. BUKIT MELATI NO.13", 0D, 0A{Enter}
    SendEvent db "RT/RW : 010/009", 0D, 0A{Enter}
    SendEvent db "Kel/Desa : LEREP", 0D, 0A{Enter}
    SendEvent db "Kecamatan : UNGARAN BARAT", 0D, 0A{Enter}
    SendEvent db "Agama : KATOLIK", 0D, 0A{Enter}
    SendEvent db "Status Perkawinan : Belum Kawin", 0D, 0A{Enter}
    SendEvent db "Pekerjaan : PELAJAR/MAHASISWI", 0D, 0A{Enter}
    SendEvent db "Kewarganegaraan : WNI", 0D, 0A{Enter}
    SendEvent db "Berlaku Hingga : SEUMUR HIDUP", 0D, 0A{Enter}
    SendEvent db 0D, 0A, "      SEMARANG", 0D, 0A{Enter}
    ; Taruh tanda "$" HANYA di baris terakhir ini
    SendEvent db "      01-02-2023", 0D, 0A, "$" {Enter}
    SendEvent {Enter}

    ; 4. Jalankan
    SendEvent g{Enter}
return

^Esc::Reload