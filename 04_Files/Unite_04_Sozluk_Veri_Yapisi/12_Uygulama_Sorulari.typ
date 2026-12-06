#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/sorular.typ": soru_bilgi

=== Uygulama Soruları

#[
*Soru 1: Öğrenci Kaydı Oluşturma ve Erişim*\
#soru_bilgi[Konu: sözlük oluşturma, anahtar-değer mantığı, `[]` ile erişim · Zorluk: Kolay]

`"ad"`, `"numara"`, `"notlar"` ve `"aktif"` anahtarlarıyla `ogrenci = {"ad": "Elif", "numara": 154, "notlar": [80, 90, 85], "aktif": True}` sözlüğünü oluşturun. Öğrencinin adını ve numarasını, sözlüğün tamamını, veri türünü ve not listesinin ilk elemanını ekrana yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Öğrenci: Elif, Numara: 154
Sözlük: {'ad': 'Elif', 'numara': 154, 'notlar': [80, 90, 85], 'aktif': True}
Veri türü: <class 'dict'>
İlk not: 80
```
]
]

#[
*Soru 2: KeyError ve get() ile Güvenli Erişim*\
#soru_bilgi[Konu: `[]`, `KeyError`, `get()` ve varsayılan değer · Zorluk: Kolay]

`kitap = {"ad": "Suç ve Ceza", "yazar": "Dostoyevski", "sayfa": 687}` sözlüğünü kullanın. Yazarı `[]` ile yazdırın. Olmayan `"yayinevi"` anahtarına `[]` ile erişmeyi `try-except KeyError` içinde deneyip hata mesajı verin. Ardından aynı anahtarı önce varsayılan belirtmeden `get()` ile, sonra `"Belirtilmemiş"` varsayılanıyla okuyun. Son olarak `get("sayfa", 0)` sonucunu yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Yazar: Dostoyevski
KeyError yakalandı: yayinevi
get() varsayılanı: None
Yayınevi: Belirtilmemiş
Sayfa sayısı: 687
```
]
]

#[
*Soru 3: Ürün Bilgisi Ekleme ve Toplu Güncelleme*\
#soru_bilgi[Konu: atama ile ekleme/güncelleme, `update()` · Zorluk: Kolay]

`urun = {"ad": "Defter", "fiyat": 40, "stok": 20}` sözlüğüyle başlayın. Önce `"renk"` anahtarını `"Mavi"` değeriyle ekleyin ve mevcut stoğu `5` artırın. Daha sonra tek bir `update()` çağrısıyla fiyatı `45`, stoğu `30` yapın ve `"marka": "Bilge"` ögesini ekleyin. Sözlüğün son hâlini yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Güncel ürün: {'ad': 'Defter', 'fiyat': 45, 'stok': 30, 'renk': 'Mavi', 'marka': 'Bilge'}
```
]
]

#[
*Soru 4: Oturum Verilerini Silme*\
#soru_bilgi[Konu: `del`, `pop()`, varsayılanlı `pop()`, `clear()` · Zorluk: Orta]

`oturum = {"kullanici": "deniz", "tema": "koyu", "dil": "tr", "bildirim": True}` sözlüğünden `"tema"` ögesini `del` ile silin. `"dil"` ögesini `pop()` ile çıkarıp dönen değeri ve sözlüğün ara durumunu yazdırın. Olmayan `"yetki"` anahtarını varsayılanı `"standart"` olan `pop()` ile çıkarmayı deneyin. Son olarak `clear()` ile sözlüğü boşaltıp sözlüğü ve öge sayısını yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Kaldırılan dil: tr
Ara durum: {'kullanici': 'deniz', 'bildirim': True}
Varsayılan yetki: standart
Temizlenmiş oturum: {}
Öge sayısı: 0
```
]
]

#[
*Soru 5: Anahtar ve Değer Kontrolü*\
#soru_bilgi[Konu: `len()`, `in`, `values()`, stok kontrolü · Zorluk: Kolay]

`stok = {"Kalem": 25, "Defter": 0, "Silgi": 8}` sözlüğünün kayıt sayısını yazdırın. `"Defter"` anahtarının bulunup bulunmadığını `in` ile kontrol edin; anahtar varsa ancak değeri `0` ise stoğun tükendiğini belirtin. Ayrıca `"Kalemtıraş"` anahtarının ve `25` değerinin bulunup bulunmadığını uygun üyelik kontrolleriyle yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Kayıt sayısı: 3
Defter anahtarı var.
Defter stoğu tükenmiş.
Kalemtıraş anahtarı var mı? False
25 değerler arasında mı? True
```
]
]

#[
*Soru 6: Ders Notlarının Görünümlerini Listeleme*\
#soru_bilgi[Konu: `keys()`, `values()`, `items()`, `list()` dönüşümü · Zorluk: Kolay]

`notlar = {"Matematik": 85, "Fizik": 90, "Bilişim": 100}` sözlüğündeki anahtarları, değerleri ve ögeleri ayrı ayrı listeye dönüştürüp ekrana yazdırın. `items()` sonucundaki her ögenin `(anahtar, değer)` sırasını koruduğuna dikkat edin.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Anahtarlar: ['Matematik', 'Fizik', 'Bilişim']
Değerler: [85, 90, 100]
Ögeler: [('Matematik', 85), ('Fizik', 90), ('Bilişim', 100)]
```
]
]

#[
*Soru 7: Döngüyle Rapor ve Filtreleme*\
#soru_bilgi[Konu: `items()`, `values()`, `for`, koşullu yeni sözlük · Zorluk: Orta]

`puanlar = {"Ali": 70, "Ayşe": 85, "Mehmet": 95}` sözlüğündeki adları ve puanları `items()` ile gezerek `Ad -> Puan` biçiminde yazdırın. `values()` üzerinde kuracağınız bir döngüyle toplamı ve ortalamayı hesaplayın; ortalamayı iki ondalık gösterin. Ayrıca puanı en az `80` olanları yeni bir `basarili` sözlüğüne aktarıp yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Ali -> 70
Ayşe -> 85
Mehmet -> 95
Toplam: 250
Ortalama: 83.33
Başarılı öğrenciler: {'Ayşe': 85, 'Mehmet': 95}
```
]
]

#[
*Soru 8: Kelime Frekansı Sayacı*\
#soru_bilgi[Konu: boş sözlük, `get(anahtar, 0)`, güncelleme, `items()` · Zorluk: Orta]

`kelimeler = ["elma", "armut", "elma", "kiraz", "armut", "elma"]` listesindeki her kelimenin kaç kez geçtiğini bir sözlükte sayın. Liste üzerinde döngü kurun ve sayaç sözlüğünde anahtar yoksa `0` kabul etmek için `get(kelime, 0)` kullanın. Sonuçları kelime ve adet biçiminde gezerek yazdırın; farklı kelime sayısını da gösterin.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
elma: 3
armut: 2
kiraz: 1
Farklı kelime sayısı: 3
```
]
]

#[
*Soru 9: İç İçe Sözlükle Sınıf Yönetimi*\
#soru_bilgi[Konu: iç içe sözlük, sözlük içindeki liste, zincirli erişim · Zorluk: Orta]

Aşağıdaki `siniflar` yapısını oluşturun:

#kod-blok(width: 100%)[
```python
siniflar = {
    "9/A": {"ogretmen": "Ayşe Yılmaz", "ogrenciler": ["Ali", "Ece"]},
    "9/B": {"ogretmen": "Mehmet Demir", "ogrenciler": ["Mert", "Zeynep", "Can"]}
}
```
]

`9/B` öğretmenini ve `9/A` öğrenci sayısını yazdırın. `9/A` listesine `"Deniz"`i ekleyip listeyi yazdırın. `9/B` öğretmenini `"Elif Kaya"` olarak güncelleyin. Olmayan `9/C` sınıfının öğretmenini, iç içe `get()` çağrıları ve uygun varsayılanlarla güvenli biçimde okuyun.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
9/B öğretmeni: Mehmet Demir
9/A öğrenci sayısı: 2
Güncel 9/A: ['Ali', 'Ece', 'Deniz']
Yeni 9/B öğretmeni: Elif Kaya
9/C öğretmeni: Kayıt yok
```
]
]

#[
*Soru 10: Sözlük Listesiyle Kapsamlı Envanter Uygulaması*\
#soru_bilgi[Konu: sözlük listesi, ekleme, güncelleme, silme, döngü ve hesaplama · Zorluk: Zor]

Aşağıdaki listeyle başlayın:

#kod-blok(width: 100%)[
```python
urunler = [
    {"ad": "Kalem", "fiyat": 20, "stok": 10, "kategori": "Kırtasiye"},
    {"ad": "Defter", "fiyat": 50, "stok": 0, "kategori": "Kırtasiye"},
    {"ad": "Mouse", "fiyat": 300, "stok": 4, "kategori": "Elektronik"}
]
```
]

Programınız şu işlemleri sırasıyla yapsın:

+ Kalem kaydını `update()` ile `fiyat = 25`, `stok = 8` olacak şekilde güncellesin.
+ Listeye `{"ad": "Silgi", "fiyat": 10, "stok": 20, "kategori": "Kırtasiye"}` kaydını eklesin.
+ Defter kaydını listeden çıkarıp silinen ürünün adını yazdırsın.
+ Kalan her ürün için `fiyat × stok` değerini hesaplayıp örnek çıktıdaki satırları oluştursun ve toplam stok değerini iki ondalıkla yazdırsın.
+ Kategorisi `"Elektronik"` olan ürün adlarını ayrı bir listede toplayıp yazdırsın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Silinen ürün: Defter
Kalem | Fiyat: 25 TL | Stok: 8 | Değer: 200 TL
Mouse | Fiyat: 300 TL | Stok: 4 | Değer: 1200 TL
Silgi | Fiyat: 10 TL | Stok: 20 | Değer: 200 TL
Toplam stok değeri: 1600.00 TL
Elektronik ürünler: ['Mouse']
```
]
]

#[
*Soru 11: Referans, Sığ Kopya ve Derin Kopya*\
#soru_bilgi[Konu: atama ile referans paylaşımı, `copy()`, `deepcopy()` · Zorluk: Orta]

`okul = {"ad": "Bilge", "siniflar": {"9/A": 30}}` yapısıyla başlayın. `referans = okul`, `sig = okul.copy()` ve `derin = deepcopy(okul)` nesnelerini oluşturun (`from copy import deepcopy` kullanın). Ardından sırayla şu değişiklikleri yapın:

+ `referans["aktif"] = True`
+ `sig["ad"] = "Bilim"`
+ `sig["siniflar"]["9/A"] = 32`
+ `derin["siniflar"]["9/A"] = 35`

Üç sözlüğün son hâlini ve `referans is okul` ile `sig is okul` sonuçlarını yazdırın. Sığ kopyadaki iç sözlüğün özgün yapıyla paylaşıldığını, derin kopyanın ise ayrıldığını gözlemleyin.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Okul: {'ad': 'Bilge', 'siniflar': {'9/A': 32}, 'aktif': True}
Sığ kopya: {'ad': 'Bilim', 'siniflar': {'9/A': 32}}
Derin kopya: {'ad': 'Bilge', 'siniflar': {'9/A': 35}}
referans is okul: True
sig is okul: False
```
]
]

#[
*Soru 12: setdefault() ile Sınıf Grupları Oluşturma*\
#soru_bilgi[Konu: `setdefault()`, dönen değer, listeyle gruplama · Zorluk: Orta]

`kayitlar = [("Ali", "9/A"), ("Mert", "9/B"), ("Ece", "9/A"), ("Can", "9/B"), ("Deniz", "9/C")]` listesini kullanın. Boş bir `siniflar` sözlüğü oluşturup her öğrenciyi `siniflar.setdefault(sinif, []).append(ad)` kalıbıyla sınıfına ekleyin.

Ardından `mevcut = siniflar.setdefault("9/A", ["Yeni"])` ve `yeni = siniflar.setdefault("9/D", [])` çağrılarını yapın; dönen `yeni` listesine `"Elif"`i ekleyin. Son sözlüğü ve `mevcut` listesini yazdırın. `"9/A"` için verilen `["Yeni"]` varsayılanının mevcut listeyi değiştirmediğine dikkat edin.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Sınıflar: {'9/A': ['Ali', 'Ece'], '9/B': ['Mert', 'Can'], '9/C': ['Deniz'], '9/D': ['Elif']}
Dönen mevcut liste: ['Ali', 'Ece']
```
]
]

#[
*Soru 13: Notları ve Stok Kayıtlarını Sıralama*\
#soru_bilgi[Konu: `sorted()`, `items()`, `key=lambda`, `dict()`, sözlük listesi · Zorluk: Zor]

`notlar = {"Mehmet": 75, "Ali": 90, "Ayşe": 85, "Deniz": 85}` sözlüğüyle aşağıdaki işlemleri yapın:

+ Anahtarları ve `items()` ögelerini varsayılan sırayla yazdırın.
+ Ögeleri nota göre artan sıralayıp liste olarak yazdırın.
+ Ögeleri nota göre azalan sıralayıp `dict()` ile yeni sözlüğe dönüştürün ve yazdırın.
+ Özgün sözlüğün değişmediğini yazdırarak gösterin.

Ayrıca `urunler = [{"ad": "Kalem", "stok": 25}, {"ad": "Defter", "stok": 5}, {"ad": "Silgi", "stok": 12}]` listesini stok değeri artacak biçimde `key=lambda` ile sıralayın ve yalnızca ürün adlarını örnek çıktıdaki liste hâlinde yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Anahtar sırası: ['Ali', 'Ayşe', 'Deniz', 'Mehmet']
Öge sırası: [('Ali', 90), ('Ayşe', 85), ('Deniz', 85), ('Mehmet', 75)]
Artan notlar: [('Mehmet', 75), ('Ayşe', 85), ('Deniz', 85), ('Ali', 90)]
Azalan not sözlüğü: {'Ali': 90, 'Ayşe': 85, 'Deniz': 85, 'Mehmet': 75}
Özgün sözlük: {'Mehmet': 75, 'Ali': 90, 'Ayşe': 85, 'Deniz': 85}
Stok sırası: ['Defter', 'Silgi', 'Kalem']
```
]
]
