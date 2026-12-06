#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Sözlüklerde Veri Ekleme ve Güncelleme (update() Metodu)

Sözlükler değiştirilebilir veri yapılarıdır. Yeni bir anahtar-değer çifti eklemek veya var olan bir anahtarın değerini değiştirmek için aynı atama sözdizimi kullanılır:

#kod-blok(width: 100%)[
```python
sozluk[anahtar] = deger
```
]

Python önce anahtarın sözlükte bulunup bulunmadığına bakar. Anahtar yoksa yeni bir öge *ekler*; anahtar varsa eski değerin yerine yenisini *yazar*. Bu nedenle ayrıca `append()` gibi bir ekleme metoduna ihtiyaç yoktur.

#kod-cikti(baslik: "Atama ile Ekleme ve Güncelleme", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
ogrenci = {"ad": "Deniz", "sinif": 9}
print("Başlangıç:", ogrenci)

ogrenci["numara"] = 245       # Yeni öge ekler.
ogrenci["sinif"] = 10         # Var olan değeri günceller.
print("Son durum:", ogrenci)
```
][
```text
Başlangıç: {'ad': 'Deniz', 'sinif': 9}
Son durum: {'ad': 'Deniz', 'sinif': 10, 'numara': 245}
```
]

Yeni eklenen `"numara"` ögesi sona yerleşir. `"sinif"` anahtarının değeri değişse de anahtarın sözlükteki konumu değişmez.

==== `update()` ile Birden Fazla Ögeyi İşleme

`update()` metodu, başka bir sözlükteki ögeleri tek çağrıda mevcut sözlüğe aktarır. Gelen anahtar mevcutsa değeri güncellenir, mevcut değilse yeni öge olarak eklenir:

#kod-cikti(baslik: "update() ile Çoklu Ekleme ve Güncelleme", columns: (1.1fr, 1fr), baslik-yeri: "sag")[
```python
urun = {"ad": "Defter", "fiyat": 40, "stok": 20}
print("Önce:", urun)

urun.update({"fiyat": 45, "stok": 35, "renk": "Mavi"})
print("Sonra:", urun)
```
][
```text
Önce: {'ad': 'Defter', 'fiyat': 40, 'stok': 20}
Sonra: {'ad': 'Defter', 'fiyat': 45, 'stok': 35, 'renk': 'Mavi'}
```
]

Bu örnekte `"fiyat"` ve `"stok"` güncellenirken `"renk"` yeni eklenmiştir. `update()` mevcut sözlüğü yerinde değiştirir; yeni bir sözlük döndürmez ve geri dönüş değeri `None` olur. Bu yüzden `print(urun.update(...))` yazmak çoğu zaman istenen sonucu vermez; önce `update()` çağrılır, sonra sözlük yazdırılır.

Anahtarlar geçerli değişken adlarıysa `update()` metoduna ad-değer biçiminde de verilebilir:

#kod-cikti(columns: (1fr, 1fr))[
```python
ayarlar = {"tema": "açık", "dil": "tr"}
ayarlar.update(tema="koyu", bildirim=True)
print(ayarlar)
```
][
```text
{'tema': 'koyu', 'dil': 'tr', 'bildirim': True}
```
]

==== Mevcut Değere Göre Güncelleme

Bazen yeni değer, eski değer kullanılarak hesaplanır. Stok artırma veya bir sayacı bir yükseltme bu duruma örnektir:

#kod-cikti(baslik: "Stok ve Sayaç Güncelleme", columns: (1fr, 1fr))[
```python
stok = {"Kalem": 12, "Defter": 8}
stok["Kalem"] += 5

# Silgi yoksa 0 kabul edip 1 ekler, varsa mevcut değeri 1 artırır.
stok["Silgi"] = stok.get("Silgi", 0) + 1
stok["Defter"] = stok.get("Defter", 0) + 2
print(stok)
```
][
```text
{'Kalem': 17, 'Defter': 10, 'Silgi': 1}
```
]

`stok["Kalem"] += 5` ifadesi `stok["Kalem"] = stok["Kalem"] + 5` işleminin kısa yazımıdır. Anahtarın varlığından emin değilsek doğrudan `+=` kullanmak `KeyError` oluşturabilir. Örnekteki `get(anahtar, 0)` yaklaşımı, anahtar yoksa başlangıç değerini `0` kabul ederek bu sorunu önler.

#not_block(title: "Önemli:")[
  Sözlükte ekleme ile güncellemenin ayrımını *anahtarın daha önce bulunup bulunmaması* belirler. Değerin türünün veya içeriğinin değişmesi bu kuralı etkilemez. Ayrıca bir değeri güncellemek, aynı anahtardan ikinci bir tane oluşturmaz; anahtarlar daima benzersiz kalır.
]

==== Yaygın Hatalar

- Sözlüğe `append()` ile öge eklemeye çalışmak; sözlüklerin `append()` metodu yoktur.
- Güncellemek isterken anahtarı farklı yazmak (`"sinif"` yerine `"sınıf"` gibi) ve istemeden yeni bir anahtar oluşturmak.
- `update()` çağrısının sonucunu yeni sözlük sanmak; metot mevcut sözlüğü değiştirir ve `None` döndürür.
- Var olmayan bir anahtarda `sozluk[anahtar] += 1` kullanmak; anahtar yoksa okuma adımında `KeyError` oluşur.
- Metin anahtarını tırnaksız yazmak; aynı adda değişken yoksa `NameError`, değişken varsa beklenmeyen bir anahtar kullanımı ortaya çıkar.
