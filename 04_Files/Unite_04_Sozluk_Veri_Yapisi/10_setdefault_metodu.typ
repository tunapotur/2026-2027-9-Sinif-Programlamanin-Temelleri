#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== setdefault() Metodu ile Varsayılan Değer Kullanımı

`setdefault()` metodu, bir anahtarın değerini okurken anahtar yoksa onu varsayılan değerle sözlüğe eklemek için kullanılır. Özellikle sayaçlar ve listelerle gruplama işlemlerinde "anahtar var mı?" kontrolünü kısaltır.

Temel yazımı `sozluk.setdefault(anahtar, varsayilan)` biçimindedir:

+ Anahtar *varsa* mevcut değeri değiştirmez ve o değeri döndürür.
+ Anahtar *yoksa* `anahtar: varsayilan` ögesini sözlüğe ekler ve varsayılan değeri döndürür.
+ Varsayılan değer verilmezse `None` kullanılır.

#kod-cikti(baslik: "Var Olan ve Olmayan Anahtarlarda setdefault()", columns: (1.05fr, 1fr), baslik-yeri: "sag")[
```python
ayarlar = {"tema": "koyu"}
mevcut = ayarlar.setdefault("tema", "açık")
yeni = ayarlar.setdefault("dil", "tr")
bos = ayarlar.setdefault("bildirim")

print("Mevcut tema:", mevcut)
print("Eklenen dil:", yeni)
print("Varsayılan bildirim:", bos)
print("Sözlük:", ayarlar)
```
][
```text
Mevcut tema: koyu
Eklenen dil: tr
Varsayılan bildirim: None
Sözlük: {'tema': 'koyu', 'dil': 'tr', 'bildirim': None}
```
]

İlk çağrı `"tema"` değerini `"açık"` yapmaz; anahtar zaten bulunduğu için mevcut `"koyu"` değerini korur ve döndürür. Diğer iki çağrıda ise yeni ögeler eklenir.

==== `get()` ile `setdefault()` Arasındaki Fark

İki metot da anahtar yoksa hata oluşturmak yerine bir değer döndürebilir. Temel fark, *`get()` sözlüğü değiştirmezken `setdefault()` eksik anahtarı sözlüğe eklemesidir.*

#kod-cikti(baslik: "get() Okur, setdefault() Gerektiğinde Ekler", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
stok = {"Kalem": 10}
get_sonucu = stok.get("Defter", 0)
setdefault_sonucu = stok.setdefault("Silgi", 0)

print("get() sonucu:", get_sonucu)
print("setdefault() sonucu:", setdefault_sonucu)
print("Defter eklendi mi?", "Defter" in stok)
print("Son stok:", stok)
```
][
```text
get() sonucu: 0
setdefault() sonucu: 0
Defter eklendi mi? False
Son stok: {'Kalem': 10, 'Silgi': 0}
```
]

#icerik-tablo(
  tablo_baslik: "get() ve setdefault() Karşılaştırması",
  sutunlar: (1fr, 1fr, 1fr),
  sutun_basliklari: ("Durum", "`get(k, v)`", "`setdefault(k, v)`"),
  icerik_hizalama: (left + horizon, left + horizon, left + horizon),
  dikey-bosluk: 7pt,
  [Anahtar varsa], [Mevcut değeri döndürür], [Mevcut değeri korur ve döndürür],
  [Anahtar yoksa], [`v` döndürür], [`k: v` ögesini ekler ve `v` döndürür],
  [Sözlüğe ekleme], [Yapmaz], [Anahtar yoksa yapar],
)

==== Kelime Sayacında Kullanım

Bir kelimeyle ilk kez karşılaşıldığında sayacını `0` ile başlatmak, sonraki karşılaşmalarda ise mevcut sayıyı korumak için `setdefault()` kullanılabilir:

#kod-cikti(baslik: "setdefault() ile Kelime Sayacı", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
kelimeler = ["elma", "armut", "elma", "kiraz", "armut", "elma"]
sayac = {}

for kelime in kelimeler:
    sayac[kelime] = sayac.setdefault(kelime, 0) + 1

for kelime, adet in sayac.items():
    print(f"{kelime}: {adet}")
```
][
```text
elma: 3
armut: 2
kiraz: 1
```
]

Her turda `setdefault(kelime, 0)` mevcut sayacı veya yeni eklenen `0` değerini döndürür. Bu değere `1` eklenip aynı anahtara geri yazılır. Anahtar zaten varsa sayaç sıfırlanmaz.

==== Dönen Listeyi Kullanarak Gruplama

`setdefault()` yalnızca sayılarla değil, listelerle de kullanılabilir. Anahtar yoksa boş liste eklenir ve metot bu listeyi döndürür. Dönen liste üzerinde `append()` çağrıldığında sözlükte saklanan liste değişmiş olur:

#kod-cikti(baslik: "Öğrencileri Sınıflarına Göre Gruplama", columns: (1.05fr, 1fr))[
```python
kayitlar = [
    ("Ali", "9/A"), ("Mert", "9/B"),
    ("Ece", "9/A"), ("Can", "9/B")
]
gruplar = {}

for ad, sinif in kayitlar:
    gruplar.setdefault(sinif, []).append(ad)

print(gruplar)
```
][
```text
{'9/A': ['Ali', 'Ece'], '9/B': ['Mert', 'Can']}
```
]

Bu kodda `setdefault(sinif, [])` iki işi birlikte yapar: sınıf için liste gerekiyorsa oluşturur ve her durumda kullanılacak listeyi verir. Böylece ayrıca `if sinif not in gruplar:` kontrolü yazmaya gerek kalmaz.

#not_block(title: "Güncelleme Metodu Değildir:")[
  `setdefault()` mevcut değeri yenisiyle değiştirmek için kullanılmaz. Örneğin `s = {"dil": "tr"}` iken `s.setdefault("dil", "en")` sonucu `"tr"` olur ve sözlük değişmez. Mevcut değeri gerçekten güncellemek için `s["dil"] = "en"` veya `update()` kullanılmalıdır.
]

==== Yaygın Hatalar

- `setdefault()` çağrısının mevcut değeri varsayılanla değiştireceğini sanmak; mevcut değer korunur.
- `get()` ile `setdefault()` metotlarının ikisinin de eksik anahtarı eklediğini düşünmek; yalnızca `setdefault()` ekler.
- `sozluk.get(anahtar, []).append(deger)` ifadesinin anahtar yoksa listeyi sözlüğe kaydetmesini beklemek. `get()` geçici boş liste döndürür, sözlüğe ekleme yapmaz.
- Varsayılanı `[]` yerine yazmayı unutup dönen `None` üzerinde `append()` çağırmak; gruplamada `setdefault(anahtar, [])` kullanılmalıdır.
