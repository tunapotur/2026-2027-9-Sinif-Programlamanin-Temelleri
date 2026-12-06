#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Karakter Dizilerinde Karşılaştırma ve Büyük/Küçük Harf Duyarlılığı

Karakter dizilerinde `==` operatörü iki metnin aynı karakterleri aynı sırada içerip içermediğini, `!=` operatörü ise farklı olup olmadıklarını denetler. Karakter sayısı, boşluklar, noktalama işaretleri ve büyük/küçük harf biçimi sonucu etkiler. Örneğin `"Python"` ile `"python"` farklı, `"5"` metni ile `5` sayısı da farklı değerlerdir.

`<`, `>`, `<=` ve `>=` operatörleri metinleri *sözlük sırasına benzer biçimde*, ancak doğrudan *Unicode kod noktalarına* göre karşılaştırır. Önce ilk karakterler karşılaştırılır; farklı oldukları ilk konum sonucu belirler. Bir metin diğerinin başlangıcıyla aynıysa daha kısa olan metin küçük kabul edilir. Bu sıralama Türkçe alfabeye veya bilgisayarın dil ayarına göre yapılan özel bir alfabetik sıralama değildir.

#kod-cikti(baslik: "Eşitlik ve Sözlük Sırası Karşılaştırması", columns: (30em, auto), baslik-yeri: "sag")[
```python
print("elma" == "elma")
print("elma" != "armut")
print("armut" < "elma")
print("kar" < "karma")
print("Python" == "python")
print("5" == 5)
```
][
```text
True
True
True
True
False
False
```
]

Her karakterin Unicode sisteminde sayısal bir kod noktası vardır ve `ord(karakter)` fonksiyonu bu değeri verir. Büyük harflerle küçük harflerin kod noktaları farklı olduğu için sıralama sonuçları bazen günlük alfabe beklentisinden uzaklaşabilir. Örneğin temel Latin karakterlerinde büyük `A` kodu `65`, küçük `a` kodu `97` olduğundan `"a" > "A"` sonucu `True` olur.

#kod-cikti(baslik: "Unicode Kod Noktalarının Karşılaştırmaya Etkisi", columns: (30em, auto), baslik-yeri: "sag")[
```python
print("A ve a kodları:", ord("A"), ord("a"))
print("a > A:", "a" > "A")
print("Kod < kod:", "Kod" < "kod")
print("araba < armut:", "araba" < "armut")
print("İ ve ı kodları:", ord("İ"), ord("ı"))
```
][
```text
A ve a kodları: 65 97
a > A: True
Kod < kod: True
araba < armut: True
İ ve ı kodları: 304 305
```
]

Sayı görünümlü metinlerde karşılaştırma sayısal büyüklüğe göre yapılmaz. `"10" < "2"` ifadesinde önce `'1'` ile `'2'` karakterleri karşılaştırıldığı için sonuç `True` olur. Amaç sayısal büyüklüğü karşılaştırmaksa metinler önce `int()` veya `float()` ile uygun sayı türüne dönüştürülmelidir.

#kod-cikti(baslik: "Sayısal Metin Tuzağı", columns: (30em, auto), baslik-yeri: "sag")[
```python
print("Metin olarak:", "10" < "2")
print("Sayı olarak:", 10 < 2)
print("Dönüşümden sonra:", int("10") < int("2"))
```
][
```text
Metin olarak: True
Sayı olarak: False
Dönüşümden sonra: False
```
]

Kullanıcıdan alınan metinleri karşılaştırmadan önce çoğunlukla *normalizasyon* yapılır: `strip()` ile uçlardaki istenmeyen boşluklar kaldırılır, `lower()` veya daha güçlü karşılaştırma için `casefold()` ile harf biçimi ortak hâle getirilir. Bu işlemler yeni metin döndürür; özgün kullanıcı girişini saklamak istiyorsanız normalize edilmiş değeri ayrı bir değişkende tutabilirsiniz.

Python'ın `lower()` ve `casefold()` dönüşümleri Türkçe yerel ayarını otomatik uygulamaz. `I` harfi `i` harfine dönüşürken `ı` harfi `ı` olarak kalır; `İ` harfinin dönüşümünde ise `i` ile birleştirici nokta (U+0307) oluşur. Bu nedenle Türkçe `I/i/İ/ı` eşleştirmelerinde sonuçları test etmek ve gerekiyorsa uygulamaya özel bir dönüşüm kuralı kullanmak gerekir.

#kod-cikti(baslik: "Normalize Ederek Karşılaştırma ve Türkçe Harf Sınırı", columns: (30em, auto), baslik-yeri: "sag")[
```python
kayitli = "Python"
giris = "  pYTHON  "

print("Doğrudan eşitlik:", giris == kayitli)
normal = giris.strip().lower()
print("Normalize eşitlik:", normal == kayitli.lower())
print("I ile ı eşit mi?", "I".lower() == "ı".lower())
print("İ ile i eşit mi?", "İ".lower() == "i".lower())
```
][
```text
Doğrudan eşitlik: False
Normalize eşitlik: True
I ile ı eşit mi? False
İ ile i eşit mi? False
```
]

#not_block(title: "Doğru Operatörü Seçin:")[
  Metnin içeriği aynı mı diye bakmak için `==`, sayısal büyüklüğü karşılaştırmak için sayıya dönüştürülmüş değerlerle `<` veya `>` kullanılır. Harf biçiminden kaynaklanan farklar önemsizse karşılaştırmadan önce her iki metne de aynı normalizasyon işlemi uygulanmalıdır.
]
