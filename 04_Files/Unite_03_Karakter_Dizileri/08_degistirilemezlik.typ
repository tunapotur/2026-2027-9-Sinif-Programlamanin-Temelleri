#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Karakter Dizileri Değiştirilemez (Immutable)

Karakter dizileri *değiştirilemez (immutable)* veri türleridir. Bir `str` oluşturulduktan sonra indeks kullanılarak içindeki bir karaktere yeni değer atanamaz. Örneğin `metin[0] = "A"` satırı listelerdeki eleman güncellemeye benzer görünse de karakter dizilerinde `TypeError` oluşturur.

Bir metnin değiştirilmiş biçimi gerektiğinde dilimleme, birleştirme veya karakter metotlarıyla *yeni bir karakter dizisi* oluşturulur. Oluşturulan bu yeni değer aynı değişkene atanabilir. Değişkenin yeni bir metni göstermesi, eski karakter dizisinin içinin değiştirildiği anlamına gelmez.

#kod-cikti(baslik: "Hatalı Atama ve Doğru Yöntem", columns: (30em, auto), baslik-yeri: "sag")[
```python
ad = "DENİZ"
print("Başlangıç:", ad)

try:
    ad[0] = "C"
except TypeError as hata:
    print(type(hata).__name__ + ":", hata)

yeni_ad = "C" + ad[1:]
print("Yeni metin:", yeni_ad)
print("Eski metin:", ad)
```
][
```text
Başlangıç: DENİZ
TypeError: 'str' object does not support item assignment
Yeni metin: CENİZ
Eski metin: DENİZ
```
]

`replace()`, `upper()` ve `strip()` gibi metotlar da asıl metni yerinde değiştirmez. `metin = metin.upper()` ile üretilen yeni değer aynı değişkene atanabilir ya da `yeni_metin = metin.upper()` ile yeni bir değişkende saklanabilir.

#not_block(title: "Temel Kural:")[
  Karakter dizileri değiştirilemez olduğu için eski metnin istenen parçaları kullanılarak yeni bir metin oluşturulabilir ya da aynı değişkene bu yeni metin atanabilir.
]
