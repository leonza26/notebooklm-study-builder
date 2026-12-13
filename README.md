# 📚 NotebookLM Study Builder — Antigravity & AI Agent Plugin

Plugin untuk AI Coding Agent (**Antigravity**, **Claude Code**, **Cursor**) yang menghasilkan **materi belajar terstruktur (.md)** siap unggah ke **Google NotebookLM** (Video Overview & Audio Overview) berdasarkan konteks proyek nyata Anda, lengkap dengan opsi sinkronisasi ke **Google Drive / Docs**.

---

## ✨ Fitur Utama
- **Project-Grounded:** Membaca konteks proyek nyata Anda (struktur kode, `docs/`, database) sehingga contoh kasus memakai entitas bisnis asli, bukan teori abstrak.
- **Format Ramah NotebookLM:** Disusun dengan alur *Hook Masalah $\rightarrow$ Jembatan Mental Model $\rightarrow$ Simulasi Angka Nyata $\rightarrow$ Terjemahan Skema Database & Aturan Anti-Bug $\rightarrow$ Kuis Refleksi*.
- **Prompt Fokus Siap Paste:** Memberikan teks instruksi khusus untuk fitur *Customize* di Video/Audio Overview NotebookLM agar narasinya pas untuk Software Engineer.
- **Integrasi Google Drive (Opsional):** Bisa digabungkan dengan plugin `gdocs`/`gdrive` untuk mengunggah materi langsung ke Google Drive agar tinggal di-*import* ke NotebookLM dalam 1 klik.

---

## 🚀 Cara Install (Untuk Anda & Teman Tim)

### 1. Clone ke Folder Plugin Antigravity
Buka PowerShell, lalu jalankan:
```powershell
git clone https://github.com/leonza26/notebooklm-study-builder.git "$HOME\.gemini\config\plugins\notebooklm-study-builder"
```
*(Atau jika dari repo lokal, jalankan `.\install-to-antigravity.ps1` / klik 2x `install.bat`).*

*(Untuk pengguna **Claude Code**, salin folder `skills/notebooklm-study-builder` ke `~/.claude/skills/notebooklm-study-builder`).*

### 2. Restart Antigravity
Tutup dan buka kembali Antigravity sekali agar skill **`notebooklm-study-builder`** aktif di seluruh proyek.

---

## 💬 Contoh Cara Pakai di Chat
> *"Gunakan **notebooklm-study-builder** untuk membuatkan Materi #2 tentang PPN Keluaran, PPN Masukan, dan struktur export Coretax berdasarkan proyek `siscom_ba` kita."*
