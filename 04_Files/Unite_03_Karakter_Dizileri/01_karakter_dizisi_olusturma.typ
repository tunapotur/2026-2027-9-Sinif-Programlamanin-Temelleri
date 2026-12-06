#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

== Karakter Dizileri (string) Veri Tipi

=== Karakter Dizilerini Oluşturmak ve str() Fonksiyonu

Karakter dizisi (`string`, kısaca `str`), harflerden, rakamlardan, boşluklardan ve noktalama işaretlerinden oluşan metinsel verileri saklamak için kullanılır. Bir karakter dizisi, karakterlerin belirli bir sırayla yan yana gelmesiyle oluşur; örneğin `"Ada Lovelace"` ifadesi harflerden ve aradaki boşluk (` `) karakterinden oluşan bir metindir.

Python'da karakter dizileri tek tırnak (`'...'`) veya çift tırnak (`"..."`) arasına yazılarak oluşturulabilir. Hiç karakter içermeyen `""` ifadesine *boş karakter dizisi* denir ve uzunluğu `0`'dır. `input()` fonksiyonunun kullanıcıdan aldığı veri de sayısal görünse bile her zaman `str` türündedir.

`str()` fonksiyonu, kendisine verilen değerin metinsel karşılığını döndürür. Sayısal bir değer `str()` kullanılarak dönüştürülürse karakter dizisi hâline dönüşür ve bundan sonra bu değerle matematiksel işlem yapılamaz.

#kod-cikti(baslik: "Karakter Dizisi Oluşturma ve str() Dönüşümü", columns: (31.3em, auto), baslik-yeri: "sag")[
```python
okul = "Atatürk Anadolu Lisesi"
bos_metin = ""
yas = 15

print(okul)
print(type(okul))
print("Boş metnin uzunluğu:", len(bos_metin))

yas_metni = str(yas)
print(yas_metni, type(yas_metni))
print("Yaş: " + str(yas))
print("12 ve 5 metinlerinin birleşimi:", str(12) + str(5))
print("Sayısal toplam:", 12 + 5)
print("Ondalık sayı:", str(92.5), type(str(92.5)))
print("2026 yılı basamak sayısı:", len(str(2026)))
```
][
```text
Atatürk Anadolu Lisesi
<class 'str'>
Boş metnin uzunluğu: 0
15 <class 'str'>
Yaş: 15
12 ve 5 metinlerinin birleşimi: 125
Sayısal toplam: 17
Ondalık sayı: 92.5 <class 'str'>
2026 yılı basamak sayısı: 4
```
]

#not_block(title: "Önemli Fark:")[
  `str(25)` ifadesi `"25"` metnini üretirken `int("25")` ifadesi `25` tam sayısını üretir. Metinsel bir sayıyla aritmetik işlem yapılacaksa `int()` veya `float()`; sayı metne eklenecekse `str()` kullanılır.
]
