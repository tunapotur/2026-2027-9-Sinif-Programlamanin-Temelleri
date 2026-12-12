#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== Karakter Dizisi Elemanlarına Erişmek (Pozitif ve Negatif İndeks)

Bir karakter dizisindeki her karakterin konumunu belirten tam sayıya *indeks* denir. Köşeli parantez içinde indeks yazılarak (`metin[indeks]`) o konumdaki karakter elde edilir. Erişilen sonuç, tek karakterden oluşsa da yine `str` türündedir; indeksleme işlemi asıl metni değiştirmez.

Pozitif indeksler soldan sağa doğru `0`'dan başlar. Negatif indeksler ise sondan başa doğru ilerler: `-1` son karakteri, `-2` sondan ikinci karakteri verir. Negatif indeksler özellikle uzunluğu önceden bilinmeyen bir metnin son karakterlerine ulaşmayı kolaylaştırır.

#icerik-tablo(
  tablo_baslik: "metin = \"PYTHON\" İçin İndeksler",
  sutunlar: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  sutun_basliklari: ([*Karakter*], [`P`], [`Y`], [`T`], [`H`], [`O`], [`N`],),
  icerik_hizalama: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  sutun_baslik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  dikey-bosluk: 4.1pt,
  boyut: 10pt,
  baslik-boyut: 11pt,
  [*Pozitif index*], [`0`], [`1`], [`2`], [`3`], [`4`], [`5`],
  [*Negatif index*], [`-6`], [`-5`], [`-4`], [`-3`], [`-2`], [`-1`],
)

#not_block()[
Boşluk ve noktalama işaretleri de karakter dizisinin elemanı olduğu için indeks hesabına dâhildir.\
Örneğin `"A B"` metninde `0`. indeks `A`, `1`. indeks boşluk, `2`. indeks ise `B` karakteridir.
]


#kod-cikti(baslik: "Pozitif ve Negatif İndeksle Erişim", columns: (30em, auto), baslik-yeri: "sol")[
```python
metin = "PYTHON"

print("İlk karakter:", metin[0])
print("İkinci karakter:", metin[1])
print("Dördüncü karakter:", metin[3])
print("Son karakter:", metin[-1])
print("Sondan ikinci karakter:", metin[-2])
print("Sondan dördüncü karakter:", metin[-4])
print("Son karakter:", metin[len(metin) - 1])
print("Erişilen değerin türü:", type(metin[0]))
```
][
```text
İlk karakter: P
İkinci karakter: Y
Dördüncü karakter: H
Son karakter: N
Sondan ikinci karakter: O
Sondan dördüncü karakter: T
Son karakterin diğer yazımı: N
Erişilen değerin türü: <class 'str'>
```
]
