#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== Sözlük Üzerinde for Döngüsü ile Gezinmek

`for` döngüsü, sözlükteki bütün kayıtları tek tek işlemek için kullanılır. Hangi bilgiye ihtiyaç duyulduğuna göre anahtarlar, değerler veya anahtar-değer çiftleri üzerinde gezinilir. Gezinme sırası, ögelerin sözlüğe eklenme sırasıdır.

==== Anahtarlar Üzerinde Gezinme

`for anahtar in sozluk:` yazımı her turda bir anahtar verir. Anahtar kullanılarak değere `sozluk[anahtar]` ile ulaşılabilir. `sozluk.keys()` yazmak da aynı anahtarları açıkça verir:

#kod-cikti(baslik: "Anahtar ve Değere Anahtar Üzerinden Erişme", columns: (1fr, 1fr))[
```python
notlar = {"Ali": 80, "Ayşe": 90, "Mehmet": 75}

for ad in notlar:
    print(f"{ad}: {notlar[ad]}")
```
][
```text
Ali: 80
Ayşe: 90
Mehmet: 75
```
]

==== `items()` ile Anahtar ve Değeri Birlikte Alma

Anahtar ve değere birlikte ihtiyaç varsa en okunaklı yöntem `items()` üzerinde gezinmektir. Her öge bir demet olduğundan iki değişkene açılabilir:

#kod-cikti(baslik: "items() ile Demet Açma", columns: (1.2fr, 1fr))[
```python
urunler = {"Kalem": 20, "Defter": 50, "Silgi": 10}

for urun, fiyat in urunler.items():
    print(f"{urun} ürününün fiyatı {fiyat} TL")
```
][
```text
Kalem ürününün fiyatı 20 TL
Defter ürününün fiyatı 50 TL
Silgi ürününün fiyatı 10 TL
```
]

Döngünün her turunda `urun` anahtarı, `fiyat` ise o anahtara bağlı değeri alır. `for urun, fiyat in urunler:` yazmak doğru değildir; iki değişkene açma için `items()` kullanılmalıdır.

==== `values()` ile Yalnızca Değerleri İşleme

Anahtar gerekmiyorsa `values()` kullanılabilir. Örneğin not ortalamasını döngüyle hesaplarken yalnızca puanlara ihtiyaç vardır:

#kod-cikti(baslik: "Değerler Üzerinde Hesaplama", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
notlar = {"Ali": 80, "Ayşe": 90, "Mehmet": 75}
toplam = 0

for puan in notlar.values():
    toplam += puan

ortalama = toplam / len(notlar)
print("Toplam:", toplam)
print(f"Ortalama: {ortalama:.2f}")
```
][
```text
Toplam: 245
Ortalama: 81.67
```
]

==== Döngü Sırasında Değer Güncelleme

Anahtarlar üzerinde gezinirken mevcut anahtarların *değerlerini* güncellemek güvenlidir; öge sayısı değişmez:

#kod-cikti(baslik: "Bütün Fiyatlara Sabit Tutar Ekleme", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
fiyatlar = {"Kalem": 100, "Defter": 200}

for urun in fiyatlar:
    fiyatlar[urun] += 50

print(fiyatlar)
```
][
```text
{'Kalem': 150, 'Defter': 250}
```
]

Buna karşılık döngü devam ederken aynı sözlüğe yeni anahtar eklemek veya anahtar silmek öge sayısını değiştireceği için `RuntimeError` oluşturabilir. Koşula uyan kayıtları ayırmak için yeni bir sözlük oluşturmak çoğu zaman en temiz çözümdür:

#kod-cikti(baslik: "Filtreleme İçin Yeni Sözlük Oluşturma", columns: (1fr, 1fr),baslik-yeri: "sag")[
```python
notlar = {"Ali": 80, "Ayşe": 90, "Mehmet": 75}
basarili = {}

for ad, puan in notlar.items():
    if puan >= 80:
        basarili[ad] = puan

print(basarili)
```
][
```text
{'Ali': 80, 'Ayşe': 90}
```
]

#not_block(title: "Silme Gerekiyorsa:")[
  Anahtarları `list(sozluk)` ile ayrı bir listeye kopyalayıp bu liste üzerinde gezinmek, özgün sözlükten güvenli silme yapmaya imkân verir. Alternatif olarak silinecek anahtarlar önce başka bir listede toplanır ve döngü bittikten sonra silinir.
]

#kod-cikti(columns: (1fr, 1fr))[
```python
stok = {"Kalem": 10, "Defter": 0, "Silgi": 5}

for urun in list(stok):
    if stok[urun] == 0:
        del stok[urun]

print(stok)
```
][
```text
{'Kalem': 10, 'Silgi': 5}
```
]

==== Yaygın Hatalar

- `for x in sozluk:` döngüsünde `x` değişkeninin değerleri verdiğini sanmak; bu yazım anahtarları verir.
- Anahtar-değer çiftleri için `items()` yazmayı unutmak.
- Döngü içinde aynı sözlüğe öge eklemek veya silmek; sözlüğün boyutu değiştiği için hata oluşabilir.
- Değerleri güncellemek amacıyla yalnızca `for deger in sozluk.values(): deger = ...` yazmak; döngü değişkenine atama yapmak sözlükteki karşılık gelen değeri değiştirmez.
- Ekleme sırasını alfabetik sıra sanmak. Alfabetik anahtar sırası gerekiyorsa `for anahtar in sorted(sozluk):` kullanılmalıdır.
