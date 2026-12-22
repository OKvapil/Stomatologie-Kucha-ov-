# CLAUDE.md – Stomatologie Kuchařová

Řiď se web systémem v Obsidian vaultu: `20 Weby pro klienty/Web systém/Web systém – přehled.md`.
Vault: `~/Downloads/Na Disk/Obsidian`. Karta klienta: `20 Weby pro klienty/Klienti/Klient – Stomatologie Kuchařová.md`.

- Design: `docs/DESIGN.md` · provoz, hosting a rozhodnutí: `docs/SITEBOOK.md` · běžné úpravy: `README.md`
- 🔒 Nic nevymýšlet (chybějící obsah = `UPRAV:`), žádná hesla v repu, česky, funkční na mobilu a přístupné.
- Statické HTML/CSS/JS bez build kroku. V JS používat jen komentáře `/* */` (balicí skript je maže).
- Nepřidávat služby třetích stran (písma, CDN, měření) bez úpravy textu v `osobni-udaje.html`.
- Patička je stejná v `index.html` i `osobni-udaje.html`, měnit v obou.

Lokální server: `python3 -m http.server 8080`
