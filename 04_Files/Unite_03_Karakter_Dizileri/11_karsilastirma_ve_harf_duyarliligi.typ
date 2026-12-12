#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== Karakter Dizilerinde Karşılaştırma ve Büyük/Küçük Harf Duyarlılığı

Karakter dizilerinde `==` operatörü iki metnin aynı karakterleri aynı sırada içerip içermediğini denetler. Karakter sayısı, boşluklar, noktalama işaretleri ve büyük/küçük harf biçimi sonucu etkiler. Örneğin `"Python"` ile `"python"` farklı, `"5"` metni ile `5` sayısı da farklı değerlerdir.

#kod-cikti(baslik: "Eşitlik Karşılaştırması", columns: (30em, auto), baslik-yeri: "sol")[
```python
print("elma" == "elma")
print("Python" == "python")
print("5" == 5)
```
][
```text
True
False
False
```
]

Her karakterin Unicode sisteminde sayısal bir kod noktası vardır ve `ord(karakter)` fonksiyonu bu değeri verir. Büyük ve küçük harflerin kod noktaları farklı olduğu için `==` harf biçimine duyarlıdır. Örneğin `A` kod noktası `65`, `a` kod noktası `97` olduğundan `"A" == "a"` sonucu `False` olur.

#kod-cikti(baslik: "Kod Noktaları ve Harf Duyarlılığı", columns: (30em, auto), baslik-yeri: "sol")[
```python
print("A ve a kodları:", ord("A"), ord("a"))
print("A == a:", "A" == "a")
print("Python == python:", "Python" == "python")
print("İ ve ı kodları:", ord("İ"), ord("ı"))
print("İ == i:", "İ" == "i")
```
][
```text
A ve a kodları: 65 97
A == a: False
Python == python: False
İ ve ı kodları: 304 305
İ == i: False
```
]

Kullanıcıdan alınan metinler, yazım farklılıkları yüzünden doğrudan `==` ile karşılaştırıldığında beklenmedik biçimde `False` dönebilir. Örneğin `"Python"` ile `"  pYTHON  "` aynı anlama gelse de boşluklar ve harf biçimi nedeniyle eşit çıkmaz. Bu farklılıkları gidermek için iki metne de aynı *normalizasyon* işlemi uygulanır:

+ `strip()` metnin başındaki ve sonundaki istenmeyen boşlukları kaldırır.
+ `lower()` bütün harfleri küçük harfe çevirir; `casefold()` ise harf biçiminden bağımsız karşılaştırma için daha güçlü bir dönüşüm sağlar.

Bu metotlar özgün metni değiştirmez, yeni bir karakter dizisi döndürür. Bu nedenle karşılaştırmadan önce her iki tarafa da *aynı* işlemi uygulamak gerekir. Özgün kullanıcı girişini ayrıca saklamak isterseniz normalize edilmiş değeri ayrı bir değişkende tutabilirsiniz.

Python'ın `lower()` ve `casefold()` dönüşümleri Türkçe yerel ayarını otomatik uygulamaz. `I` harfi `i` harfine dönüşürken `ı` harfi `ı` olarak kalır; `İ` harfinin dönüşümünde ise `i` ile birleştirici nokta (U+0307) oluşur. Bu nedenle Türkçe `I/i/İ/ı` eşleştirmelerinde sonuçları test etmek ve gerekiyorsa uygulamaya özel bir dönüşüm kuralı kullanmak gerekir.

#kod-cikti(baslik: [Normalizasyon ve Türkçe Harf Sınırı], columns: (30em, auto), baslik-yeri: "sag")[
```python
kayitli = "Python"
giris = "  pYTHON  "

print("Doğrudan eşitlik:", giris == kayitli)
normal = giris.strip().lower()
print("Normalize eşitlik:", normal == kayitli.lower())
print("I ile ı eşit mi?", "I".lower() == "ı".lower())
print("İ ile i eşit mi?", "İ".lower() == "i".lower())
print("Straße casefold:", "Straße".casefold())
print("İ casefold (ascii):", ascii("İ".casefold()))
print("I/ı eşit mi?", "I".casefold() == "ı".casefold())
```
][
```text
Doğrudan eşitlik: False
Normalize eşitlik: True
I ile ı eşit mi? False
İ ile i eşit mi? False
Straße casefold: strasse
İ casefold (ascii): 'i\u0307'
I/ı eşit mi? False
```
]
