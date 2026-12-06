#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Karakter Metotları

Metotlar, belirli bir veri türüyle birlikte çalışan hazır fonksiyonlardır. Karakter metotları `metin.metot_adi()` biçiminde nokta ile çağrılır; metne göre değişiklik yapma, arama, parçalama, biçimlendirme veya içerik kontrolü gibi işlemleri kolaylaştırır.

Karakter dizileri değiştirilemez olduğu için `replace()`, `upper()` ve `strip()` gibi dönüşüm metotları asıl metni değiştirmez, yeni bir karakter dizisi döndürür. `find()` bir indeks, `count()` bir adet, `is...()` metotları ise mantıksal değer döndürür. Bu nedenle her metodun ne döndürdüğünü bilmek ve gerektiğinde sonucu bir değişkene atamak önemlidir.

==== format() Metodu ve f-string

`format()` metodu, bir metin şablonundaki süslü parantezlerin (`{}`) yerine sırayla verilen değerleri yerleştirir. Böylece metin ve değişkenleri `+` ile parça parça birleştirmeden okunaklı bir çıktı hazırlanabilir. f-string ise karakter dizisinin başına `f` yazılarak oluşturulur ve değişkenlerin ya da ifadelerin doğrudan `{ifade}` içine yazılmasını sağlar.

Her iki yöntemde de sayısal değer için `str()` yazmak gerekmez. f-string içindeki `{puan:.1f}` gibi bir biçim belirteci, ondalık sayının virgülden sonra bir basamakla gösterilmesini sağlar.

#kod-cikti(baslik: "format() ve f-string", columns: (30em, auto), baslik-yeri: "sag")[
```python
ad = "Ece"
sinif = "9-A"
puan = 92.5

metin = "Öğrenci: {}, Sınıf: {}, Puan: {}".format(
    ad, sinif, puan
)
print(metin)
print(f"Öğrenci: {ad}, Sınıf: {sinif}, Puan: {puan}")
print(f"Yıl sonu ortalaması: {puan:.1f}")
```
][
```text
Öğrenci: Ece, Sınıf: 9-A, Puan: 92.5
Öğrenci: Ece, Sınıf: 9-A, Puan: 92.5
Yıl sonu ortalaması: 92.5
```
]

==== zfill() Metodu

`zfill(genislik)` metodu, karakter dizisinin soluna sıfırlar ekleyerek toplam genişliğini belirtilen değere tamamlar. Mevcut uzunluk verilen genişliğe eşitse veya daha uzunsa metin değiştirilmez. Bu metot; sıra, öğrenci ve sipariş numaralarını aynı sayıda basamakla göstermek için yararlıdır.

Sayısal değerlerde kullanmadan önce `str()` dönüşümü yapılmalıdır. Negatif işaret de toplam genişlikte bir karakter sayılır ve sıfırlar işaretten sonra eklenir.

#kod-cikti(baslik: "Numaraları Sıfırla Tamamlama", columns: (30em, auto), baslik-yeri: "sag")[
```python
siparis_no = "42"

print(siparis_no.zfill(5))
print("7".zfill(3))
print("12345".zfill(3))
print("-42".zfill(5))
print(str(125).zfill(6))
```
][
```text
00042
007
12345
-0042
000125
```
]

==== replace() Metodu

`replace(eski, yeni)` metodu, metindeki `eski` alt metnin tüm geçtiği yerleri `yeni` ifadeyle değiştirerek yeni bir metin döndürür. Üçüncü argüman olarak bir sayı verilirse yalnızca soldan itibaren belirtilen adet kadar eşleşme değiştirilir.

Arama büyük/küçük harfe duyarlıdır. Eski ifade bulunamazsa hata oluşmaz; metnin aynısı döndürülür.

#kod-cikti(baslik: "Alt Metin Değiştirme", columns: (30em, auto), baslik-yeri: "sag")[
```python
metin = "mavi kalem, mavi defter"

print(metin.replace("mavi", "kırmızı"))
print(metin.replace("mavi", "kırmızı", 1))
print("Orijinal:", metin)
print("Bulunmayan ifade:", metin.replace("siyah", "yeşil"))
```
][
```text
kırmızı kalem, kırmızı defter
kırmızı kalem, mavi defter
Orijinal: mavi kalem, mavi defter
Bulunmayan ifade: mavi kalem, mavi defter
```
]

==== find() ve index() Metotları

`find(aranan)` ve `index(aranan)` metotları, aranan karakterin veya alt metnin *ilk geçtiği konumun başlangıç indeksini* döndürür. İkisi de bulma durumunda aynı indeksi verir; temel farkları aranan ifade bulunamadığında ortaya çıkar.

`find()` bulamadığında `-1` döndürür ve program hata vermeden devam edebilir. `index()` ise bulamadığında `ValueError: substring not found` istisnası oluşturur. Bu nedenle bulunmama ihtimali varsa `find()` sonucunu `-1` için denetlemek veya `index()` çağrısını `try-except` ile korumak gerekir.

#kod-cikti(baslik: "Konum Bulma ve Bulunamama Durumu", columns: (30em, auto), baslik-yeri: "sag")[
```python
metin = "programlama"

print("a harfinin ilk indeksi:", metin.find("a"))
print("m harfinin ilk indeksi:", metin.index("m"))
print("x için find sonucu:", metin.find("x"))

try:
    print(metin.index("x"))
except ValueError as hata:
    print(type(hata).__name__ + ":", hata)
```
][
```text
a harfinin ilk indeksi: 5
m harfinin ilk indeksi: 6
x için find sonucu: -1
ValueError: substring not found
```
]

==== join() Metodu

`ayrac.join(parca_listesi)` metodu, bir liste gibi sıralı yapıdaki metin parçalarını aralarına `ayrac` yerleştirerek tek bir karakter dizisinde birleştirir. Ayraç olarak boş metin (`""`), boşluk, virgül veya başka bir karakter dizisi seçilebilir.

`join()` bir listenin metodu değil, ayırıcı olarak kullanılan karakter dizisinin metodudur. Birleştirilecek bütün elemanlar `str` türünde olmalıdır; sayılar varsa önceden `str()` ile dönüştürülmelidir.

#kod-cikti(baslik: "Metin Parçalarını Birleştirme", columns: (30em, auto), baslik-yeri: "sag")[
```python
harfler = ["P", "Y", "T", "H", "O", "N"]
kelimeler = ["Python", "ile", "kodlama"]
meyveler = ["Elma", "Armut", "Muz"]

print("-".join(harfler))
print(" ".join(kelimeler))
print(", ".join(meyveler))
print("".join(["2026", "12", "06"]))
```
][
```text
P-Y-T-H-O-N
Python ile kodlama
Elma, Armut, Muz
20261206
```
]

==== split() Metodu

`split()` metodu, bir karakter dizisini ayraçlardan bölerek parçalardan oluşan bir *liste* döndürür. Argüman verilmezse boşluk, sekme ve satır sonu gibi boşluk karakterlerine göre böler; art arda gelen boşlukları tek ayraç gibi değerlendirir.

`split(ayrac)` yazımında belirtilen ayraç esas alınır. İsteğe bağlı ikinci argüman (`maxsplit`), en fazla kaç bölme işlemi yapılacağını belirler. `split()` ile `join()` bu nedenle birbirini tamamlayan metotlardır.

#kod-cikti(baslik: "Metni Listeye Bölme", columns: (30em, auto), baslik-yeri: "sag")[
```python
cumle = "Python ile kodlama"
meyveler = "elma,armut,muz"
tarih = "2026-12-06"

print(cumle.split())
print(meyveler.split(","))
print(tarih.split("-"))
print(tarih.split("-", 1))
```
][
```text
['Python', 'ile', 'kodlama']
['elma', 'armut', 'muz']
['2026', '12', '06']
['2026', '12-06']
```
]

==== strip(), lstrip() ve rstrip() Metotları

`strip()` karakter dizisinin hem başındaki hem sonundaki boşluk karakterlerini kaldırır. `lstrip()` yalnızca sol (*left*) taraftaki, `rstrip()` ise yalnızca sağ (*right*) taraftaki boşlukları temizler. Metnin ortasındaki boşluklara dokunulmaz.

Bu metotlara isteğe bağlı bir karakter grubu da verilebilir; böylece boşluk yerine belirtilen karakterler uçlardan temizlenir. Aşağıdaki örnekte `repr()`, kalan boşlukların tırnak içinde görülmesini sağlamak için kullanılmıştır.

#kod-cikti(baslik: "Baş ve Sondaki Boşlukları Temizleme", columns: (30em, auto), baslik-yeri: "sag")[
```python
ham = "   Python   "

print("strip :", repr(ham.strip()))
print("lstrip:", repr(ham.lstrip()))
print("rstrip:", repr(ham.rstrip()))
print("Orijinal:", repr(ham))
print("Noktaları temizle:", "...Python...".strip("."))
```
][
```text
strip : 'Python'
lstrip: 'Python   '
rstrip: '   Python'
Orijinal: '   Python   '
Noktaları temizle: Python
```
]

==== upper() ve lower() Metotları

`upper()` metodu metindeki küçük harfleri büyük harfe, `lower()` ise büyük harfleri küçük harfe dönüştürür. Rakamlar, boşluklar ve noktalama işaretleri değişmez. Kullanıcı girişlerini karşılaştırmadan önce aynı harf biçimine getirmek için sık kullanılırlar; ancak bu metotlar asıl karakter dizisini değiştirmez.

Python'ın dönüşümleri Türkçe yerel ayarına göre otomatik yapılmaz. Örneğin `"i".upper()` sonucu Türkçe beklentisinin aksine `"İ"` değil `"I"` olur; `"I".lower()` da `"ı"` değil `"i"` verir. Türkçe metinleri karşılaştırırken `i`, `I`, `İ` ve `ı` farkına özellikle dikkat edilmelidir.

#kod-cikti(baslik: "Büyük ve Küçük Harfe Dönüştürme", columns: (30em, auto), baslik-yeri: "sag")[
```python
sehir = "Çanakkale"
cevap = "Evet"

print(sehir.upper())
print(sehir.lower())
print(cevap.lower() == "evet")
print("i harfinin büyüğü:", "i".upper())
print("I harfinin küçüğü:", "I".lower())
print("Orijinal:", sehir)
```
][
```text
ÇANAKKALE
çanakkale
True
i harfinin büyüğü: I
I harfinin küçüğü: i
Orijinal: Çanakkale
```
]

==== title() ve capitalize() Metotları

`title()` metodu her kelimenin ilk harfini büyük, kelimelerin kalan harflerini küçük yapar. Ad ve soyad gibi birden fazla kelimeli ifadeleri başlık biçimine getirmek için kullanılır. `capitalize()` ise yalnızca bütün metnin ilk karakterini büyütür, geri kalan karakterleri küçültür.

Bu iki metodun kapsamı farklıdır: `title()` her kelimeye ayrı ayrı uygulanırken `capitalize()` metnin tamamını tek bir cümle gibi ele alır.

#kod-cikti(baslik: "Başlık ve Cümle Biçimi", columns: (30em, auto), baslik-yeri: "sag")[
```python
ad_soyad = "ece yılmaz"
ders = "bilişim teknolojileri"
mesaj = "MERHABA DÜNYA"

print(ad_soyad.title())
print(ders.title())
print(ders.capitalize())
print(mesaj.capitalize())
```
][
```text
Ece Yılmaz
Bilişim Teknolojileri
Bilişim teknolojileri
Merhaba dünya
```
]

==== isupper(), islower() ve istitle() Metotları

`isupper()` bütün harflerin büyük, `islower()` bütün harflerin küçük olup olmadığını denetler. `istitle()` ise metnin başlık biçiminde olup olmadığını, yani kelimelerin uygun baş harf düzenine sahip olup olmadığını kontrol eder. Üçü de sonuç olarak `True` veya `False` döndürür; metni dönüştürmez.

Rakamlar ve boşluklar gibi büyük/küçük harf özelliği olmayan karakterler sonucu tek başına belirlemez. Ancak sonucun `True` olabilmesi için metinde en az bir harf bulunmalı ve bütün harfler ilgili koşulu sağlamalıdır.

#kod-cikti(baslik: "Harf Biçimi Kontrolleri", columns: (30em, auto), baslik-yeri: "sag")[
```python
print("PYTHON".isupper())
print("Python".isupper())
print("PYTHON 101".isupper())
print("python".islower())
print("Python".islower())
print("Python Dersi".istitle())
print("Python dersi".istitle())
print("123".isupper())
```
][
```text
True
False
True
True
False
True
False
False
```
]

==== isalpha(), isdigit() ve isalnum() Metotları

`isalpha()` metnin yalnızca harflerden, `isdigit()` yalnızca rakamlardan, `isalnum()` ise yalnızca harf ve rakamlardan oluşup oluşmadığını denetler. `isalnum()` için harf ve rakamlar birlikte bulunabilir; boşluk, tire, nokta veya ondalık ayırıcı bulunması sonucu `False` yapar.

Bu metotlar boş karakter dizisinde `False` döndürür. Türkçe harfler Unicode karakterleri olarak tanındığı için `"Çiğdem".isalpha()` sonucu `True` olur. Yine de `isdigit()` sonucunun `True` olması, metnin ondalık sayı olduğu anlamına gelmez; örneğin `"12.5"` nokta içerdiği için `False` verir.

#kod-cikti(baslik: "Harf ve Rakam Kontrolleri", columns: (30em, auto), baslik-yeri: "sag")[
```python
print("Çiğdem".isalpha())
print("Python 3".isalpha())
print("2026".isdigit())
print("12.5".isdigit())
print("Python3".isalnum())
print("Python 3".isalnum())
print("Boş metin:", "".isalnum())
```
][
```text
True
False
True
False
True
False
Boş metin: False
```
]

==== isspace() Metodu

`isspace()` metodu, boş olmayan bir karakter dizisinin tamamının boşluk türündeki karakterlerden oluşup oluşmadığını denetler. Normal boşluğun yanında sekme (`\t`) ve satır sonu (`\n`) karakterleri de boşluk olarak kabul edilir.

Metinde tek bir harf veya rakam varsa sonuç `False` olur. Boş karakter dizisinde hiçbir boşluk karakteri bulunmadığı için `"".isspace()` da `False` döndürür.

#kod-cikti(baslik: "Boşluk Karakteri Kontrolü", columns: (30em, auto), baslik-yeri: "sag")[
```python
print("   ".isspace())
print(" \t\n".isspace())
print(" A ".isspace())
print("".isspace())
```
][
```text
True
True
False
False
```
]

==== center(), ljust() ve rjust() Metotları

`center(genislik)` metni ortalar, `ljust(genislik)` sola, `rjust(genislik)` ise sağa hizalar. Belirtilen genişliğe ulaşmak için boş kalan yerlere varsayılan olarak boşluk eklenir; isteğe bağlı ikinci argümanla tek karakterlik farklı bir doldurma işareti seçilebilir.

Bu metotlar menü ve tablo görünümlü çıktılar hazırlamayı kolaylaştırır. Verilen genişlik metnin uzunluğundan küçük veya ona eşitse metin aynen döndürülür.

#kod-cikti(baslik: "Metni Hizalama ve Doldurma", columns: (30em, auto), baslik-yeri: "sag")[
```python
ders = "Python"

print(ders.center(12, "*"))
print(ders.ljust(12, "."))
print(ders.rjust(12, "."))
print("|" + ders.center(12) + "|")
print(ders.rjust(4, "."))
```
][
```text
***Python***
Python......
......Python
|   Python   |
Python
```
]

==== count() Metodu

`count(aranan)` metodu, bir karakterin veya alt metnin karakter dizisinde kaç kez geçtiğini tam sayı olarak döndürür. Arama büyük/küçük harfe duyarlıdır ve aranan ifade yoksa `0` sonucu verilir.

Sayım, çakışmayan eşleşmeler üzerinden yapılır. İsteğe bağlı başlangıç ve bitiş indeksleri verilerek yalnızca metnin belirli bir bölümünde sayım yapılabilir.

#kod-cikti(baslik: "Karakter ve Alt Metin Sayma", columns: (30em, auto), baslik-yeri: "sag")[
```python
metin = "programlama"

print("a harfi sayısı:", metin.count("a"))
print("pro alt metni:", metin.count("pro"))
print("Büyük A sayısı:", metin.count("A"))
print("0 dahil, 9 hariç a sayısı:", metin.count("a", 0, 9))
print("aaaa içinde aa:", "aaaa".count("aa"))
```
][
```text
a harfi sayısı: 3
pro alt metni: 1
Büyük A sayısı: 0
0 dahil, 9 hariç a sayısı: 2
aaaa içinde aa: 2
```
]

==== startswith() ve endswith() Metotları

`startswith(ifade)` metodu karakter dizisinin belirtilen ifadeyle başlayıp başlamadığını, `endswith(ifade)` ise belirtilen ifadeyle bitip bitmediğini denetler. Her ikisi de mantıksal `True` veya `False` değeri döndürür.

Dosya uzantısı, ürün kodu öneki veya metnin başlığı kontrol edilirken kullanışlıdırlar. Kontroller büyük/küçük harfe duyarlıdır; `".PY"` ile `".py"` aynı kabul edilmez.

#kod-cikti(baslik: "Başlangıç ve Bitiş Kontrolü", columns: (30em, auto), baslik-yeri: "sag")[
```python
dosya = "odev.py"

print("odev ile başlıyor mu?", dosya.startswith("odev"))
print("py ile başlıyor mu?", dosya.startswith("py"))
print(".py ile bitiyor mu?", dosya.endswith(".py"))
print(".txt ile bitiyor mu?", dosya.endswith(".txt"))
```
][
```text
odev ile başlıyor mu? True
py ile başlıyor mu? False
.py ile bitiyor mu? True
.txt ile bitiyor mu? False
```
]

==== removeprefix() ve removesuffix() Metotları

`removeprefix(onek)` metodu, karakter dizisi verilen önekle başlıyorsa bu öneki baştan bir kez kaldırır. `removesuffix(sonek)` ise verilen sonek metnin sonunda bulunuyorsa onu bir kez kaldırır. Her iki metot da yeni bir karakter dizisi döndürür.

Aranan önek veya sonek yoksa hata oluşmaz, metnin aynısı döndürülür. Bunlar `strip()` gibi uçlardaki karakter kümelerini tekrar tekrar temizlemez; yalnızca tam olarak eşleşen başlangıç veya bitiş ifadesini kaldırır.

#kod-cikti(baslik: "Önek ve Sonek Kaldırma", columns: (30em, auto), baslik-yeri: "sag")[
```python
dosya = "rapor_final.pdf"

print(dosya.removeprefix("rapor_"))
print(dosya.removesuffix(".pdf"))
print(dosya.removeprefix("ödev_"))
print(dosya.removesuffix(".txt"))
print("Orijinal:", dosya)
```
][
```text
final.pdf
rapor_final
rapor_final.pdf
rapor_final.pdf
Orijinal: rapor_final.pdf
```
]
