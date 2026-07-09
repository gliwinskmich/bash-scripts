# O projekcie

Zestaw skryptów ułatwiającyc pracę z plikami otrzymywanymi z nieznanych źródłeł oraz pozwalających na weryfikację integralności plików.

Zawiera:
1. Skrypt `compare.sh`
2. Skrypt `scan.sh`

## 1. Skrypt `compare.sh`

Skrypt pozwalający na weryfikację zgodności kopii pliku z jego oryginałem przy użyciu sum kontrolnych SHA-256. Skrypt sprawdza, czy pliki zostały zmodyfikowane, usunięte lub dodane

## Uruchomienie skryptu
Formuła wywołania skryptu:
```bash
$ ./compare.sh <ścieżka_do_katalogu_referencyjnego> <ścieżka_do_katalogu_porównawczego>
```
Oba parametry są wymagane.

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

## 2. Skrypt `scan.sh`

Skrypt pozwalający na wykrycie celowej zmiany rozszerzenia pliku w jego nazwie. Wykorzystuje on narzędzie `file`, które automatycznie sprawdza tzw. "magic numbers" (sygnatury plików) i porównuje je z rzeczywistą zawartością, niezależnie od rozszerzenia. Plik, który w systemie przedstawia się jako np. plik PDF w rzeczywistości może być szkodliwym plikiem wykonywalnym.

## Uruchomienie skryptu
Formuła wywołania skryptu:
```bash
$ ./scan.sh <ścieżka_do_katalogu> <parametr_only>
```
Parametr `only` jest opcjonalnym parametrem, który powoduje wyświetlenie wyłącznie plików uznanych za podejrzane (dla czytelności wyników).

## Nadanie uprawnień

```bash
$ chmod +x scan.sh
```

## Przykładowe wywołania i wyniki

Z jednym parametrem:
```bash
$ ./scan.sh /home/user/Downloads
```
```bash
$ ./skan.sh /home/user/temp

Rozpoczynam skanowanie katalogu: /home/user/temp
Tryb filtru: Wyświetlam WSZYSTKIE pliki.
--------------------------------------------------
    [OK]     - /home/user/temp/index.html
    [OK]     - /home/user/temp/capture.pcapng
    [OK]     - /home/user/temp/model.txt
    [OK]     - /home/user/temp/dane.csv
[PODEJRZANY] - /home/user/temp/ticket.pdf (Typ: application/x-sharedlib, Rozszerzenie: .exe)
--------------------------------------------------
Skanowanie zakończone.
Przeanalizowano plików: 5
Znaleziono podejrzanych: 1

```
Z dwoma parametrami:
```bash
$ ./skan.sh /home/user/temp only

Rozpoczynam skanowanie katalogu: /home/user/temp
Tryb filtru: Wyświetlam WYŁĄCZNIE pliki podejrzane.
--------------------------------------------------
[PODEJRZANY] - /home/user/temp/ticket.pdf (Typ: application/x-sharedlib, Rozszerzenie: .exe)
--------------------------------------------------
Skanowanie zakończone.
Przeanalizowano plików: 5
Znaleziono podejrzanych: 1

```
## Formaty plików weryfikowane przez skrypt
-   **`.jpg` / `.jpeg`** – sprawdzane pod kątem zgodności z formatem JPEG.
-   **`.png`** – sprawdzane pod kątem formatu Portable Network Graphics.
-   **`.gif`** – sprawdzane pod kątem formatu Graphics Interchange Format.
-   **`.pdf`** – weryfikacja dokumentów Adobe PDF.
-   **`.docx`** – nowoczesne dokumenty tekstowe Microsoft Word (standard OpenXML).
-   **`.xlsx`** – nowoczesne arkusze kalkulacyjne Microsoft Excel.
-   **`.ods`** – arkusze kalkulacyjne OpenDocument (np. z programów LibreOffice/OpenOffice).
-   **`.md` / `.markdown`** – pliki tekstowe formatu Markdown.
-   **`.zip`** – skrypt weryfikuje czyste archiwa ZIP oraz dopuszcza tu formaty `.docx`, `.xlsx` i `.ods`, ponieważ technicznie są one również spakowanymi plikami ZIP.
-   **`.tar`** – tradycyjne archiwa taśmowe systemów Unix/Linux.
-   **`.gz` / `.tgz`** – pliki i archiwa skompresowane algorytmem Gzip.
-   **`.html` / `.htm`** – strony internetowe i dokumenty hipertekstowe.
-   **`.exe`** – pliki wykonywalne systemów Windows i DOS.
-   **`.dll`** – biblioteki dynamiczne systemu Windows.
-   **`.so`** – biblioteki współdzielone (Shared Object) systemu Linux.
-   **`.bin`** – ogólne pliki binarne kodu maszynowego.

Skrypt może być uzupełniany o kolejne rozszerzenia.
