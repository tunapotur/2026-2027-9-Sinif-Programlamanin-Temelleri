#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/sorular.typ": soru_bilgi

=== Uygulama Soruları

#let sol-sutun = 2fr
#let sag-sutun = 1.2fr

#[
#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: 10pt,
  align: top,
  [
    *Soru 1: Karakter Sayısı ve İndeksleme*\
#soru_bilgi[Konu: `len()`, pozitif ve negatif indeks · Zorluk: Kolay]

`metin = "PROGRAMLAMA"` karakter dizisini oluşturun. Metnin karakter sayısını, ilk karakterini, dördüncü karakterini (`3`. indeks) ve son karakterini negatif indeks kullanarak ekrana yazdırın.

  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
Karakter sayısı: 11
İlk karakter: P
Dördüncü karakter: G
Son karakter: A
```
]
)

]

#[
#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: 10pt,
  align: top,
  [
    *Soru 2: Dilimleme ile Metin Parçalama*\
#soru_bilgi[Konu: `[başlangıç:bitiş:adım]`, negatif indeks, ters çevirme · Zorluk: Kolay]

`metin = "PROGRAMLAMA"` ifadesini kullanarak ilk `7` karakteri, son `4` karakteri, baştan sona ikişer adımla seçilen karakterleri ve metnin tamamen ters çevrilmiş hâlini dilimleme ile yazdırın.
  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
İlk 7 karakter: PROGRAM
Son 4 karakter: LAMA
İkişer adımla: PORMAA
Ters metin: AMALMARGORP
```
]
)
]

#[
#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: 10pt,
  align: top,
  [
    *Soru 3: Değiştirilemezlik ve Yeni Metin Üretme*\
#soru_bilgi[Konu: immutable yapı, birleştirme, dilimleme · Zorluk: Kolay]

`ad = "DENİZ"` değişkenindeki ilk karakter olan `D` harfini, `ad[0] = "C"` atamasını *kullanmadan* `C` ile değiştirin. `"C"` ile özgün metnin uygun dilimini birleştirerek `yeni_ad` adında yeni bir karakter dizisi oluşturun; eski ve yeni metni ayrı ayrı yazdırın.
  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
Eski metin: DENİZ
Yeni metin: CENİZ
```
]
)
]

#[
#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: 10pt,
  align: top,
  [
    *Soru 4: Döngü ile Sesli Harf ve İndeks Analizi*\
#soru_bilgi[Konu: `for`, `range(len())`, `in`, `join()` · Zorluk: Orta]

`kelime = "programlama"` metnindeki sesli harfleri (`a, e, i, o, u`) `for` döngüsüyle sayın. Ayrıca `a` harfinin geçtiği bütün indeksleri bir listede metin olarak toplayıp `join()` ile virgülle ayırarak yazdırın. Sesli harf sayımında `count()` kullanmayın.
  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
Sesli harf sayısı: 4
a harflerinin indeksleri: 5, 8, 10
```
]
)
]

#[
#grid(
  columns: (sol-sutun, sag-sutun+0.4fr),
  gutter: 10pt,
  align: top,
  [
    *Soru 5: Metni Temizleme ve Yeniden Birleştirme*\
#soru_bilgi[Konu: `strip()`, `split()`, `len()`, `join()` · Zorluk: Orta]

`ham = "  Python,ile,kodlama,öğreniyorum  "` metninin başındaki ve sonundaki boşlukları temizleyin. Temiz metni virgüllerden bir listeye bölüp kelime sayısını yazdırın; ardından listedeki kelimeleri önce boşlukla, sonra tireyle birleştirerek ekrana yazın.
  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
Temiz metin: Python,ile,kodlama,öğreniyorum
Kelime sayısı: 4
Boşlukla: Python ile kodlama öğreniyorum
Tireyle: Python-ile-kodlama-öğreniyorum
```
]
)
]

#block(breakable: false)[
#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: 10pt,
  align: top,
  [
    *Soru 6: Kayıt Verisi İçerik Kontrolü*\
#soru_bilgi[Konu: `isalpha()`, `isdigit()`, `isalnum()`, `islower()`, `isspace()` · Zorluk: Orta]

`ad = "Çiğdem"`, `numara = "1453"`, `sinif_kodu = "9A"`, `parola = "python"` ve `mesaj = " \t"` değerlerini tanımlayın. Uygun `is...()` metotlarıyla adın yalnızca harf, numaranın yalnızca rakam, sınıf kodunun harf/rakam, parolanın tamamen küçük harf ve mesajın yalnızca boşluk karakterlerinden oluşup oluşmadığını yazdırın.
  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
Ad yalnızca harf mi: True
Numara yalnızca rakam mı: True
Sınıf kodu harf/rakam mı: True
Parola küçük harf mi: True
Mesaj yalnızca boşluk mu: True
```
]
)
]

#[
#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: 10pt,
  align: top,
  [
    *Soru 7: Biçimlendirilmiş Öğrenci Kartı*\
#soru_bilgi[Konu: `title()`, `zfill()`, `format()`, f-string, hizalama metotları · Zorluk: Orta]

`ad = "ece yılmaz"`, `numara = 42` ve `puan = 92.5` değerlerini kullanın. Adı `title()` ile düzeltip `center(24, "*")` ile ortalayın. Numarayı dört basamaklı olacak şekilde sıfırla doldurup `format()` ile yazdırın. Son satırda `"Puan"` ifadesini `ljust(10, ".")` ile, bir ondalık basamaklı puanı `rjust(7)` ile hizalayarak f-string kullanarak oluşturun.
  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
*******Ece Yılmaz*******
Numara: 0042
Puan......   92.5
```
]
)
]

#[
#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: 10pt,
  align: top,
  [
    *Soru 8: Güvenli Arama ve Sayım*\
#soru_bilgi[Konu: `find()`, `index()`, `count()`, `ValueError`, döngü · Zorluk: Orta]

`metin = "programlama"` üzerinde sırayla `"a"` ve `"x"` karakterlerini arayın. Her karakter için `find()` ve `index()` sonucunu ve `count()` ile adedini yazdırın. `index()` aradığını bulamadığında programın durmaması için `ValueError` istisnasını yakalayın ve örnek çıktıdaki mesajı verin.
  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
a için find sonucu: 5
a için index sonucu: 5
a harfi adedi: 3
x için find sonucu: -1
x için index hatası: ValueError
x harfi adedi: 0
```
]
)
]

#[
#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: 10pt,
  align: top,
  [
    *Soru 9: Rapor Dosyalarını Süzme ve Adlarını Ayıklama*\
#soru_bilgi[Konu: `startswith()`, `endswith()`, `removeprefix()`, `removesuffix()`, döngü · Zorluk: Orta]

`dosyalar = ["rapor_final.pdf", "ödev.txt", "rapor_deneme.pdf"]` listesini gezin. Yalnızca `rapor_` ile başlayıp `.pdf` ile biten dosyaları seçin; öneki ve uzantıyı kaldırarak kalan rapor adını yazdırın. Koşula uymayan dosyaları `"Atlandı:"` mesajıyla gösterin.
  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
Rapor adı: final
Atlandı: ödev.txt
Rapor adı: deneme
```
]
)
]

#[

    *Soru 10: Kapsamlı Metin Analizi Raporu*\
#soru_bilgi[Konu: temizleme, bölme, sayma, döngü, dilimleme ve metotların birlikte kullanımı · Zorluk: Zor]

Kullanıcıdan bir metin alın. Başındaki ve sonundaki boşlukları `strip()` ile temizleyip özgün temiz metni yazdırın. Karşılaştırmalar için küçük harfe çevrilmiş kopyasını kullanarak kelime sayısını, normal boşluklar kaldırıldığındaki karakter sayısını, `for` döngüsüyle sesli harf (`a, e, i, o, u`) sayısını, `a` harfi adedini ve metnin tersini bulun. Son olarak normal boşluklardan arındırılmış küçük harfli metnin palindrom olup olmadığını (`[::-1]` ile karşılaştırarak) belirtin.
  ],

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Metin giriniz:   Python programlama  
Temiz metin: Python programlama
Kelime sayısı: 2
Boşluksuz uzunluk: 17
Sesli harf sayısı: 5
a harfi sayısı: 3
Ters metin: amalmargorp nohtyp
Palindrom mu: Hayır
```
]


#[
*Soru 11: Metin Sıralaması ve Normalize Kullanıcı Karşılaştırması*\
#soru_bilgi[Konu: `==`, `<`, Unicode sıralaması, sayısal metin, `strip()` + `lower()` · Zorluk: Orta]

`metin1 = "10"`, `metin2 = "2"`, `kayitli = "Python"` ve `giris = "  pYTHON  "` değerlerini kullanın. `"10" < "2"` metin karşılaştırmasının ve aynı değerlerin `int()` dönüşümünden sonraki sayısal karşılaştırmasının sonuçlarını yazdırın. Ardından kullanıcı girişini önce doğrudan, sonra her iki tarafa `strip()` ve `lower()` uygulayarak kayıtlı değerle karşılaştırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Metin sıralaması ("10" < "2"): True
Sayısal sıralama (10 < 2): False
Doğrudan kullanıcı eşleşmesi: False
Normalize kullanıcı eşleşmesi: True
```
]
]

#[
*Soru 12: Farklı Satır Sonlarını ve Boş Satırları İşleme*\
#soru_bilgi[Konu: `splitlines()`, `keepends=True`, `\n`, `\r\n`, `\r`, boş satırlar · Zorluk: Orta]

`metin = "Birinci\nİkinci\r\nÜçüncü\rDördüncü"` ifadesini `splitlines()` ile satırlara ayırıp satır listesini ve satır sayısını yazdırın. Aynı metni `keepends=True` ile bölerek satır sonlarının korunmuş biçimini gösterin. Son olarak `"Başlık\n\nGövde\n"` metnindeki boş satırın korunduğunu ve sondaki satır sonu için fazladan boş eleman oluşmadığını liste çıktısıyla gösterin.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Satırlar: ['Birinci', 'İkinci', 'Üçüncü', 'Dördüncü']
Satır sayısı: 4
Satır sonlarıyla: ['Birinci\n', 'İkinci\r\n', 'Üçüncü\r', 'Dördüncü']
Boş satır örneği: ['Başlık', '', 'Gövde']
```
]
]

#[
#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: 10pt,
  align: top,
  [
    *Soru 13: casefold() ile Harf Duyarsız Eşleştirme*\
#soru_bilgi[Konu: `lower()` / `casefold()` farkı, normalizasyon, Türkçe `I/i/İ/ı` · Zorluk: Zor]

`birinci = "Straße"` ve `ikinci = "STRASSE"` metinlerinin önce `lower()`, sonra `casefold()` uygulanmış hâllerinin eşitliğini karşılaştırın. `kayitli = "Python"` ve `giris = "  pYTHON  "` değerlerini `strip()` ve `casefold()` ile normalize ederek eşleştirin. Son olarak `ascii("İ".casefold())` sonucunu ve `casefold()` kullanılmasına rağmen `"İ" == "i"` ile `"I" == "ı"` karşılaştırmalarının neden farklı kaldığını gösteren mantıksal sonuçları yazdırın.
  ],
output-box(title: "Örnek Ekran Çıktısı")[
```text
lower eşitliği: False
casefold eşitliği: True
Normalize kullanıcı eşleşmesi: True
İ casefold: 'i\u0307'
İ ile i eşleşmesi: False
I ile ı eşleşmesi: False
```
]
)
]
