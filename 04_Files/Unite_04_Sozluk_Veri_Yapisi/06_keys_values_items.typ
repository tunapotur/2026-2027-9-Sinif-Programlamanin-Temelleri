#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== keys(), values() ve items() Metotları

Bazen sözlüğün yalnızca anahtarlarına, yalnızca değerlerine veya her ikisine birlikte ihtiyaç duyarız. Python bu üç kullanım için `keys()`, `values()` ve `items()` metotlarını sunar. Bu metotlar sözlüğün o andaki ögelerini ekleme sırasına göre verir.

#kod-cikti(baslik: "Üç Görünüm Metodu", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
ogrenci = {"ad": "Mert", "numara": 218, "ortalama": 86.5}

print(ogrenci.keys())
print(ogrenci.values())
print(ogrenci.items())
```
][
```text
dict_keys(['ad', 'numara', 'ortalama'])
dict_values(['Mert', 218, 86.5])
dict_items([('ad', 'Mert'), ('numara', 218), ('ortalama', 86.5)])
```
]

- *`keys()`:* Anahtarları içeren bir `dict_keys` görünümü verir.
- *`values()`:* Değerleri içeren bir `dict_values` görünümü verir. Farklı anahtarlara ait değerler aynı olabilir.
- *`items()`:* Her ögeyi `(anahtar, deger)` biçiminde bir demet (`tuple`) olarak içeren `dict_items` görünümü verir.

==== Görünüm (View) Nesneleri

Bu metotların döndürdüğü sonuçlar doğrudan liste değildir; sözlüğe bağlı *canlı görünümlerdir*. Sözlük değiştiğinde daha önce alınmış görünüm de yeni durumu yansıtır:

#kod-cikti(baslik: "Görünümler Sözlükle Birlikte Güncellenir", columns: (1fr, 1fr))[
```python
urun = {"ad": "Defter", "fiyat": 40}
anahtarlar = urun.keys()

print(list(anahtarlar))
urun["stok"] = 20
print(list(anahtarlar))
print(type(anahtarlar))
```
][
```text
['ad', 'fiyat']
['ad', 'fiyat', 'stok']
<class 'dict_keys'>
```
]

Görünümler döngüde doğrudan kullanılabilir. Ancak indisle erişim veya liste metotları gerektiğinde `list()` ile listeye dönüştürülebilir:

#kod-cikti(columns: (1fr, 1fr))[
```python
notlar = {"Matematik": 85, "Fizik": 90, "Bilişim": 100}

anahtar_listesi = list(notlar.keys())
deger_listesi = list(notlar.values())
oge_listesi = list(notlar.items())

print(anahtar_listesi)
print(deger_listesi)
print(oge_listesi[0])
```
][
```text
['Matematik', 'Fizik', 'Bilişim']
[85, 90, 100]
('Matematik', 85)
```
]

`list()` dönüşümü o andaki görünümün bağımsız bir listesini oluşturur. Daha sonra sözlüğe yeni öge eklenirse bu liste kendiliğinden değişmez; değişen, sözlüğe bağlı olan özgün görünümdür.

#icerik-tablo(
  tablo_baslik: "Metotların Kullanım Amaçları",
  sutunlar: (auto, 1fr, 1fr),
  sutun_basliklari: ("Metot", "Verdiği İçerik", "Tipik Kullanım"),
  icerik_hizalama: (left + horizon, left + horizon, left + horizon),
  dikey-bosluk: 7pt,
  ["`keys()`"], [Anahtarlar], [Ders adlarını veya ürün kodlarını gezme],
  ["`values()`"], [Değerler], [Notların toplamını veya ortalamasını bulma],
  ["`items()`"], ["(anahtar, değer) demetleri"], [Ad ve puanı aynı döngüde kullanma],
)

==== Küçük Bir Değer Analizi

Yalnızca sayısal değerler gerektiğinde `values()` kullanmak kodu sadeleştirir. Anahtar ile değerin birlikte yazdırılması gerektiğinde ise `items()` uygundur:

#kod-cikti(columns: (1fr, 1fr))[
```python
notlar = {"Matematik": 85, "Fizik": 90, "Bilişim": 100}
print("Dersler:", list(notlar.keys()))
print("Toplam:", sum(notlar.values()))

for ders, puan in notlar.items():
    print(f"{ders}: {puan}")
```
][
```text
Dersler: ['Matematik', 'Fizik', 'Bilişim']
Toplam: 275
Matematik: 85
Fizik: 90
Bilişim: 100
```
]

#not_block(title: "Parantezleri Unutmayın:")[
  `keys`, `values` ve `items` birer metottur; çağrılırken sonlarına `()` eklenir. `notlar.items` yazmak metodun kendisini verir, ögeleri vermez. Doğru kullanım `notlar.items()` biçimindedir.
]

==== Yaygın Hatalar

- Görünümü liste sanıp `sozluk.keys()[0]` yazmak; indisle erişim için önce `list(sozluk.keys())[0]` dönüşümü gerekir.
- `items()` ögelerinin `(deger, anahtar)` sırasında olduğunu düşünmek; doğru sıra `(anahtar, deger)` biçimindedir.
- Anahtarların her zaman alfabetik geleceğini varsaymak; görünümler ekleme sırasını izler, otomatik sıralama için `sorted()` gerekir.
- Aynı değerin birden fazla anahtarda bulunamayacağını sanmak; anahtarlar benzersizken değerler tekrar edebilir.
- Görünüm üzerinde gezinirken sözlüğün öge sayısını değiştirmek; ekleme veya silme işlemi çalışma zamanı hatasına yol açabilir.
