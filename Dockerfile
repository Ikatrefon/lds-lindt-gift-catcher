FROM nginx:alpine
COPY . /usr/share/nginx/html
# warianty = ten sam plik pod innymi adresami (JS wykrywa ścieżkę):
#   /nomusic.html = bez muzyki tła · /piano.html = podkład fortepianowy
#   /piano-intro.html = fortepian od ekranu startowego + duck w odliczaniu
#   /piano-tap.html   = jw. + ekran „Tap to Start" (muzyka gra już na ekranie startowym)
RUN cp /usr/share/nginx/html/index.html /usr/share/nginx/html/nomusic.html \
 && cp /usr/share/nginx/html/index.html /usr/share/nginx/html/piano.html \
 && cp /usr/share/nginx/html/index.html /usr/share/nginx/html/piano-intro.html \
 && cp /usr/share/nginx/html/index.html /usr/share/nginx/html/piano-tap.html \
 && cp /usr/share/nginx/html/fr.html /usr/share/nginx/html/fr-gift.html
# ⚠️ NIE USUWAC powyzszej linii z fr-gift.html. Zrodlem francuskiej jest WYLACZNIE
# fr.html; /fr-gift.html to tylko alias pod drugim adresem, bo kody QR wydane
# wczesniej (KRAJE/ARCHIWUM/qr-fr-gift.png i qr-fr-arkusz.png) prowadza wlasnie tam.
# Skasowanie tej linii zabiloby te kody. Od decyzji Alysse (2026-11-23) oba adresy
# serwuja identyczna gre, bo TIERS jest na stale false.
COPY default.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
