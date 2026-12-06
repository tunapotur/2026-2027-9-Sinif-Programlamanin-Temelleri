#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Karakter Dizilerini Birleştirmek ve Tekrarlamak (+ ve \* Operatörleri)

`+` operatörü iki karakter dizisini uç uca ekleyerek yeni bir karakter dizisi oluşturur.

`*` operatörü ise bir karakter dizisini belirtilen tam sayı kadar art arda tekrarlar. Bu işlem ayraç çizgileri, desenler ve tekrarlanan kısa metinler oluşturmak için kullanışlıdır.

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
