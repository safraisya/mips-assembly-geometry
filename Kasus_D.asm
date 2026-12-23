# Tugas T15 COA - Kasus D: Luas Trapesium
# Kelas IT-08-01, Kelompok 1
# Register: $s0,$s1,$s2 = masukan ; $s3 = luas ; $a1 = alamat teks kategori

        .data
head:  .asciiz "IT-08-01 Kelompok 1\nNama mahasiswa1  NIM_mhs1\nNama mahasiswa2  NIM_mhs2\nNama mahasiswa3  NIM_mhs3\nNama mahasiswa4  NIM_mhs4\n"
exit:  .asciiz "Untuk keluar dari program, masukkan angka 4004\n"
p1:    .asciiz "\nMasukkan Sisi 1 : "
p2:    .asciiz "\nMasukkan Sisi 2 : "
p3:    .asciiz "\nMasukkan Tinggi : "
eNol:  .asciiz "Bilangan yang dimasukkan harus bilangan positif > 0!\n"
eBeda: .asciiz "Sisi 1 dan Sisi 2 nilainya harus berbeda!\n"
tLuas: .asciiz "Luas trapesium : "
tKat:  .asciiz "\nKategori : "
kat1:  .asciiz "TRAPESIUM KECIL\n"
kat2:  .asciiz "TRAPESIUM SEDANG\n"
kat3:  .asciiz "TRAPESIUM BESAR\n"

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
        beq   $v0, 4004, SELESAI  # kode keluar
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
        la    $a0, p3       # tampilkan perintah input
        li    $v0, 4
        syscall
        li    $v0, 5              # baca bilangan bulat
        syscall
        blez  $v0, SALAH          # tolak jika <= 0
        move  $s2, $v0          # simpan
        jr    $ra                 # semua masukan valid
E_eBeda: la    $a0, eBeda          # pesan syarat tidak terpenuhi
        j     PESAN
SALAH:  la    $a0, eNol           # pesan bilangan <= 0
PESAN:  li    $v0, 4
        syscall
        j     MASUKAN             # ulangi input dari awal

# ---------- PROSEDUR HITUNG ----------
HITUNG:
        # perkalian dengan penjumlahan berulang
        add   $t2, $s0, $s1       # sisi1 + sisi2
        li    $s3, 0              # hasil = 0
        move  $t0, $s2            # pencacah = pengali
KALI:   add   $s3, $s3, $t2       # hasil += bilangan yang dikali
        addi  $t0, $t0, -1        # pencacah - 1
        bgtz  $t0, KALI          # ulangi selama pencacah > 0
        li    $t1, 2
        div   $s3, $s3, $t1       # luas = (sisi1+sisi2) x tinggi / 2
        la    $a1, kat1
        blt   $s3, 200, KEMBALI    # luas < 200
        la    $a1, kat2
        blt   $s3, 700, KEMBALI   # 200 <= luas < 700
        la    $a1, kat3           # luas >= 700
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
