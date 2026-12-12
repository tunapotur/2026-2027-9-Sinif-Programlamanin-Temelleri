#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== İndeks Sınırlarına Çıkmak, Hatalı İndeks Değeri (IndexError)

Karakter dizisinde bulunmayan bir konuma indeksle erişilmeye çalışılırsa Python `IndexError` istisnası oluşturur. Dört karakterli `"OKUL"` metni için `4` ve `-5` indeksleri sınırların dışında olduğu için bu konumlara erişilirse `IndexError` oluşur. Bu tür hatalar `try-except` bloğunda yakalanır.

#kod-cikti(baslik: "Geçersiz İndeksin Yakalanması", columns: (30.5em, auto), baslik-yeri: "sag")[
```python
kelime = "OKUL"

print("Kelime:", kelime, "| Uzunluk:", len(kelime))
print("Geçerli pozitif indeksler: 0 -", len(kelime) - 1)

devam = True
while devam:
    try:
        indeks = int(input("İndeks giriniz: "))
        print("Seçilen karakter:", kelime[indeks])
        devam = False
    except IndexError as hata:
        print(type(hata).__name__ + ":", hata)
    except ValueError:
        print("Lütfen tam sayı giriniz.")

print("Son karakter:", kelime[-1])
print("Program çalışmaya devam ediyor.")
```
][
```text
Kelime: OKUL | Uzunluk: 4
Geçerli pozitif indeksler: 0 - 3
İndeks giriniz: 4
IndexError: string index out of range
İndeks giriniz: 2
Seçilen karakter: U
Son karakter: L
Program çalışmaya devam ediyor.
```
]
