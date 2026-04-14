.model small
.code
org 100h

start:
    ; --- BAGIAN KODE (Instruksi) ---
    mov ah, 09h         ; Fungsi DOS untuk cetak string
    mov dx, offset data_ktp ; Ambil alamat teks secara otomatis
    int 21h             ; Panggil DOS

    mov ax, 4c00h       ; Keluar program dengan aman
    int 21h

    ; --- BAGIAN DATA (Teks) ---
    ; 0Dh, 0Ah adalah Enter (Carriage Return & Line Feed)
    data_ktp db "PROVINSI JAWA TENGAH", 0Dh, 0Ah
             db "KABUPATEN SEMARANG", 0Dh, 0Ah
             db "NIK : A11.2025.16309", 0Dh, 0Ah
             db "Nama : Renarta caylen", 0Dh, 0Ah
             db "Tempat/TGL Lahir : KAB SEMARANG, 22-12-2005", 0Dh, 0Ah
             db "Jenis Kelamin : LAKI-LAKI", 0Dh, 0Ah
             db "Alamat : JL. BUKIT MELATI NO.13", 0Dh, 0Ah
             db "RT/RW : 010/009", 0Dh, 0Ah
             db "Kel/Desa : LEREP", 0Dh, 0Ah
             db "Kecamatan : UNGARAN BARAT", 0Dh, 0Ah
             db "Agama : KATOLIK", 0Dh, 0Ah
             db "Status Perkawinan : Belum Kawin", 0Dh, 0Ah
             db "Pekerjaan : PELAJAR/MAHASISWI", 0Dh, 0Ah
             db "Kewarganegaraan : WNI", 0Dh, 0Ah
             db "Berlaku Hingga : SEUMUR HIDUP", 0Dh, 0Ah, 0Dh, 0Ah
             db "      SEMARANG", 0Dh, 0Ah
             db "      01-02-2023", 0Dh, 0Ah, "$"

end start