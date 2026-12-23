# Tugas T15 COA - Kasus B: Luas Persegi Panjang
# Kelas IT-08-01, Kelompok 1
# Register: $s0,$s1,$s2 = masukan ; $s3 = luas ; $a1 = alamat teks kategori

        .data
head:  .asciiz "IT-08-01 Kelompok 1\nNama mahasiswa1  NIM_mhs1\nNama mahasiswa2  NIM_mhs2\nNama mahasiswa3  NIM_mhs3\nNama mahasiswa4  NIM_mhs4\n"
exit:  .asciiz "Untuk keluar dari program, masukkan angka 2002\n"
p1:    .asciiz "\nMasukkan Panjang : "
p2:    .asciiz "\nMasukkan Lebar : "
eNol:  .asciiz "Bilangan yang dimasukkan harus bilangan positif > 0!\n"
eBeda: .asciiz "Bilangan yang dimasukkan nilainya harus berbeda!\n"
eBesar:.asciiz "Panjang harus lebih besar daripada lebar!\n"
tLuas: .asciiz "Luas persegi panjang : "
tKat:  .asciiz "\nKategori : "
kat1:  .asciiz "PERSEGI PANJANG KECIL\n"
kat2:  .asciiz "PERSEGI PANJANG SEDANG\n"
kat3:  .asciiz "PERSEGI PANJANG BESAR\n"

        .text
        .globl main
# ---------- PROGRAM UTAMA ----------
main:   la    $a0, head           # nama dan NIM anggota
        li    $v0, 4
        syscall
        la    $a0, exit           # petunjuk keluar
        li    $v0, 4
        syscall
ULANG:  jal   MASUKAN             # terima dan periksa bilangan
        jal   HITUNG              # hitung luas dan kategori
        jal   KELUARAN            # tampilkan hasil
        j     ULANG
SELESAI:li    $v0, 10             # akhiri program
        syscall

# ---------- PROSEDUR MASUKAN ----------
MASUKAN:
        la    $a0, p1       # tampilkan perintah input
        li    $v0, 4
        syscall
        li    $v0, 5              # baca bilangan bulat
        syscall
        beq   $v0, 2002, SELESAI  # kode keluar
        blez  $v0, SALAH          # tolak jika <= 0
        move  $s0, $v0          # simpan
        la    $a0, p2       # tampilkan perintah input
        li    $v0, 4
        syscall
        li    $v0, 5              # baca bilangan bulat
        syscall
        blez  $v0, SALAH          # tolak jika <= 0
        move  $s1, $v0          # simpan
        beq   $s0, $s1, E_eBeda   # periksa syarat
        blt   $s0, $s1, E_eBesar   # periksa syarat
        jr    $ra                 # semua masukan valid
E_eBeda: la    $a0, eBeda          # pesan syarat tidak terpenuhi
        j     PESAN
E_eBesar: la    $a0, eBesar          # pesan syarat tidak terpenuhi
        j     PESAN
SALAH:  la    $a0, eNol           # pesan bilangan <= 0
PESAN:  li    $v0, 4
        syscall
        j     MASUKAN             # ulangi input dari awal

# ---------- PROSEDUR HITUNG ----------
HITUNG:
        # perkalian dengan penjumlahan berulang
        li    $s3, 0              # hasil = 0
        move  $t0, $s1            # pencacah = pengali
KALI:   add   $s3, $s3, $s0       # hasil += bilangan yang dikali
        addi  $t0, $t0, -1        # pencacah - 1
        bgtz  $t0, KALI          # ulangi selama pencacah > 0
        la    $a1, kat1
        blt   $s3, 100, KEMBALI    # luas < 100
        la    $a1, kat2
        blt   $s3, 500, KEMBALI   # 100 <= luas < 500
        la    $a1, kat3           # luas >= 500
KEMBALI:jr    $ra

# ---------- PROSEDUR KELUARAN ----------
KELUARAN:
        la    $a0, tLuas
        li    $v0, 4
        syscall
        move  $a0, $s3            # cetak nilai luas
        li    $v0, 1
        syscall
        la    $a0, tKat
        li    $v0, 4
        syscall
        move  $a0, $a1            # cetak kategori
        li    $v0, 4
        syscall
        jr    $ra
