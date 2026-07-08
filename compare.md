# Skrypt `compare.sh`

Skrypt pozwalający na weryfikację zgodności kopii pliku z jego oryginałem przy użyciu sum kontrolnych SHA-256. Skrypt sprawdza, czy pliki zostały zmodyfikowane, usunięte lub dodane

## Uruchomienie skryptu
Formuła wywołania skryptu:
```bash
$ ./compare.sh <ścieżka_do_katalogu_referencyjnego> <ścieżka_do_katalogu_porównawczego>
```
Oba parametr y są wymagane.

## Nadanie uprawnień

```bash
$ chmod +x scan.sh
```

## Przykładowe wywołanie i wyniki

```
$ ./compare.sh /home/user/temp/Base /home/user/temp/Compare

Rozpoczynam szczegółowe porównywanie...
Katalog referencyjny: /home/user/temp/Base
Katalog do porównania: /home/user/temp/Compare
----------------------------------------
Plik: capture.pcapng
  Hash REF:  5aba84f8b19febef7500df496b31efcdbb6bb20f78cc2b4a8e8adadd31d171b5
  Hash COMP: 5aba84f8b19febef7500df496b31efcdbb6bb20f78cc2b4a8e8adadd31d171b5
  -> Wynik:  ZGODNY
----------------------------------------
Porównywanie zakończone.

```
