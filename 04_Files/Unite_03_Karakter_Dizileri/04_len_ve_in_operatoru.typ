#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== len() Fonksiyonu ve in Operatörü

`len(metin)` fonksiyonu, karakter dizisindeki karakterlerin toplam sayısını bir tam sayı olarak döndürür. Harflerin yanında boşluklar, rakamlar ve noktalama işaretleri de birer karakter sayılır. Boş metnin uzunluğu `0`, boş olmayan bir metnin son pozitif indeksi ise `len(metin) - 1` olur.

`in` operatörü, bir metnin başka bir metnin içinde bulunup bulunmadığını denetler ve `True` ya da `False` döndürür. Aranan ifade tek bir karakter olabileceği gibi birkaç karakterden oluşan bir alt metin de olabilir. `not in` ise aranan ifadenin bulunmadığı durumda `True` verir. Bu aramada büyük/küçük harf farkı önemlidir ve aranan karakterlerin metinde aralıksız, aynı sırayla bulunması gerekir.

#kod-cikti(baslik: "Uzunluk ve Alt Metin Kontrolü", columns: (30em, auto), baslik-yeri: "sag")[
```python
ders = "Bilişim Teknolojileri"
kelime = "ışık"

print("Ders metninin uzunluğu:", len(ders))
print("Işık kelimesinin uzunluğu:", len(kelime))
print("Boş metnin uzunluğu:", len(""))
print("Bilişim var mı?", "Bilişim" in ders)
print("bilişim var mı?", "bilişim" in ders)
print("Tekno var mı?", "Tekno" in ders)
print("Yazılım yok mu?", "Yazılım" not in ders)
```
][
```text
Ders metninin uzunluğu: 21
Işık kelimesinin uzunluğu: 4
Boş metnin uzunluğu: 0
Bilişim var mı? True
bilişim var mı? False
Tekno var mı? True
Yazılım yok mu? True
```
]

`in` operatörü yalnızca varlık/yokluk bilgisi verir; alt metnin kaçıncı indekste başladığını söylemez. Konum gerektiğinde ileride göreceğimiz `find()` veya `index()` metotları kullanılır. Üyelik kontrolü, özellikle `if` koşullarında oldukça kullanışlıdır.

#not_block(title: "Unutmayın:")[
  Uzunluk bir sayıdan, indeks ise `0`'dan başlar. Bu nedenle beş karakterli bir metnin uzunluğu `5`, geçerli pozitif indeksleri ise `0, 1, 2, 3, 4` olur.
]
