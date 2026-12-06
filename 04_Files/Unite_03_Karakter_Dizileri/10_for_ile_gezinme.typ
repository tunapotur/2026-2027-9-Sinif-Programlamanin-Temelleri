#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Karakter Dizileri Üzerinde for Döngüsü ile Gezinmek

Karakter dizileri sıralı yapılar olduğu için `for` döngüsüyle baştan sona kadar karakter karakter gezilebilir. `for karakter in metin:` yazımında döngü değişkeni her turda metindeki sıradaki karakteri alır. Yalnızca karakterlerin değeri gerektiğinde bu doğrudan gezinme biçimi en sade ve okunaklı yöntemdir.

Karakterle birlikte indeks numarası da gerekiyorsa `range(len(metin))` kullanılabilir. Bu yapı `0` ile `len(metin) - 1` arasındaki indeksleri üretir; karaktere `metin[indeks]` ile ulaşılır. Döngü içinde sayaç tutmak, belirli karakterleri saymak veya koşula uyan karakterlerden yeni metin oluşturmak mümkündür.

#kod-cikti(baslik: "Doğrudan ve İndeks Kullanarak Gezinme", columns: (30em, auto), baslik-yeri: "sag")[
```python
kelime = "KOD"

print("Doğrudan karakterler:")
for karakter in kelime:
    print(karakter)

print("İndeks ve karakter:")
for indeks in range(len(kelime)):
    print(f"{indeks}: {kelime[indeks]}")
```
][
```text
Doğrudan karakterler:
K
O
D
İndeks ve karakter:
0: K
1: O
2: D
```
]

Aşağıdaki örnekte her karakter sesli harfler metni içinde aranır. Koşul sağlandığında sayaç bir artırılır; döngü bittiğinde toplam sesli harf sayısı elde edilir. Buradaki `adet += 1` ifadesi `adet = adet + 1` ile aynı anlamdadır.

#kod-cikti(baslik: "Döngü ile Sesli Harf Sayma", columns: (30em, auto), baslik-yeri: "sag")[
```python
kelime = "programlama"
sesliler = "aeiou"
adet = 0

for karakter in kelime:
    if karakter in sesliler:
        adet += 1

print("Sesli harf sayısı:", adet)
```
][
```text
Sesli harf sayısı: 4
```
]

#not_block(title: "Yöntem Seçimi:")[
  Yalnızca karakter gerekiyorsa `for karakter in metin:`, indeks de gerekiyorsa `for indeks in range(len(metin)):` kullanın. Karakter dizisi değiştirilemez olduğu için döngüde `metin[indeks] = ...` ile güncelleme yapılamaz; sonuç ayrı bir metinde oluşturulmalıdır.
]
