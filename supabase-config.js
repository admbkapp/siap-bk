// ============================================================================
//  KONFIGURASI SUPABASE — HANYA DIISI SEKALI OLEH SUPER ADMIN
// ----------------------------------------------------------------------------
//  Setelah file ini diisi & di-commit ke GitHub, SEMUA akun (Super Admin, Admin
//  Sekolah, Guru BK, dst.) di SEMUA perangkat akan LANGSUNG tersambung ke
//  database Supabase secara realtime — TANPA perlu mengatur apa pun di menu
//  Pengaturan Aplikasi.
//
//  Akun selain Super Admin tidak akan melihat kartu "Konfigurasi Database
//  Supabase" di menu Pengaturan (kartu itu otomatis disembunyikan untuk
//  mereka). Mereka cukup login, pakai, dan semua perubahan tersimpan realtime
//  ke database secara otomatis.
//
//  CARA ISI (super admin, sekali saja):
//    1. Buat project di https://supabase.com (gratis)
//    2. Buka SQL Editor di Supabase -> New Query
//    3. Tempel seluruh isi file "supabase_schema.sql" lalu klik Run
//    4. Buka Project Settings -> API, lalu salin:
//         - "Project URL"        -> tempel di bawah ini (url)
//         - "Publishable Key"    -> tempel di bawah ini (publishableKey)
//           (nama lama Supabase: "anon public key" — keduanya diterima)
//    5. Simpan file ini, commit & push ke GitHub. Selesai.
//
//  CATATAN KEAMANAN:
//    - "Publishable Key" (anon key) DIDESAIN untuk dibaca di sisi klien (browser).
//      Keamanan data dijaga oleh Row Level Security (RLS) pada tabel Supabase
//      (sudah diatur di file supabase_schema.sql), bukan oleh kerahasiaan key.
//    - JANGAN PERNAH taruh "service_role key" / "secret key" di file ini.
//      Hanya "Publishable Key" / "anon public" yang aman.
// ============================================================================

const SUPABASE_HARDCODED_CONFIG = {
    url: 'https://nwcwyuypvdpctmgeioeg.supabase.co',                 // contoh: 'https://nwcwyuypvdpctmgeioeg.supabase.co'
    publishableKey: 'sb_publishable_RKON7cdNEHyyGidVsHU0SA_m9MxWxDj',      // contoh: 'sb_publishable_RKON7cdNEHyyGidVsHU0SA_m9MxWxDj'
                             // (nama lama Supabase: anonKey — juga diterima)
    recordId: 'sman1nusantara_main'   // id unik penyimpanan untuk sekolah ini
};
