# Tugas T15 COA - Kasus A: Luas Bujur Sangkar
# Kelas IT-08-01, Kelompok 1
# Register: $s0,$s1,$s2 = masukan ; $s3 = luas ; $a1 = alamat teks kategori

        .data
head:  .asciiz "IT-08-01 Kelompok 1\nNama mahasiswa1  NIM_mhs1\nNama mahasiswa2  NIM_mhs2\nNama mahasiswa3  NIM_mhs3\nNama mahasiswa4  NIM_mhs4\n"
exit:  .asciiz "Untuk keluar dari program, masukkan angka 1001\n"
p1:    .asciiz "\nMasukkan Sisi 1 : "
p2:    .asciiz "\nMasukkan Sisi 2 : "
eNol:  .asciiz "Bilangan yang dimasukkan harus bilangan positif > 0!\n"
eSama: .asciiz "Bilangan yang dimasukkan nilainya harus sama!\n"
tLuas: .asciiz "Luas bujur sangkar : "
tKat:  .asciiz "\nKategori : "
kat1:  .asciiz "BUJUR SANGKAR KECIL\n"
kat2:  .asciiz "BUJUR SANGKAR SEDANG\n"
kat3:  .asciiz "BUJUR SANGKAR BESAR\n"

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
        beq   $v0, 1001, SELESAI  # kode keluar
        blez  $v0, SALAH          # tolak jika <= 0
        move  $s0, $v0          # simpan
        la    $a0, p2       # tampilkan perintah input
        li    $v0, 4
        syscall
        li    $v0, 5              # baca bilangan bulat
        syscall
        blez  $v0, SALAH          # tolak jika <= 0
        move  $s1, $v0          # simpan
        bne   $s0, $s1, E_eSama   # periksa syarat
        jr    $ra                 # semua masukan valid
E_eSama: la    $a0, eSama          # pesan syarat tidak terpenuhi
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
        blt   $s3, 500, KEMBALI    # luas < 500
        la    $a1, kat2
        blt   $s3, 1000, KEMBALI   # 500 <= luas < 1000
        la    $a1, kat3           # luas >= 1000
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
