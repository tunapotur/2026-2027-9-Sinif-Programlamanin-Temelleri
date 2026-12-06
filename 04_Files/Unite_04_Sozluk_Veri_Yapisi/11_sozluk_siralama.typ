#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Sözlükleri sorted() ile Anahtar veya Değere Göre Sıralama

Sözlükler ögelerin ekleme sırasını korur; ancak `list.sort()` gibi kendi yerinde sıralama metotları yoktur. Sözlükleri sıralamak için yerleşik `sorted()` fonksiyonu kullanılır. `sorted()` özgün sözlüğü değiştirmez; sıralanmış anahtarlardan veya ögelerden oluşan *yeni bir liste* döndürür.

==== Anahtarlara Göre Sıralama: `sorted(sozluk)`

`sorted(sozluk)` sözlüğün anahtarlarını küçükten büyüğe veya metinlerde alfabetik sıraya göre verir. `sorted(sozluk.items())` ise `(anahtar, değer)` demetlerini önce anahtara göre sıralar:

#kod-cikti(baslik: "Anahtar ve Öge Listesi Üretme", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
notlar = {"Mehmet": 75, "Ali": 90, "Ayşe": 85}

print(sorted(notlar))
print(sorted(notlar.items()))
print("Özgün:", notlar)
```
][
```text
['Ali', 'Ayşe', 'Mehmet']
[('Ali', 90), ('Ayşe', 85), ('Mehmet', 75)]
Özgün: {'Mehmet': 75, 'Ali': 90, 'Ayşe': 85}
```
]

İlk sonuç bir anahtar listesi, ikinci sonuç ise demetlerden oluşan bir öge listesidir. Son satırda görüldüğü gibi özgün sözlüğün ekleme sırası değişmemiştir.

==== `key=lambda` ile Değere Göre Sıralama

`items()` üzerindeki her öge `(anahtar, değer)` biçiminde bir demettir. Sıralama ölçütünü değer yapmak için `key=lambda oge: oge[1]` yazılır. Buradaki `oge[0]` anahtarı, `oge[1]` ise değeri temsil eder:

#kod-cikti(baslik: "Notlara Göre Artan ve Azalan Sıralama", columns: (1.1fr, 1fr), baslik-yeri: "sag")[
```python
notlar = {"Mehmet": 75, "Ali": 90, "Ayşe": 85}

artan = sorted(notlar.items(), key=lambda oge: oge[1])
azalan = sorted(notlar.items(), key=lambda oge: oge[1], reverse=True)

print("Artan:", artan)
print("Azalan:", azalan)
```
][
```text
Artan: [('Mehmet', 75), ('Ayşe', 85), ('Ali', 90)]
Azalan: [('Ali', 90), ('Ayşe', 85), ('Mehmet', 75)]
```
]

`reverse=True` sıralama yönünü tersine çevirir. Böylece en yüksek nottan en düşük nota doğru bir liste elde edilir.

==== Sıralı Ögelerden Yeni Sözlük Oluşturma

`sorted()` sonucu listedir. Anahtar-değer çiftlerinden oluşan bu liste `dict()` fonksiyonuna verilerek yeni bir sözlüğe dönüştürülebilir. Yeni sözlük, ögeleri listenin sırasıyla eklediği için bu ekleme sırasını korur:

#kod-cikti(baslik: "Azalan Not Sırasıyla Yeni Sözlük", columns: (1.1fr, 1fr))[
```python
notlar = {"Mehmet": 75, "Ali": 90, "Ayşe": 85}
azalan_liste = sorted(notlar.items(), key=lambda oge: oge[1], reverse=True)
azalan_sozluk = dict(azalan_liste)

print("Yeni sözlük:", azalan_sozluk)
print("Özgün sözlük:", notlar)
```
][
```text
Yeni sözlük: {'Ali': 90, 'Ayşe': 85, 'Mehmet': 75}
Özgün sözlük: {'Mehmet': 75, 'Ali': 90, 'Ayşe': 85}
```
]

Bu işlem özgün sözlüğü yerinde sıralamış olmaz; sıralı ekleme düzenine sahip *yeni bir sözlük* oluşturur. Yeni sözlüğe sonradan başka bir anahtar eklenirse bu öge sona eklenir; sözlük kendiliğinden yeniden sıralanmaz.

==== Stok Raporunu Değere Göre Yazdırma

Sıralı öge listesi doğrudan `for` döngüsünde kullanılabilir. Aşağıdaki örnek ürünleri stok miktarı artacak biçimde raporlar:

#kod-cikti(baslik: "Stok Miktarına Göre Artan Rapor", columns: (1.05fr, 1fr))[
```python
stok = {"Kalem": 25, "Defter": 5, "Silgi": 12}

for urun, adet in sorted(stok.items(), key=lambda oge: oge[1]):
    print(f"{urun}: {adet} adet")

print("Özgün:", stok)
```
][
```text
Defter: 5 adet
Silgi: 12 adet
Kalem: 25 adet
Özgün: {'Kalem': 25, 'Defter': 5, 'Silgi': 12}
```
]

==== Sözlük Listesini Belirli Bir Alana Göre Sıralama

`sorted()`, sözlüklerden oluşan bir listeyi de sıralayabilir. Bu kez her öge bir demet değil sözlük olduğundan `lambda urun: urun["stok"]` gibi ilgili anahtarın değeri seçilir:

#kod-cikti(baslik: "Sözlük Listesini Stok Değerine Göre Azalan Sıralama", columns: (1.15fr, 1fr), baslik-yeri: "sag")[
```python
urunler = [
    {"ad": "Kalem", "stok": 25},
    {"ad": "Defter", "stok": 5},
    {"ad": "Silgi", "stok": 12}
]

sirali = sorted(urunler, key=lambda urun: urun["stok"], reverse=True)
for urun in sirali:
    print(f"{urun['ad']}: {urun['stok']}")

print("Özgün listenin ilk ürünü:", urunler[0]["ad"])
```
][
```text
Kalem: 25
Silgi: 12
Defter: 5
Özgün listenin ilk ürünü: Kalem
```
]

#not_block(title: "sorted() Ne Döndürür?")[
  `sorted(sozluk)` anahtar listesi, `sorted(sozluk.items())` öge demetlerinden oluşan liste, `sorted(sozluk_listesi, key=...)` ise sıralanmış yeni bir sözlük listesi verir. Sıralı ögelerle yeniden sözlük gerekiyorsa sonuç ayrıca `dict()` ile dönüştürülmelidir.
]

==== Yaygın Hatalar

- `sozluk.sort()` yazmaya çalışmak; sözlüklerin yerinde çalışan `sort()` metodu yoktur.
- `sorted()` çağrısının özgün sözlüğü değiştirdiğini sanmak veya dönen listeyi bir değişkene atamayı unutmak.
- Sıralanmış öge listesini yazdırıp bunun sözlük olduğunu düşünmek; gerekiyorsa `dict()` dönüşümü yapılmalıdır.
- Değere göre sıralarken `key=lambda oge: oge[1]` yazmayı unutmak; anahtar verilmezse `items()` varsayılan olarak anahtara göre sıralanır.
- Sözlük listesinde `oge[1]` kullanmak; listedeki her öge sözlükse sıralama alanı `urun["stok"]` gibi bir anahtarla seçilmelidir.
