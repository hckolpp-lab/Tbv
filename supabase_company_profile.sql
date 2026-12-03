-- 1. Buat tabel layanan
create table if not exists layanan (
  id bigint generated always as identity primary key,
  ikon text,
  nama text not null,
  deskripsi text not null
);

-- 2. Buat tabel proyek
create table if not exists proyek (
  id bigint generated always as identity primary key,
  ikon text,
  nama text not null,
  deskripsi text not null
);

-- 3. Buat tabel pesan dari formulir kontak
create table if not exists pesan_kontak (
  id bigint generated always as identity primary key,
  nama text not null,
  email text not null,
  pesan text not null,
  dibuat_pada timestamptz default now()
);

-- 4. Aktifkan Row Level Security (RLS)
alter table layanan enable row level security;
alter table proyek enable row level security;
alter table pesan_kontak enable row level security;

-- 5. Pengunjung hanya boleh membaca layanan dan proyek
create policy "Publik dapat melihat layanan"
on layanan for select to anon using (true);

create policy "Publik dapat melihat proyek"
on proyek for select to anon using (true);

-- 6. Pengunjung boleh mengirim pesan, tetapi tidak boleh membaca pesan
create policy "Publik dapat mengirim pesan"
on pesan_kontak for insert to anon
with check (
  char_length(nama) between 1 and 80
  and char_length(email) between 3 and 120
  and char_length(pesan) between 1 and 1000
);

-- 7. Isi contoh layanan
insert into layanan (ikon, nama, deskripsi) values
('🌐', 'Instalasi Jaringan', 'Perencanaan dan pemasangan jaringan LAN/Wi-Fi untuk kantor maupun usaha.'),
('💻', 'Pembuatan Website', 'Pembuatan website profil perusahaan dan halaman informasi yang responsif.'),
('🛠️', 'IT Support', 'Bantuan perawatan komputer, pengecekan perangkat, dan pemecahan masalah IT.');

-- 8. Isi contoh proyek
insert into proyek (ikon, nama, deskripsi) values
('🏢', 'Jaringan Kantor', 'Contoh perancangan jaringan lokal untuk mendukung aktivitas kerja.'),
('🖥️', 'Website Company Profile', 'Contoh website profil usaha dengan tampilan responsif dan informatif.'),
('📡', 'Infrastruktur Wi-Fi', 'Contoh penataan akses jaringan nirkabel untuk area kerja.');
