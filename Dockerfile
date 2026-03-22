# Obraz bazowy - Ubuntu w najnowszej wersji
FROM ubuntu:latest

# Dane autora
LABEL maintainer="Mitaszka <s101631@pollub.edu.pl>"

# Aktualizacja systemu i instalacja Apache2
# -y - instalacja automatyczna bez zapytania o potwierdzenie
# RUN apt-get update && apt-get install -y apache2

# Dodanie polecenia apt-get clean - usunięcie pobranych paczek instalacyjnych, niepotrzebnych po zakończeniu instalacji w celu oczyszczenia obrazu.
# Dodanie polecenia rm powoduje uniknięcie ściągnięcia plików tymczasowych, które są zbędne a sprawiają, że obraz zajmuje więcej miejsca na dysku
# Łączenie instrukcji run przy pomocy && sprawia, że tworzona jest jedna warstwa, co przyspiesza budowanie obrazu.
RUN apt-get update && apt-get install -y apache2 && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Kopiowanie strony do kontenera 
COPY index.html /var/www/html/index.html

# Informacja o porcie - użycie protokołu TCP
EXPOSE 80/tcp

# Uruchomienie Apache w trybie Foreground, aby proces nie przechodził w tło, zapobiegając tym samym wyłączeniu się kontenera.
CMD ["apachectl", "-D", "FOREGROUND"]