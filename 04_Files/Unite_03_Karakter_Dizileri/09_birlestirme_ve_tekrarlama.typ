#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Karakter Dizilerini Birleştirmek ve Tekrarlamak (+ ve \* Operatörleri)

`+` operatörü iki karakter dizisini uç uca ekleyerek yeni bir karakter dizisi oluşturur. Birleştirilecek her iki değer de `str` türünde olmalıdır; sayı ve metin doğrudan `+` ile kullanılamaz. Sayısal bir değeri metne eklemek için önce `str()` ile dönüştürmek veya f-string kullanmak gerekir.

`*` operatörü ise bir karakter dizisini belirtilen tam sayı kadar art arda tekrarlar. Çarpan `0` veya negatif bir tam sayı olduğunda sonuç boş karakter dizisi olur. Bu işlem ayraç çizgileri, desenler ve tekrarlanan kısa metinler oluşturmak için kullanışlıdır. Her iki işlem de asıl metinleri değiştirmeden yeni metin üretir.

#kod-cikti(baslik: "Birleştirme ve Tekrarlama", columns: (30em, auto), baslik-yeri: "sag")[
```python
ad = "Ada"
soyad = "Yılmaz"
tam_ad = ad + " " + soyad

print("Tam ad:", tam_ad)
print("Ha" * 3)
print(3 * "OK")
print("-" * 20)

puan = 95
print("Puan: " + str(puan))
print(f"Puan: {puan}")
print("Sıfır tekrarın uzunluğu:", len("Python" * 0))
```
][
```text
Tam ad: Ada Yılmaz
HaHaHa
OKOKOK
--------------------
Puan: 95
Puan: 95
Sıfır tekrarın uzunluğu: 0
```
]

Birleştirmede boşluklar otomatik eklenmez. `ad + soyad` ifadesi `"AdaYılmaz"` sonucunu verdiği için araya gereken boşluk, tire veya başka ayraçlar açıkça yazılmalıdır. Ayrıca tekrar sayısı ondalık olamaz; `"A" * 2.5` ifadesi `TypeError` üretir.

#not_block(title: "Tür Kontrolü:")[
  `"Yaş: " + 15` ifadesi çalışmaz. Doğru kullanım `"Yaş: " + str(15)` veya `f"Yaş: {15}"` biçimindedir.
]
