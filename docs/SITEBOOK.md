# Sitebook – Stomatologie Kuchařová

Provozní kniha webu. **Žádná hesla**, jen kde jsou uložená.

## Přehled
| | |
|---|---|
| Web | https://stomatologiekucharova.cz |
| Provozovatel | MDDr. Tereza Kuchařová, IČO 23940298 |
| Stav | živý na WEDOS od 22. 12. 2026 |
| Hosting | WEDOS/VEDOS Webhosting AI² LowCost, administrace client.vedos.hosting (přihlášení účtem WEDOS), platí do 22. 12. 2027 |
| Ochrana a HTTPS | WEDOS.protection stojí před hostingem a vystavuje certifikát; administrace client.wedos.global |
| DNS | WEDOS (ns.wedos.cz) |
| Repo | `OKvapil/Stomatologie-Kucha-ov-`, úpravy ve větvi `upravy` |
| Přístupy | UPRAV: kde jsou uložené |

## Hosting a DNS
- Soubory: SFTP `sftp.vedos.hosting`, port 22, složka `/www`. Klasické FTP tu není. `.vedos-404.php` je od hostingu, nechat.
- Nahrané soubory musí mít práva 644.
- WEDOS.protection → Origin server: přímá adresa hostingu, připojení HTTPS. Hodnota je nastavená v administraci; sem ji nepsat, repozitář je veřejný a dala by se jí obejít ochrana. Kdyby tam byla adresa ochrany (`185.8.237.x`), web hlásí „508 Loop detected“.
- DNS (client.wedos.com → DNS), TTL 300:
  - prázdný název, ALIAS → `stomatologiekucharova.cz.wedos.global`
  - `www`, CNAME → `stomatologiekucharova.cz.wedos.global`
  - TXT `google-site-verification` nechat, drží přístup do Search Console
- Při změně DNS nejdřív přidat nový záznam, teprve pak mazat starý. Smazání se projeví hned a prázdnou odpověď si některé DNS servery pamatují až hodinu.
- Ochrana drží HTML v mezipaměti asi 10 minut, CSS, JS a obrázky až 30 dní. Po nahrání případně WEDOS.protection → Vyprázdnit cache.
- Chyba 500 po změně `.htaccess` = nepovolený příkaz; přejmenovat ho a web zase poběží.

### Zbývá po přesunu
- [ ] V Search Console znovu odeslat `sitemap.xml`.
- [ ] Kolem 28. 12. 2026 vypnout GitHub Pages a smazat `CNAME` a `_config.yml`. Repozitář nechat.
- Návrat na GitHub, dokud Pages běží: A `185.199.108.153`, `.109.153`, `.110.153`, `.111.153` a `www` CNAME `okvapil.github.io`.

## Externí služby
- Mapové podklady: OpenStreetMap (jediná služba třetí strany na webu)
- Search Console: ověřeno přes DNS záznam
- Analytika a formuláře: žádné

## Čeká na potvrzení
- Logo města je obtažené z obrázku nízké kvality (`docs/zdroje/logo/znojmo-logo-original.webp`), barvy jsou odečtené z něj. Oficiální soubor má město na znojmocity.cz (Logotyp města Znojma, ZIP); až bude, nahradit `assets/img/znojmo-logo.svg`. Ověřit pravidla publicity ve smlouvě o dotaci.
- Text o osobních údajích: příjemci údajů, případné kamery nebo reklamní zprávy, odborná kontrola.

## Rozhodnutí
| Datum | Rozhodnutí | Proč |
|---|---|---|
| 2026-12-22 | Písmo a Leaflet uložené na webu | IP adresy návštěvníků nejdou Googlu a unpkg |
| 2026-12-22 | Poloha ordinace napevno | vyhledávání adresy přes Nominatim selhávalo |
| 2026-12-22 | Na web jde jen balíček `k-nahrani/` | bez zdrojů, poznámek a komentářů |

## Changelog
| Datum | Změna |
|---|---|
| 2026-12-22 | Oprava ceníku, blok o dotaci, nová patička, stránka o osobních údajích, 404, sitemap, robots, ikony, náhled odkazu, nová struktura složek |
| 2026-12-22 | Přesun z GitHub Pages na WEDOS |
