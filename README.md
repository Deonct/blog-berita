# Portal Berita (`blog-berita`)

Aplikasi web **Portal Berita** berbasis **Laravel 12** yang menyediakan halaman publik untuk membaca berita berdasarkan kategori serta panel admin untuk mengelola kategori dan artikel berita.

## Fitur Utama

### Halaman Pengunjung
- **Beranda (`/`)**: Menampilkan berita pilihan dan daftar berita terbaru.
- **Detail Berita (`/berita/{slug}`)**: Halaman baca artikel lengkap.
- **Filter Kategori (`/kategori/{slug}`)**: Menampilkan berita berdasarkan kategori tertentu.

### Panel Admin (`/admin/*`)
- **Autentikasi & Otorisasi**: Menggunakan **Laravel Fortify** dan **Spatie Laravel Permission** (hanya user dengan role `admin` yang dapat mengakses panel admin).
- **Dashboard (`/admin/dashboard`)**: Ringkasan data admin.
- **Manajemen Kategori (`/admin/categories`)**: Tambah, ubah, dan hapus kategori berita.
- **Manajemen Berita (`/admin/posts`)**: Tambah, ubah, dan hapus artikel berita beserta gambar.

## Teknologi yang Digunakan

- **Backend**: PHP `^8.2`, Laravel `^12.0`, Laravel Fortify `^1.44`, Spatie Laravel Permission `^6.0`
- **Frontend**: Tailwind CSS `^4.0`, FlyonUI `^2.4`, Alpine.js `^3.17`, Vite `^6.0`
- **Database**: MySQL (`db_blog_berita`)

## Persyaratan Sistem

- PHP `>= 8.2` (ekstensi `gd` aktif jika ingin menjalankan `PostSeeder` untuk generate gambar contoh)
- Composer
- Node.js & npm
- MySQL / MariaDB

## Cara Instalasi & Menjalankan

1. **Clone repository**
   ```bash
   git clone https://github.com/Deonct/blog-berita.git
   cd blog-berita
   ```

2. **Install dependency PHP & JavaScript**
   ```bash
   composer install
   npm install
   npm run build
   ```

3. **Konfigurasi environment**
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```
   Sesuaikan konfigurasi database pada file `.env`:
   ```env
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=db_blog_berita
   DB_USERNAME=root
   DB_PASSWORD=
   ```

4. **Siapkan database**

   Buat database kosong bernama `db_blog_berita` di MySQL, lalu pilih salah satu cara berikut:

   - **Opsi A — Migration & Seeder (Disarankan)**
     ```bash
     php artisan migrate --seed
     php artisan db:seed --class=PostSeeder
     ```
   - **Opsi B — Import file SQL**
     Import file `database/db_blog_berita.sql` ke database `db_blog_berita` melalui phpMyAdmin, HeidiSQL, atau CLI:
     ```bash
     mysql -u root db_blog_berita < database/db_blog_berita.sql
     ```

5. **Buat storage link & jalankan server**
   ```bash
   php artisan storage:link
   php artisan serve
   ```
   Buka aplikasi di `http://127.0.0.1:8000`.

## Akun Default (Seeder)

| Role | Email | Password |
| :--- | :--- | :--- |
| Admin (`admin`) | `admin@blog.test` | `password` |
| User biasa (tanpa akses admin) | `user@blog.test` | `password` |

## Menjalankan Pengujian

```bash
php artisan test
```
