-- ============================================================================
--  SIAP BK — SKEMA DATABASE SUPABASE (PENYIMPANAN REALTIME CLOUD)
-- ----------------------------------------------------------------------------
--  Cara pemakaian:
--  1. Login ke https://supabase.com dan buat project baru (gratis).
--  2. Buka menu "SQL Editor" -> "New query".
--  3. Tempel seluruh isi file ini, lalu klik "Run" (Ctrl+Enter).
--  4. Setelah sukses, aktifkan Realtime:
--     - Buka "Database" -> "Replication" (tab di dashboard Supabase)
--     - Pada bagian "supabase_realtime" publication, klik "0 tables" / tombol
--       toggle, lalu CEKLIS tabel "app_state" agar masuk publication.
--     (Skrip di bawah juga berusaha menambahkannya via SQL sebagai cadangan.)
--  5. Salin "Project URL" dan "anon public key" dari:
--     "Project Settings" -> "API".
--     Tempel keduanya di menu Pengaturan Aplikasi pada SIAP BK,
--     lalu klik "Test Koneksi" dan "Simpan Seluruh Pengaturan".
-- ============================================================================

-- 1) Buat tabel app_state jika belum ada.
--    Seluruh state aplikasi (users, students, violations, attendance, dll.)
--    disimpan sebagai satu dokumen JSON (payload) per record_id, sehingga
--    seluruh fitur otomatis tersimpan & sinkron realtime tanpa perlu banyak tabel.
create table if not exists public.app_state (
    id          uuid primary key default gen_random_uuid(),
    record_id   text not null unique,
    payload     jsonb not null default '{}'::jsonb,
    updated_at  timestamptz not null default now(),
    updated_by  text
);

-- 2) Aktifkan Row Level Security (wajib di Supabase) lalu buat policy anon
--    supaya aplikasi (di GitHub Pages) yang memakai anon key dapat baca & tulis.
--    CATATAN KEAMANAN: policy ini membuka akses penuh ke baris apa pun untuk
--    siapa pun yang memiliki anon key. Cukup aman untuk lingkungan internal
--    sekolah 1 instansi. Untuk multi-sekolah / produksi, gunakan Supabase Auth
--    dan perketat policy (filter berdasarkan auth.uid() atau row-level tenant).
alter table public.app_state enable row level security;

drop policy if exists "anon_all_app_state" on public.app_state;
create policy "anon_all_app_state"
    on public.app_state
    for all
    to anon, authenticated
    using (true)
    with check (true);

-- 3) Aktifkan Realtime untuk tabel app_state (postgres_changes).
--    Cara A (disarankan, via Dashboard): Database -> Replication ->
--    supabase_realtime -> centang tabel app_state.
--    Cara B (cadangan, via SQL): perintah di bawah. Jika sudah aktif, perintah
--    ini akan menimbulkan pesan "relation is already member" — aman diabaikan.
do $$
begin
    begin
        alter publication supabase_realtime add table public.app_state;
    exception
        when duplicate_object then
            raise notice 'Tabel app_state sudah ada di publication supabase_realtime.';
        when others then
            raise notice 'Info publication: %', sqlerrm;
    end;
end $$;

-- 4) Index untuk performa pencarian berdasarkan record_id (unik sekaligus index).
create index if not exists app_state_record_id_idx on public.app_state(record_id);

-- 5) Auto-update updated_at otomatis saat baris diubah (opsional, Supabase
--    sudah menyetel default now() saat insert; baris upsert akan membawa
--    updated_at baru dari aplikasi).
-- (Tidak ada trigger tambahan yang diperlukan.)

-- ============================================================================
--  SELESAI. Tabel app_state siap dipakai oleh SIAP BK.
--  Kembali ke aplikasi: isi Project URL & anon key di Pengaturan Aplikasi.
-- ============================================================================
