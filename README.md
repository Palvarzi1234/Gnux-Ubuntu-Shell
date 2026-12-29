# webtop-ubuntu2604-xfce

Ubuntu 26.04 + XFCE di browser, dengan Chromium, Firefox, Brave, unrar, Xarchiver, dan
[Mister Download Manager](https://github.com/anefzaoui/misterdownloadmanager).
Berbasis [LinuxServer Webtop](https://github.com/linuxserver/docker-webtop).

## Menjalankan

```bash
DURATION=1h bash startlinux.sh      # Cloud Shell: Web Preview port 3001
docker compose up -d --build        # PC: http://localhost:3001
```

Build pertama butuh beberapa menit.

## Catatan

- Login dan pengaturan tersimpan di `~/webtop-ubuntu2604-xfce` (atau `./config` untuk Compose). Jangan dibagikan atau di-commit.
- Brave dijalankan dengan `--no-sandbox`; hindari membuka situs yang tidak tepercaya.
- Port hanya terbuka di localhost. Jangan dibuka ke jaringan tanpa password.
- Ekstensi MDM dipasang sendiri dari toko ekstensi di tiap browser.
