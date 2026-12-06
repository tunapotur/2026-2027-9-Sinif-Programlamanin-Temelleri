#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== casefold() ile Karşılaştırmaya Uygun Metin Normalizasyonu

`casefold()`, `lower()` metodundan daha güçlü dönüşümler uygular. Örneğin Almancadaki `ß` harfinin casefold karşılığı `ss` olduğundan `"Straße"` ile `"STRASSE"` bu yöntemle eşleşir; yalnızca `lower()` kullanıldığında eşleşmez.

#kod-cikti(baslik: [lower() ve casefold() Arasındaki Fark], columns: (35.7em, auto), baslik-yeri: "sol")[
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

`casefold()` Türkçe dil kurallarını veya bilgisayarın yerel ayarını otomatik olarak uygulamaz. Python'da `I` ve `i` harflerinin casefold karşılığı `i`, `ı` harfininki `ı` olur. `İ` harfi ise `i` ile birleştirici nokta (U+0307) içeren iki kod noktasına dönüşür; dolayısıyla tek başına `i` karakterine eşit olmaz. Bu bir hata değil, Unicode'un dilden bağımsız genel eşleştirme davranışıdır.

Türkçe `I/i/İ/ı` eşleştirmelerinde beklenen sonuç uygulamaya göre değişebilir. Türkçe ad, il veya özel kodları karşılaştırırken test verileriyle davranışı doğrulamak; gerektiğinde açık bir Türkçe dönüşüm tablosu ya da yerel ayar destekleyen uygun bir kütüphane kullanmak gerekir. `casefold()` ayrıca aksanları silmez, boşlukları temizlemez ve metni ekran için biçimlendirme aracı değildir.

#kod-cikti(baslik: "Türkçe I/i/İ/ı Davranışını İnceleme", columns: (32em, auto), baslik-yeri: "sol")[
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
