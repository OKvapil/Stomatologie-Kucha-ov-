#!/bin/sh
# Připraví složku k-nahrani/ jen se soubory, které patří na web.
# Její OBSAH (ne složka samotná) se nahraje přes FTP do složky www/ na hostingu WEDOS.
# Z HTML, CSS a JS odstraní komentáře (poznámky na veřejný web nepatří), originály se nemění.
set -e
cd "$(dirname "$0")/.."
rm -rf k-nahrani
mkdir k-nahrani
cp index.html osobni-udaje.html 404.html robots.txt sitemap.xml .htaccess k-nahrani/
cp -R assets k-nahrani/
find k-nahrani -name .DS_Store -delete
perl -0777 -i -pe 's{^[ \t]*<!--.*?-->[ \t]*\n}{}gms; s{[ \t]*<!--.*?-->}{}gs' k-nahrani/*.html
perl -0777 -i -pe 's{/\*.*?\*/}{}gs; s/[ \t]+$//mg; s/\n{2,}/\n/g' k-nahrani/assets/css/style.css k-nahrani/assets/js/script.js
# assets/leaflet/ se nečistí, licence knihovny v ní musí zůstat
if grep -rq "UPRAV" k-nahrani; then
  echo "POZOR: na webu zůstal nevyplněný text UPRAV:"; grep -rn "UPRAV" k-nahrani; exit 1
fi
echo "Hotovo: k-nahrani/ ($(find k-nahrani -type f | wc -l | tr -d ' ') souborů, $(du -sh k-nahrani | cut -f1 | tr -d ' '))"
echo "Pozor: .htaccess je skrytý soubor. Nahraj ho až po zapnutí HTTPS (postup v docs/SITEBOOK.md)."
