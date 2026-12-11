#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== Sözlükte in Operatörü ve len() Fonksiyonu

==== `len()` ile Öge Sayısını Bulma

Bir sözlüğün kaç kayıt tuttuğunu `len()` fonksiyonu verir. `len(sozluk)` sözlükteki *anahtar-değer çiftlerinin sayısını* döndürür.

#kod-cikti(baslik: "len() ile Öge ve İçerik Sayısı", columns: (1fr, 1fr), baslik-yeri: "sag", aciklama:[`len(ogrenci)` sonucu `9` değil `3`'tür; liste değerinin uzunluğu ayrıca `len(ogrenci["notlar"])` ile bulunur.])[
```python
ogrenci = {
    "ad": "Ece",
    "numara": 112,
    "notlar": [80, 90, 85]
}

print("Sözlükteki öge sayısı:", len(ogrenci))
print("Not sayısı:", len(ogrenci["notlar"]))
print("Boş sözlüğün uzunluğu:", len({}))
```
][
```text
Sözlükteki öge sayısı: 3
Not sayısı: 3
Boş sözlüğün uzunluğu: 0
```
]

==== `in` ve `not in` ile Anahtar Kontrolü
Belirli bir anahtarın bulunup bulunmadığını denetlemek için `in` operatörü kullanılır. `anahtar in sozluk` ifadesi, anahtar sözlükte varsa `True`, yoksa `False` döndürür; `not in` bunun tersini verir. *Sözlükteki üyelik kontrolü varsayılan olarak değerleri değil, anahtarları inceler.*

#kod-cikti(baslik: "in Operatörü Anahtarları Kontrol Eder", columns: (1.5fr, 1fr), baslik-yeri: "sol")[
```python
ogrenci = {"ad": "Ece", "numara": 112, "aktif": True}

print("ad" in ogrenci)
print("soyad" in ogrenci)
print("soyad" not in ogrenci)
print("Ece" in ogrenci)
print("Ece" in ogrenci.values())
```
][
```text
True
False
True
False
True
```
]

`"Ece"` bir değer olduğundan `"Ece" in ogrenci` sonucu `False` olur. Değerlerde arama için `ogrenci.values()`, anahtar kontrolü için kısaca `anahtar in ogrenci` kullanılır (`anahtar in ogrenci.keys()` de geçerlidir).

==== Karar Yapılarıyla Kullanım

Bir alanın olup olmamasına göre farklı işlem yapmak için `in`, `if` ile birlikte kullanılabilir. Böylece olmayan anahtara doğrudan erişmekten kaynaklanan `KeyError` önlenebilir:

#kod-cikti(baslik: "Stok Kaydını Güvenli Denetleme", columns: (1.8fr, 1fr), baslik-yeri: "sag")[
```python
stok = {"Kalem": 25, "Defter": 0, "Silgi": 8}
urun = "Defter"

if urun in stok:
    print(f"{urun} için stok kaydı var: {stok[urun]} adet")
else:
    print(f"{urun} için stok kaydı bulunamadı.")

if "Kalemtıraş" not in stok:
    stok["Kalemtıraş"] = 5

print("Güncel kayıt sayısı:", len(stok))
```
][
```text
Defter için stok kaydı var: 0 adet
Güncel kayıt sayısı: 4
```
]

Bu örnekte `"Defter"` anahtarının değeri `0` olsa da anahtar mevcuttur; dolayısıyla `in` kontrolü `True` olur. Anahtarın varlığı ile stok miktarının sıfırdan büyük olması farklı kontrollerdir.

#not_block(title: "Büyük-Küçük Harf ve Tür Duyarlılığı:")[
  Metin anahtarlarında `"Kalem" in stok` ile `"kalem" in stok` aynı kontrol değildir. Ayrıca `1` ile `"1"` farklı anahtarlardır. Kullanıcıdan alınan metinlerdeki harf biçimini ve baş-son boşlukları uygun şekilde düzenlemek yanlış eşleşmeleri azaltır.
]

==== Yaygın Hatalar

- `len(sozluk)` sonucunu anahtar ve değerlerin toplam adedi olarak düşünmek; sonuç yalnızca öge (çift) sayısıdır.
- `"Ece" in ogrenci` yazarak değerleri aradığını sanmak; doğrudan sözlükte yapılan kontrol anahtarlarla sınırlıdır.
- Değeri `0`, `False` veya boş liste olan bir anahtarı yok saymak; `in`, değerin içeriğine değil anahtarın varlığına bakar.
- `len()` yerine `sozluk.len()` yazmak; `len()` yerleşik bir fonksiyondur ve `len(sozluk)` biçiminde çağrılır.
- Anahtar kontrolü yapmadan `sozluk[anahtar]` erişimini güvenli sanmak; kontrol ile erişim arasında anahtar silinirse `KeyError` oluşur.
