# SENI Token (Sempak Sahroni)

Proyek ini adalah implementasi token kustom di Sui menggunakan Move Language. Token ini, yang diberi nama **Sempak Sahroni (SENI)**, dirancang untuk tujuan "digitalisasi jarahan Sahroni blockchain".

## Fitur Utama

- **Token Kustom**: Mengimplementasi aset digital yang sepenuhnya baru, bukan hanya sub-tipe dari aset lain.
- **Supply Terkendali**: Pemilik `TreasuryCap` memiliki kontrol eksklusif untuk mencetak (mint) token baru.
- **Metadata yang Tidak Dapat Diubah**: Nama, deskripsi, simbol, dan ikon token dibekukan setelah inisialisasi, memastikan identitas token tetap konsisten dan aman.
- **Fungsi Mint & Burn**: Memungkinkan pencetakan token baru (hanya oleh pemilik `TreasuryCap`) dan penghapusan token dari peredaran.

---

## Detail Token

- **Nama**: Sempak Sahroni
- **Simbol**: SENI
- **Deskripsi**: "Token untuk digitalisasi jarahan Sahroni blockchain"
- **Desimal**: 9 (mirip dengan standar desimal SUI)
- **Ikon**: Menggunakan URL gambar eksternal

---

## Struktur Modul

Kode ini terdiri dari satu modul utama: `kampus_token::kampus_coin`.

### Struct

- `KAMPUS_COIN`: Sebuah *one-time witness* yang digunakan untuk memastikan token hanya dapat diinisialisasi sekali.

### Fungsi

- `init(witness: KAMPUS_COIN, ctx: &mut TxContext)`:
  - Fungsi inisialisasi yang dijalankan saat kontrak pertama kali *deployed*.
  - Membuat `TreasuryCap` dan objek `Metadata` untuk token **SENI**.
  - Mentransfer `TreasuryCap` ke alamat deployer, memberikan mereka kontrol atas minting.
  - Membekukan (freeze) `Metadata`, membuatnya tidak dapat diubah.

- `public fun mint(treasury_cap: &mut TreasuryCap<KAMPUS_COIN>, amount: u64, recipient: address, ctx: &mut TxContext)`:
  - Memungkinkan pemilik `TreasuryCap` untuk mencetak sejumlah token baru (`amount`).
  - Token yang baru dicetak langsung dikirim ke `recipient`.

- `public fun burn(treasury_cap: &mut TreasuryCap<KAMPUS_COIN>, coin: Coin<KAMPUS_COIN>)`:
  - Memungkinkan token **SENI** dihancurkan, secara efektif mengurangi total suplai token.

---

## Cara Menggunakan

1.  **Deploy Modul**: Gunakan Sui CLI untuk melakukan *deployment* modul `kampus_coin.move` ke jaringan Sui.
    ```bash
    sui move build
    sui client publish --gas-budget 30000000 --json
    ```
2.  **Mencetak Token**: Setelah *deployment*, gunakan fungsi `mint` dari aplikasi terdesentralisasi (dApps) atau skrip klien untuk mencetak token **SENI** baru.
3.  **Membakar Token**: Gunakan fungsi `burn` untuk menghancurkan token.

## Catatan

Pastikan Anda memiliki `TreasuryCap` yang benar untuk dapat mencetak atau membakar token. *Ownership* dari `TreasuryCap` ini sangat penting dan harus dijaga dengan aman.
