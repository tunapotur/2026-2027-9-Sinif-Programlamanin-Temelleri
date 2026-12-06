#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== casefold() ile Karşılaştırmaya Uygun Metin Normalizasyonu

`casefold()` metodu, bir karakter dizisini Unicode kurallarına göre *büyük/küçük harften bağımsız karşılaştırmaya* uygun hâle getirir. `lower()` çoğunlukla metni kullanıcıya küçük harfli biçimde göstermek için kullanılırken `casefold()` iki metnin harf biçiminden bağımsız olarak eşleşip eşleşmediğini denetlemek için tercih edilir. Her iki metot da yeni karakter dizisi döndürür ve özgün metni değiştirmez.

`casefold()`, `lower()` metodundan daha güçlü dönüşümler uygular. Bazı karakterleri yalnızca küçültmekle kalmaz, karşılaştırma için birden fazla karaktere dönüştürebilir. Örneğin Almancadaki `ß` harfinin casefold karşılığı `ss` olduğundan `"Straße"` ile `"STRASSE"` bu yöntemle eşleşir; yalnızca `lower()` kullanıldığında eşleşmez.

#kod-cikti(baslik: "lower() ve casefold() Arasındaki Fark", columns: (30em, auto), baslik-yeri: "sag")[
```python
birinci = "Straße"
ikinci = "STRASSE"

print("Birinci lower:", birinci.lower())
print("İkinci lower:", ikinci.lower())
print("lower eşitliği:", birinci.lower() == ikinci.lower())
print("Birinci casefold:", birinci.casefold())
print("İkinci casefold:", ikinci.casefold())
print("casefold eşitliği:", birinci.casefold() == ikinci.casefold())
```
][
```text
Birinci lower: straße
İkinci lower: strasse
lower eşitliği: False
Birinci casefold: strasse
İkinci casefold: strasse
casefold eşitliği: True
```
]

Kullanıcı girişlerini karşılaştırırken `casefold()` tek başına boşlukları temizlemez. Bu nedenle önce `strip()` ile baş ve sondaki istenmeyen boşlukları kaldırmak, ardından `casefold()` uygulamak çoğunlukla gerekir. Aynı normalizasyon adımları karşılaştırılan iki tarafa da uygulanmalıdır.

#kod-cikti(baslik: "Kullanıcı Girişini Normalize Ederek Karşılaştırma", columns: (30em, auto), baslik-yeri: "sag")[
```python
kayitli = "Python"
giris = "  pYTHON  "
normal = giris.strip().casefold()

print("Yalnızca casefold:", repr(giris.casefold()))
print("strip + casefold:", repr(normal))
print("Eşleşti:", normal == kayitli.strip().casefold())
print("Özgün giriş:", repr(giris))
```
][
```text
Yalnızca casefold: '  python  '
strip + casefold: 'python'
Eşleşti: True
Özgün giriş: '  pYTHON  '
```
]

`casefold()` Türkçe dil kurallarını veya bilgisayarın yerel ayarını otomatik olarak uygulamaz. Python'da `I` ve `i` harflerinin casefold karşılığı `i`, `ı` harfininki `ı` olur. `İ` harfi ise `i` ile birleştirici nokta (U+0307) içeren iki kod noktasına dönüşür; dolayısıyla tek başına `i` karakterine eşit olmaz. Bu bir hata değil, Unicode'un dilden bağımsız genel eşleştirme davranışıdır.

Türkçe `I/i/İ/ı` eşleştirmelerinde beklenen sonuç uygulamaya göre değişebilir. Türkçe ad, il veya özel kodları karşılaştırırken test verileriyle davranışı doğrulamak; gerektiğinde açık bir Türkçe dönüşüm tablosu ya da yerel ayar destekleyen uygun bir kütüphane kullanmak gerekir. `casefold()` ayrıca aksanları silmez, boşlukları temizlemez ve metni ekran için biçimlendirme aracı değildir.

#kod-cikti(baslik: "Türkçe I/i/İ/ı Davranışını İnceleme", columns: (30em, auto), baslik-yeri: "sag")[
```python
print("I:", ascii("I".casefold()))
print("i:", ascii("i".casefold()))
print("İ:", ascii("İ".casefold()))
print("ı:", ascii("ı".casefold()))
print("İ ile i eşit mi?", "İ".casefold() == "i".casefold())
print("I ile ı eşit mi?", "I".casefold() == "ı".casefold())
```
][
```text
I: 'i'
i: 'i'
İ: 'i\u0307'
ı: '\u0131'
İ ile i eşit mi? False
I ile ı eşit mi? False
```
]

#not_block(title: "Ne Zaman Hangisi?")[
  Metni görüntülemek için küçük harfe çevirirken `lower()`, genel Unicode metinlerinde harf biçiminden bağımsız eşleştirme yaparken `casefold()` tercih edilir. Kullanıcı girişinde `strip()` eklemeyi ve Türkçe `I/i/İ/ı` davranışını ayrıca test etmeyi unutmayın.
]
