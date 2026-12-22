# Stomatologie Kuchařová – web

Statický web pro https://stomatologiekucharova.cz

## Spuštění v počítači
`python3 -m http.server 8080` → http://localhost:8080

## Co kde upravit
| Co | Kde |
|---|---|
| Ceník, služby, pojišťovny, nepřítomnost | `index.html`, příslušná sekce |
| Telefon, e-mail | `index.html` (strukturovaná data nahoře, kontakt, patička), `osobni-udaje.html`, `404.html`, e-mail i v `assets/js/script.js` |
| Otevírací doba | `index.html` na více místech: popis v hlavičce, `og:description`, strukturovaná data, úvod, kontakt a patička; patička i v `osobni-udaje.html` |
| Poloha na mapě | `assets/js/script.js` (`position`) a `geo` v `index.html` |
| Osobní údaje | `osobni-udaje.html` (změnit i datum aktualizace) |

Po změně `style.css` nebo `script.js` zvyš číslo `?v=` u odkazů ve všech HTML. Po změně obsahu uprav `lastmod` v `sitemap.xml`.

## Nasazení
1. `./tools/pripravit-k-nahrani.sh` vytvoří složku `k-nahrani/` jen s veřejnými soubory.
2. Její obsah nahraj přes SFTP do složky `/www` na hostingu WEDOS (soubory s právy 644). Údaje k hostingu, DNS a mezipaměti jsou v `docs/SITEBOOK.md`.
