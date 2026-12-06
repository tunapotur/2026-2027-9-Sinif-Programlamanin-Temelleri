#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== İndeks Sınırlarına Çıkmak, Hatalı İndeks Değeri (IndexError)

Karakter dizisinde bulunmayan bir konuma indeksle erişilmeye çalışılırsa Python `IndexError` istisnası oluşturur. Dört karakterli `"OKUL"` metni için geçerli pozitif indeksler `0, 1, 2, 3`; geçerli negatif indeksler `-4, -3, -2, -1`'dir. Dolayısıyla `4` ve `-5` indekslerinin ikisi de sınırların dışındadır.

Yakalanmayan bir `IndexError`, programın o satırda durmasına neden olur. Hatanın temel sebebi çoğunlukla uzunluk ile son indeksi karıştırmak veya kullanıcıdan alınan indeksin sınırlarını kontrol etmemektir. Aşağıdaki örnekte hata `try-except` ile yakalandığı için program son satıra ulaşabilir.

#kod-cikti(baslik: "Geçersiz İndeksin Yakalanması", columns: (30em, auto), baslik-yeri: "sag")[
```python
kelime = "OKUL"
print("Kelime:", kelime, "| Uzunluk:", len(kelime))
print("Geçerli pozitif indeksler: 0 -", len(kelime) - 1)

while True:
    try:
        indeks = int(input("İndeks giriniz: "))
        print("Seçilen karakter:", kelime[indeks])
        break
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

İndeksi kullanmadan önce sınır kontrolü yapmak da mümkündür. `indeks` değeri için `-len(metin) <= indeks < len(metin)` koşulu, hem pozitif hem de negatif geçerli indeksleri denetler. Ayrıca boş bir karakter dizisinde hiçbir geçerli indeks bulunmaz; `""[0]` ifadesi de `IndexError` üretir.

#not_block(title: "İndeksleme ve Dilimleme Farkı:")[
  Tek karakter erişiminde sınır dışı indeks `IndexError` verir. Dilimlemede ise sınırları aşan başlangıç veya bitiş değerleri çoğunlukla hata oluşturmaz; Python geçerli kısmı döndürür, uygun parça yoksa boş karakter dizisi verir.
]
