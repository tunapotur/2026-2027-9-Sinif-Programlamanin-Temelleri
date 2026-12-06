#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

== Karakter Dizileri (string) Veri Tipi

=== Karakter Dizilerini Oluşturmak ve str() Fonksiyonu

Karakter dizisi (`string`, kısaca `str`), harflerden, rakamlardan, boşluklardan ve noktalama işaretlerinden oluşan metinsel verileri saklamak için kullanılır. Bir karakter dizisi, karakterlerin belirli bir sırayla yan yana gelmesiyle oluşur; `"1453"` değeri sayı değil, `1`, `4`, `5` ve `3` karakterlerinden oluşan bir metindir.

Python'da karakter dizileri tek tırnak (`'...'`) veya çift tırnak (`"..."`) arasına yazılarak oluşturulabilir. Hiç karakter içermeyen `""` ifadesine *boş karakter dizisi* denir ve uzunluğu `0`'dır. `input()` fonksiyonunun kullanıcıdan aldığı veri de sayısal görünse bile her zaman `str` türündedir.

`str()` fonksiyonu, kendisine verilen değerin metinsel karşılığını döndürür. Özellikle bir sayıyı metinle `+` operatörüyle birleştirmeden önce bu dönüşüm gerekir. Ancak `str()` sayısal işlem yapmayı sağlamaz; sayıya dönüştürülmüş bir metinle hâlâ toplama veya çarpma yapılamaz.

#kod-cikti(baslik: "Karakter Dizisi Oluşturma ve str() Dönüşümü", columns: (30em, auto), baslik-yeri: "sag")[
```python
okul = "Atatürk Anadolu Lisesi"
bos_metin = ""
yas = 15
puan = 92.5

print(okul)
print(type(okul))
print("Boş metnin uzunluğu:", len(bos_metin))

yas_metni = str(yas)
print(yas_metni, type(yas_metni))
print("Yaş: " + str(yas))
print("12 ve 5 metinlerinin birleşimi:", str(12) + str(5))
print("Ondalık sayı:", str(puan))
print("Mantıksal değer:", str(True))
```
][
```text
Atatürk Anadolu Lisesi
<class 'str'>
Boş metnin uzunluğu: 0
15 <class 'str'>
Yaş: 15
12 ve 5 metinlerinin birleşimi: 125
Ondalık sayı: 92.5
Mantıksal değer: True
```
]

#not_block(title: "Önemli Fark:")[
  `str(25)` ifadesi `"25"` metnini üretirken `int("25")` ifadesi `25` tam sayısını üretir. Metinsel bir sayıyla aritmetik işlem yapılacaksa `int()` veya `float()`; sayı metne eklenecekse `str()` kullanılır.
]
