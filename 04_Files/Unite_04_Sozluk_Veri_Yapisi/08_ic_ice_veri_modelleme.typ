#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== İç İçe Yapılarla Veri Modelleme: Sözlük Listeleri ve İç İçe Sözlükler

Gerçek uygulamalarda veriler çoğu zaman tek düzeyli değildir. Bir sınıfta birden fazla öğrenci, her öğrencinin birden fazla notu bulunabilir. Böyle durumlarda listeler ve sözlükler birlikte kullanılır. Amaç, her veriyi anlamlı bir anahtar veya indis altında doğru katmana yerleştirmektir.

==== Sözlük Listeleri: Benzer Kayıtları Sıralı Tutma

Her biri aynı alanlara sahip birden fazla kayıt varsa sözlüklerden oluşan bir liste kullanılabilir. Listenin her elemanı bir öğrenciyi, ürünü veya kitabı temsil eden ayrı bir sözlük olur:

#kod-cikti(baslik: "Sözlük Listesinde Katman Katman Erişim", columns: (1.15fr, 1fr), baslik-yeri: "sag")[
```python
ogrenciler = [
    {"ad": "Ali", "sinif": "9/A", "notlar": [80, 90]},
    {"ad": "Zeynep", "sinif": "9/B", "notlar": [95, 100]}
]

print(ogrenciler[0]["ad"])
print(ogrenciler[1]["sinif"])
print(ogrenciler[1]["notlar"][0])
print(len(ogrenciler))
```
][
```text
Ali
9/B
95
2
```
]

`ogrenciler[1]["notlar"][0]` ifadesi dıştan içe doğru okunur:

+ `ogrenciler[1]`: Listenin ikinci elemanı olan Zeynep'in sözlüğünü verir.
+ `["notlar"]`: Bu sözlükteki not listesini verir.
+ `[0]`: Not listesinin ilk elemanını, yani `95` değerini verir.

Burada ilk köşeli parantez bir *liste indisi*, ikincisi bir *sözlük anahtarı*, üçüncüsü ise yeniden bir *liste indisidir*. Erişim zinciri yazılırken her adımda elimizde hangi veri türünün kaldığını takip etmek hataları önler.

==== Sözlük Listesi Üzerinde Gezinme ve Yeni Kayıt Ekleme

Döngü değişkeni her turda listenin bir sözlük elemanını alır. Alanlara bu sözlük üzerinden erişilir. Yeni kayıt ise sözlük olarak oluşturulup `append()` ile listeye eklenir:

#kod-cikti(baslik: "Kayıtları Gezme ve Kayıt Ekleme", columns: (1.1fr, 1fr))[
```python
ogrenciler = [
    {"ad": "Ali", "notlar": [80, 90]},
    {"ad": "Zeynep", "notlar": [95, 100]}
]

for ogrenci in ogrenciler:
    toplam = sum(ogrenci["notlar"])
    ortalama = toplam / len(ogrenci["notlar"])
    print(f"{ogrenci['ad']}: {ortalama:.1f}")

ogrenciler.append({"ad": "Ece", "notlar": [70, 85]})
print("Yeni kayıt:", ogrenciler[-1])
```
][
```text
Ali: 85.0
Zeynep: 97.5
Yeni kayıt: {'ad': 'Ece', 'notlar': [70, 85]}
```
]

==== İç İçe Sözlükler: Kayıtlara Anahtarla Ulaşma

Kayıtlara bir sınıf adı, öğrenci numarası veya ürün kodu ile hızlıca erişilmek isteniyorsa iç içe sözlük kullanılabilir. Dış sözlüğün değeri, ilgili kaydın ayrıntılarını tutan başka bir sözlüktür:

#kod-cikti(baslik: "İç İçe Sözlükte Erişim ve Güncelleme", columns: (1.15fr, 1fr), baslik-yeri: "sag")[
```python
siniflar = {
    "9/A": {"ogretmen": "Ayşe Yılmaz", "ogrenci_sayisi": 30},
    "9/B": {"ogretmen": "Mehmet Demir", "ogrenci_sayisi": 28}
}

print(siniflar["9/B"]["ogretmen"])
siniflar["9/A"]["ogrenci_sayisi"] += 1
print(siniflar["9/A"])

siniflar["9/C"] = {"ogretmen": "Elif Kaya", "ogrenci_sayisi": 26}
print("Sınıf sayısı:", len(siniflar))
```
][
```text
Mehmet Demir
{'ogretmen': 'Ayşe Yılmaz', 'ogrenci_sayisi': 31}
Sınıf sayısı: 3
```
]

`siniflar["9/A"]["ogrenci_sayisi"] += 1` işleminde önce `"9/A"` sınıfının iç sözlüğü bulunur, ardından o sözlükteki `"ogrenci_sayisi"` değeri artırılır. Yeni bir iç sözlük eklemek için dış anahtara bütün ayrıntı sözlüğü atanabilir.

İç içe sözlüklerin değerlerinde listeler de bulunabilir:

#kod-cikti(columns: (1fr, 1fr))[
```python
siniflar = {
    "9/A": {"ogrenciler": ["Ali", "Ece"]},
    "9/B": {"ogrenciler": ["Mert", "Zeynep", "Can"]}
}

siniflar["9/A"]["ogrenciler"].append("Deniz")
print(siniflar["9/A"]["ogrenciler"])
print("9/B öğrenci sayısı:", len(siniflar["9/B"]["ogrenciler"]))
```
][
```text
['Ali', 'Ece', 'Deniz']
9/B öğrenci sayısı: 3
```
]

==== Eksik Katmanlarda `get()` Kullanımı

İç içe kayıtlarda dış anahtarın bulunmaması durumunda boş bir sözlük varsayılanı vermek, ikinci `get()` çağrısının da güvenle yapılmasını sağlar:

#kod-cikti(columns: (1fr, 1fr))[
```python
siniflar = {"9/A": {"ogretmen": "Ayşe Yılmaz"}}
ogretmen = siniflar.get("9/C", {}).get("ogretmen", "Kayıt yok")
print("9/C öğretmeni:", ogretmen)
```
][
```text
9/C öğretmeni: Kayıt yok
```
]

`siniflar.get("9/C")` tek başına `None` döndüreceği için hemen ardından `.get()` çağırmak `AttributeError` oluşturur. Örnekteki `{}` varsayılanı bu sorunu önler.

#not_block(title: "Hangi Model Seçilmeli?")[
  Kayıtlar sırayla işlenecekse ve konum önemliyse *sözlük listesi* uygundur. Kayıtlara numara, kod veya ad gibi benzersiz bir anahtarla doğrudan erişilecekse *iç içe sözlük* daha kullanışlıdır. Bir modelde her iki yapı da gerektiğinde birlikte bulunabilir.
]

==== Yaygın Hatalar

- Liste ile sözlüğü karıştırıp `ogrenciler["ad"]` yazmak; önce `ogrenciler[0]` gibi bir indisle listedeki sözlük seçilmelidir.
- Bir kaydın içindeki listeye sözlük anahtarıyla erişmeye çalışmak; liste için sayısal indis gerekir.
- `"9/A"` gibi metin anahtarını tırnaksız yazmak veya `9/A` biçiminde aritmetik ifade sanmak.
- Erişim zincirinde katman atlamak; her köşeli parantez yalnızca bir sonraki katmanı seçer.
- `get("9/C").get(...)` zincirinde ilk anahtarın yokluğunu hesaba katmamak; ilk çağrı `None` döndürebilir.
