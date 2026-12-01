<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\Post;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class PostSeeder extends Seeder
{
    /**
     * Mengisi 10 berita contoh dengan gambar di 5 kategori (4 berita tampil di slider).
     */
    public function run(): void
    {
        $admin = User::where('email', 'admin@blog.test')->first() ?? User::firstOrFail();
        $categories = Category::pluck('id', 'slug');

        $items = [
            [
                'category_slug' => 'olahraga',
                'title' => 'Atlet Pelajar Raih Medali Emas Kejuaraan Renang',
                'excerpt' => 'Atlet Pelajar Raih Medali Emas Kejuaraan Renang. Baca selengkapnya.',
                'body' => "Atlet pelajar asal daerah berhasil mempersembahkan medali emas pada Kejuaraan Renang Nasional tingkat pelajar yang digelar di Jakarta.\n\nDalam nomor gaya bebas 100 meter putra, catatan waktu terbaik berhasil dipecahkan sejak babak penyisihan hingga partai final.\n\nPelatih tim menyampaikan bahwa pencapaian ini merupakan hasil latihan disiplin selama enam bulan terakhir dan dukungan penuh dari sekolah serta orang tua.",
                'is_featured' => false,
                'minutes_ago' => 10,
                'theme' => 'pool',
            ],
            [
                'category_slug' => 'teknologi',
                'title' => 'Startup Pertanian Perkenalkan Sensor Tanah Berbasis IoT',
                'excerpt' => 'Inovasi sensor tanah berbasis Internet of Things membantu petani memantau kelembapan dan nutrisi lahan secara real-time.',
                'body' => "Sebuah perusahaan rintisan di bidang agritech resmi memperkenalkan perangkat sensor tanah berbasis Internet of Things (IoT) untuk membantu petani meningkatkan produktivitas panen.\n\nPerangkat ini mampu mengukur kadar air, tingkat keasaman (pH), dan suhu tanah secara otomatis lalu mengirimkannya ke aplikasi ponsel.\n\nDengan data yang akurat, penggunaan pupuk dan irigasi dapat dihemat hingga 30 persen dibandingkan metode konvensional.",
                'is_featured' => true,
                'minutes_ago' => 20,
                'theme' => 'iot',
            ],
            [
                'category_slug' => 'ekonomi',
                'title' => 'Harga Kebutuhan Pokok Stabil Menjelang Akhir Tahun',
                'excerpt' => 'Pasokan pangan nasional terpantau aman sehingga harga sejumlah komoditas utama di pasar tradisional tetap terjaga.',
                'body' => "Kementerian terkait melaporkan bahwa harga bahan kebutuhan pokok di berbagai pasar tradisional terpantau stabil menjelang libur akhir tahun.\n\nKetersediaan stok beras, minyak goreng, gula pasir, dan telur ayam ras dipastikan mencukupi kebutuhan masyarakat hingga awal tahun mendatang.\n\nPemerintah daerah juga terus menggelar operasi pasar murah untuk menjaga daya beli masyarakat tetap kuat.",
                'is_featured' => true,
                'minutes_ago' => 30,
                'theme' => 'chart',
            ],
            [
                'category_slug' => 'olahraga',
                'title' => 'Tim Muda Daerah Juarai Turnamen Sepak Bola Antarprovinsi',
                'excerpt' => 'Tim Muda Daerah Juarai Turnamen Sepak Bola Antarprovinsi. Simak informasi selengkapnya di sini.',
                'body' => "Skuad sepak bola usia muda berhasil keluar sebagai juara pertama pada Turnamen Sepak Bola Antarprovinsi setelah menang tipis 2-1 di laga final.\n\nPertandingan berlangsung ketat sejak menit awal dengan jual beli serangan dari kedua kesebelasan.\n\nGol penentu kemenangan tercipta pada menit ke-82 lewat skema serangan balik cepat yang disambut sepakan keras ke pojok gawang.",
                'is_featured' => true,
                'minutes_ago' => 45,
                'theme' => 'pitch',
            ],
            [
                'category_slug' => 'ekonomi',
                'title' => 'UMKM Digital Tumbuh Pesat, Transaksi Daring Naik Dua Kali Lipat',
                'excerpt' => 'Pelaku usaha mikro, kecil, dan menengah semakin aktif memanfaatkan platform digital untuk menjangkau pasar yang lebih luas.',
                'body' => "Perkembangan ekosistem digital mendorong pertumbuhan signifikan bagi pelaku UMKM di berbagai daerah sepanjang tahun ini.\n\nData terbaru mencatat peningkatan transaksi daring hingga dua kali lipat dibandingkan periode yang sama tahun sebelumnya.\n\nPelatihan pemasaran digital dan kemudahan pembayaran QRIS menjadi faktor pendorong utama transformasi UMKM lokal.",
                'is_featured' => false,
                'minutes_ago' => 60,
                'theme' => 'growth',
            ],
            [
                'category_slug' => 'hiburan',
                'title' => 'Konser Musik Amal Galang Dana untuk Pendidikan Anak',
                'excerpt' => 'Ribuan penonton memadati gedung pertunjukan dalam konser musik amal bertajuk Nada untuk Masa Depan.',
                'body' => "Sejumlah musisi tanah air tampil bersama dalam konser musik amal guna menggalang dana bagi program beasiswa pendidikan anak di wilayah terpencil.\n\nAcara yang berlangsung meriah ini berhasil mengumpulkan donasi lebih dari lima ratus juta rupiah dari penjualan tiket dan sumbangan penonton.\n\nSeluruh dana yang terkumpul akan disalurkan untuk pembangunan perpustakaan mini dan pengadaan perlengkapan sekolah.",
                'is_featured' => false,
                'minutes_ago' => 90,
                'theme' => 'stage',
            ],
            [
                'category_slug' => 'nasional',
                'title' => 'Festival Budaya Nusantara Ramaikan Akhir Pekan di Ibu Kota',
                'excerpt' => 'Festival Budaya Nusantara Ramaikan Akhir Pekan di Ibu Kota. Simak informasi selengkapnya di sini.',
                'body' => "Ragam kesenian tradisional dari berbagai provinsi tampil memukau dalam gelaran Festival Budaya Nusantara yang berlangsung selama tiga hari di pusat kota.\n\nPengunjung dapat menyaksikan parade busana adat, pertunjukan tari daerah, hingga pameran kuliner khas Nusantara.\n\nPenyelenggara berharap kegiatan tahunan ini mampu menumbuhkan kecintaan generasi muda terhadap warisan budaya bangsa.",
                'is_featured' => true,
                'minutes_ago' => 120,
                'theme' => 'city',
            ],
            [
                'category_slug' => 'nasional',
                'title' => 'Wisata Pegunungan Jadi Pilihan Favorit Libur Panjang Akhir Tahun',
                'excerpt' => 'Wisata Pegunungan Jadi Pilihan Favorit Libur Panjang Akhir Tahun dengan udara sejuk dan pemandangan alam asri.',
                'body' => "Destinasi wisata kawasan pegunungan mencatat lonjakan kunjungan wisatawan sejak awal pekan menjelang masa libur panjang akhir tahun.\n\nUdara yang sejuk serta panorama alam yang hijau menjadi daya tarik utama bagi wisatawan keluarga maupun komunitas pendaki.\n\nPengelola kawasan wisata mengimbau pengunjung untuk selalu menjaga kebersihan lingkungan dan mematuhi rambu keselamatan.",
                'is_featured' => false,
                'minutes_ago' => 150,
                'theme' => 'mountain',
            ],
            [
                'category_slug' => 'teknologi',
                'title' => 'Kampus Terapkan Sistem Pembelajaran Digital Terintegrasi',
                'excerpt' => 'Sistem manajemen pembelajaran baru memudahkan mahasiswa mengakses materi kuliah, tugas, dan forum diskusi secara daring.',
                'body' => "Perguruan tinggi mulai mengadopsi sistem pembelajaran digital terintegrasi guna mendukung metode belajar hybrid di lingkungan akademik.\n\nMelalui satu portal terpadu, dosen dan mahasiswa dapat berbagi materi ajar, melakukan evaluasi kuis, serta memantau progres studi secara real-time.\n\nLangkah ini diharapkan meningkatkan efisiensi proses perkuliahan sekaligus menyiapkan lulusan yang adaptif terhadap teknologi.",
                'is_featured' => false,
                'minutes_ago' => 180,
                'theme' => 'circuit',
            ],
            [
                'category_slug' => 'hiburan',
                'title' => 'Film Dokumenter Karya Sineas Muda Raih Penghargaan Internasional',
                'excerpt' => 'Film dokumenter tentang pelestarian laut karya sineas muda Indonesia sukses mencuri perhatian juri festival film Asia.',
                'body' => "Sebuah film dokumenter pendek garapan komunitas sineas muda berhasil meraih penghargaan Film Dokumenter Terbaik dalam ajang festival film tingkat Asia.\n\nKarya tersebut mengangkat kisah keseharian masyarakat pesisir yang berjuang menjaga kelestarian terumbu karang di daerahnya.\n\nSutradara berharap prestasi ini memotivasi pembuat film muda lainnya untuk terus berkarya dengan mengangkat isu-isu lokal yang inspiratif.",
                'is_featured' => false,
                'minutes_ago' => 210,
                'theme' => 'cinema',
            ],
        ];

        Storage::disk('public')->makeDirectory('posts');

        foreach ($items as $item) {
            $slug = Str::slug($item['title']);
            $imagePath = 'posts/' . $slug . '.png';

            $this->generateBannerImage(
                Storage::disk('public')->path($imagePath),
                $item['theme']
            );

            Post::updateOrCreate(
                ['slug' => $slug],
                [
                    'category_id' => $categories[$item['category_slug']],
                    'user_id' => $admin->id,
                    'title' => $item['title'],
                    'excerpt' => $item['excerpt'],
                    'body' => $item['body'],
                    'image' => $imagePath,
                    'is_featured' => $item['is_featured'],
                    'is_published' => true,
                    'published_at' => now()->subMinutes($item['minutes_ago']),
                ]
            );
        }
    }

    /**
     * Membuat gambar banner 16:9 (1200x675) menggunakan GD agar setiap berita memiliki gambar valid.
     */
    private function generateBannerImage(string $fullPath, string $theme): void
    {
        $width = 1200;
        $height = 675;
        $img = imagecreatetruecolor($width, $height);
        imageantialias($img, true);

        $palettes = [
            'pitch' => [[16, 110, 48], [22, 138, 62], [255, 255, 255]],
            'city' => [[24, 24, 52], [225, 95, 65], [250, 204, 21]],
            'mountain' => [[125, 178, 214], [75, 115, 135], [240, 244, 248]],
            'pool' => [[56, 145, 215], [30, 110, 185], [253, 224, 71]],
            'iot' => [[15, 23, 62], [37, 99, 235], [56, 189, 248]],
            'chart' => [[241, 245, 249], [99, 102, 241], [225, 29, 72]],
            'growth' => [[240, 244, 255], [79, 70, 229], [16, 185, 129]],
            'stage' => [[30, 20, 45], [217, 70, 239], [251, 146, 60]],
            'circuit' => [[17, 24, 39], [14, 165, 233], [99, 102, 241]],
            'cinema' => [[24, 24, 27], [225, 29, 72], [251, 191, 36]],
        ];

        [$bg, $accent1, $accent2] = $palettes[$theme] ?? $palettes['iot'];

        // Latar gradasi vertikal
        for ($y = 0; $y < $height; $y++) {
            $ratio = $y / $height;
            $r = (int) ($bg[0] + ($accent1[0] - $bg[0]) * $ratio * 0.45);
            $g = (int) ($bg[1] + ($accent1[1] - $bg[1]) * $ratio * 0.45);
            $b = (int) ($bg[2] + ($accent1[2] - $bg[2]) * $ratio * 0.45);
            $lineColor = imagecolorallocate($img, max(0, min(255, $r)), max(0, min(255, $g)), max(0, min(255, $b)));
            imageline($img, 0, $y, $width, $y, $lineColor);
        }

        $c1 = imagecolorallocate($img, $accent1[0], $accent1[1], $accent1[2]);
        $c2 = imagecolorallocate($img, $accent2[0], $accent2[1], $accent2[2]);
        $white = imagecolorallocatealpha($img, 255, 255, 255, 60);

        match ($theme) {
            'pitch' => (function () use ($img, $width, $height, $white, $c2) {
                imagesetthickness($img, 4);
                imagerectangle($img, 60, 40, $width - 60, $height - 40, $white);
                imageline($img, $width / 2, 40, $width / 2, $height - 40, $white);
                imageellipse($img, $width / 2, $height / 2, 180, 180, $white);
                imagefilledellipse($img, (int) ($width * 0.72), (int) ($height * 0.54), 56, 56, $c2);
            })(),
            'city' => (function () use ($img, $width, $height, $c2) {
                $dark = imagecolorallocate($img, 18, 22, 38);
                $buildings = [[80, 320, 180], [210, 260, 140], [380, 200, 190], [600, 280, 160], [790, 210, 210], [1030, 300, 120]];
                foreach ($buildings as [$bx, $by, $bw]) {
                    imagefilledrectangle($img, $bx, $by, $bx + $bw, $height, $dark);
                    for ($wy = $by + 25; $wy < $height - 40; $wy += 35) {
                        for ($wx = $bx + 20; $wx < $bx + $bw - 20; $wx += 32) {
                            imagefilledrectangle($img, $wx, $wy, $wx + 12, $wy + 16, $c2);
                        }
                    }
                }
            })(),
            'mountain' => (function () use ($img, $width, $height, $c1, $c2) {
                $snow = imagecolorallocate($img, 245, 250, 255);
                imagefilledpolygon($img, [220, $height, 580, 150, 940, $height], 3, $c1);
                imagefilledpolygon($img, [510, 240, 580, 150, 650, 240, 605, 225, 580, 250, 555, 225], 6, $snow);
                imagefilledpolygon($img, [620, $height, 920, 240, 1180, $height], 3, $c2);
            })(),
            'pool' => (function () use ($img, $width, $height, $c2, $white) {
                imagefilledellipse($img, (int) ($width * 0.78), 160, 130, 130, $c2);
                imagesetthickness($img, 6);
                for ($y = 330; $y < $height; $y += 45) {
                    imageline($img, 0, $y, $width, $y + 18, $white);
                }
            })(),
            default => (function () use ($img, $width, $height, $c1, $c2, $white) {
                imagesetthickness($img, 4);
                for ($i = 0; $i < 6; $i++) {
                    $bx = 120 + $i * 170;
                    $bh = 160 + (($i * 97) % 280);
                    imagefilledrectangle($img, $bx, $height - $bh - 60, $bx + 90, $height - 60, $i % 2 === 0 ? $c1 : $c2);
                }
                imageellipse($img, 220, 180, 240, 240, $white);
                imageellipse($img, 960, 190, 300, 300, $white);
            })(),
        };

        imagepng($img, $fullPath);
        imagedestroy($img);
    }
}
