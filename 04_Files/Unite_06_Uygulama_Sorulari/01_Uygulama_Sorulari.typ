#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/sorular.typ": soru_bilgi

== Bölüm Kod Uygulamaları
=== Genel Uygulama Soruları

#let sol-sutun = 2fr
#let sag-sutun = 1fr
#let aralik = 10pt
#let hizala = top

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 1: Güvenli Vücut Kitle İndeksi (VKİ) Hesaplayıcı*\
#soru_bilgi[Bölüm 2 (Tür Dönüşümü, Operatörler) + Bölüm 3 (`if-elif-else`) + Bölüm 4 (Fonksiyon, `try-except`) · Zorluk: Orta]

Boy (metre) ve kilo (kg) bilgisini parametre olarak alan `vki_hesapla(kilo, boy)` fonksiyonunu yazın ($"VKİ" = "kilo" / "boy"^2$). Ana programda kullanıcıdan verileri `try-except` içinde alın; harf girilirse `ValueError`, boy `0` girilirse `ZeroDivisionError` yakalayın. Geçerli değerlerde VKİ sonucuna göre `"Zayıf"` (`< 18.5`), `"Normal"` (`18.5 ≤ VKİ < 25`) veya `"Fazla Kilolu"` (`>= 25`) durumunu yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Kilonuz (kg): 68
Boyunuz (m): 1.75
VKİ: 22.20 - Durum: Normal
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun+0.2fr),
  gutter: aralik,
  align: hizala,
  [
    *Soru 2: Güvenli Sayı Tahmin Oyunu*\
#soru_bilgi[Bölüm 3 (`while`, `if-elif-else`) + Bölüm 4 (`random`, `try-except`) · Zorluk: Orta]

`random.randint(1, 50)` ile 1–50 arası gizli bir sayı tutan `oyun_baslat()` fonksiyonunu yazın. Kullanıcıya 5 tahmin hakkı verin. Kullanıcı sayı yerine metin girerse `ValueError` yakalayıp hak kaybetmeden tekrar giriş isteyin. `1–50` aralığı dışındaki tahminleri de hak düşürmeden yeniden isteyin. Tahmin küçükse `"Daha büyük"`, büyükse `"Daha küçük"`, doğruysa `"Tebrikler!"` yazdırıp oyunu bitirin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Tahmin (1-50): otuz
Hata: Geçerli bir tam sayı giriniz!
Tahmin (1-50): 25
Daha büyük bir sayı deneyin.
Tahmin (1-50): 38
Tebrikler! 2. denemede bildiniz.
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 3: Öğrenci Not Listesi Analiz Fonksiyonu*\
#soru_bilgi[Bölüm 3 (Listeler, `for`, `if`) + Bölüm 4 (Fonksiyon, `return`, `raise`) · Zorluk: Orta]

Notlardan oluşan bir listeyi parametre olarak alan `not_ozeti(notlar)` fonksiyonunu yazın. Liste boşsa `raise ValueError("Not listesi boş olamaz!")` fırlatsın. Aksi hâlde `for` döngüsüyle en yüksek notu, en düşük notu ve ortalamayı hesaplayıp ekrana yazdıran yapıyı `try-except` içinde çalıştırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Sınıf Ortalaması: 76.25
En Yüksek Not: 95
En Düşük Not: 55
Hata: Not listesi boş olamaz!
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 4: Alışveriş Sepeti ve İndirim Motoru*\
#soru_bilgi[Bölüm 2 (Operatörler, `f-string`) + Bölüm 3 (`while`, Listeler) + Bölüm 4 (Varsayılan Parametre, `try-except`) · Zorluk: Orta]

`sepet_tutari(fiyatlar, indirim_orani=10)` fonksiyonu listedeki tüm ürün fiyatlarını toplayıp indirim oranını düşerek net tutarı `return` ile döndürsün. Ana programda kullanıcı `"0"` girene kadar ürün fiyatlarını bir listeye ekleyin; geçersiz girişleri `ValueError` ile, negatif fiyatları ise ayrıca kontrol ederek engelleyin ve sonunda `%10` varsayılan indirimli tutarı yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Ürün fiyatı (Çıkış 0): 120
Ürün fiyatı (Çıkış 0): abc
Geçersiz fiyat! Sayı giriniz.
Ürün fiyatı (Çıkış 0): 80
Ürün fiyatı (Çıkış 0): 0
İndirimli Toplam: 180.00 TL
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun+0.1fr),
  gutter: aralik,
  align: hizala,
  [
    *Soru 5: Modüler ATM Simülasyonu*\
#soru_bilgi[Bölüm 2 (`float`, `f-string`) + Bölüm 3 (`while`, `if-elif-else`) + Bölüm 4 (Fonksiyon, `global`/parametre, `raise`, `try-except`) · Zorluk: Zor]

`bakiye = 1000.0` başlangıç bakiyesiyle çalışan bir ATM programı yazın. `para_cek(mevcut_bakiye, miktar)` fonksiyonu, çekilmek istenen miktar `0` veya negatifse ya da `mevcut_bakiye`'den büyükse `raise ValueError(...)` fırlatsın; geçerliyse kalan bakiyeyi döndürsün. Menüde (`1: Bakiye`, `2: Para Çek`, `3: Çıkış`) tüm hataları `try-except` ile yönetin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
1-Bakiye  2-Para Çek  3-Çıkış: 2
Çekilecek tutar: 1500
İşlem Hatası: Yetersiz bakiye!
1-Bakiye  2-Para Çek  3-Çıkış: 2
Çekilecek tutar: 250
Yeni bakiye: 750.00 TL
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 6: Güvenli Çarpım Tablosu Üretici*\
#soru_bilgi[Bölüm 3 (İç içe `for`, `range`) + Bölüm 4 (Fonksiyon, `try-except`, `raise`) · Zorluk: Orta]

Parametre olarak aldığı `n` sayısına göre `1`'den `n`'e kadar çarpım tablosunu yazdıran `carpim_tablosu(n)` fonksiyonunu yazın. `n` değeri `1` ile `10` arasında değilse `raise ValueError("1-10 arası değer girin.")` fırlatsın. Ana programda kullanıcıdan alınan değerle fonksiyonu `try-except` içinde çağırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Tablo boyutu (1-10): 3
1x1=1  1x2=2  1x3=3
2x1=2  2x2=4  2x3=6
3x1=3  3x2=6  3x3=9
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun+0.04fr),
  gutter: aralik,
  align: hizala,
  [
    *Soru 7: Rastgele Parola Önerici*\
#soru_bilgi[Bölüm 3 (`for`, `in`, `len`) + Bölüm 4 (`random`, Fonksiyon) · Zorluk: Orta]

Kullanıcıya istenen uzunlukta (varsayılan `8` karakter) rastgele bir parola üreten `parola_uret(uzunluk=8)` fonksiyonunu yazın. Fonksiyon harf ve rakamlardan oluşan bir karakter havuzundan `random.choice()` ve `for` döngüsüyle parola oluşturup `return` etsin. Ana programda kullanıcı geçersiz uzunluk girerse `try-except` ile uyarın. Ayrıca `parola_uret()` biçimindeki çağrıyla varsayılan uzunluğu da test edin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Parola uzunluğu: 10
Önerilen Parola: k7m2p9a4x1
Varsayılan uzunluk (8): m3k8p2a9
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun+0.25fr),
  gutter: aralik,
  align: hizala,
  [
    *Soru 8: Tek-Çift Ayırıcı ve Matematiksel Özet*\
#soru_bilgi[Bölüm 2 (`%`) + Bölüm 3 (Listeler, `for`, `.append()`) + Bölüm 4 (`math.sqrt`, Fonksiyon, `try-except`) · Zorluk: Zor]

Kullanıcıdan `5` adet tam sayı alarak bir listeye ekleyen (hatalı girişlerde `ValueError` yakalayıp tekrar soran) ve ardından `sayilari_ayir(liste)` fonksiyonu ile çift sayılar ile tek sayıları ayrı listelere ayıran bir program yazın. Program girilen listeyi, tek ve çift listelerini ve çift sayıların toplamının karekökünü (`math.sqrt`) ekrana yazdırsın. Çiftlerin toplamı negatifse karekök almak yerine `"Çiftler toplamı negatif; karekök alınamaz."` uyarısını versin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Sayılar: [4, 7, 12, 9, 20]
Çiftler: [4, 12, 20]
Tekler: [7, 9]
Çiftler toplamının karekökü: 6.00
```
]
)

=== Önceki Bölümden Fonksiyonla Yeniden Çözülecek Uygulamalar

Aşağıdaki sorular, *Bölüm 3 (Karar Yapıları ve Döngüler)* içindeki *Bölüm Kod Uygulamaları* başlığında yer alan *Soru 14–17* problemlerinin fonksiyon tanımlanarak yeniden çözülmesi için hazırlanmıştır.

#grid(
  columns: (sol-sutun, sag-sutun+0.15fr),
  gutter: aralik,
  align: hizala,
  [
    *Soru 9: Asal Sayı Kontrolü (Fonksiyon ile)*\
#soru_bilgi[Bölüm 3 (Soru 14) + Bölüm 4 (Fonksiyon, `return`) · Zorluk: Orta]

Bölüm 3'teki *Soru 14*'te yer alan asal sayı kontrolü problemini, `asal_mi(sayi)` fonksiyonu tanımlayarak yeniden çözün.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Bir sayı giriniz: 7
Asal Sayı
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun+0.15fr),
  gutter: aralik,
  align: hizala,
  [
    *Soru 10: Permütasyon Hesabı (Fonksiyon ile)*\
#soru_bilgi[Bölüm 3 (Soru 15) + Bölüm 4 (Fonksiyon, `return`) · Zorluk: Orta]

Bölüm 3'teki *Soru 15*'te yer alan permütasyon hesabı problemini, fonksiyon (`faktoriyel` / `permutasyon`) tanımlayarak yeniden çözün.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
n değeri: 5
r değeri: 2
P(5, 2) = 20
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun+0.15fr),
  gutter: aralik,
  align: hizala,
  [
    *Soru 11: Fibonacci Sayıları (Fonksiyon ile)*\
#soru_bilgi[Bölüm 3 (Soru 16) + Bölüm 4 (Fonksiyon) · Zorluk: Orta]

Bölüm 3'teki *Soru 16*'da yer alan Fibonacci sayılarını bulan kodu, `fibonacci_yazdir(n)` fonksiyonu tanımlayarak yeniden çözün.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Üst sınır (n): 150
0 1 1 2 3 5 8 13 21 34 55 89 144
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun+0.15fr),
  gutter: aralik,
  align: hizala,
  [
    *Soru 12: Mükemmel Sayı Kontrolü (Fonksiyon ile)*\
#soru_bilgi[Bölüm 3 (Soru 17) + Bölüm 4 (Fonksiyon, `return`) · Zorluk: Orta]

Bölüm 3'teki *Soru 17*'de yer alan mükemmel sayı kontrolü problemini, `mukemmel_mi(sayi)` fonksiyonu tanımlayarak yeniden çözün.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Bir sayı giriniz: 6
Mükemmel Sayı
```
]
)

=== Ünite 03: Karakter Dizileri Devam Uygulamaları

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 13: Kullanıcı Girişinde Metin Karşılaştırma*\
#soru_bilgi[Ünite 03 (`==`, `!=`, `<`, harf duyarlılığı, `strip()` + `lower()`) · Zorluk: Orta]

`kayitli = "Robotik"` ve `giris = "  rOBOTIK  "` değerlerini kullanın. Girişin kayıtlı değere doğrudan eşit ve farklı olma durumlarını `==` ve `!=` ile yazdırın. `kayitli == "robotik"` karşılaştırmasıyla büyük/küçük harf duyarlılığını gösterin. Ardından iki metni de `strip()` ve `lower()` ile normalize ederek eşitliği yeniden deneyin. Son olarak `"Bilişim" < "Matematik"` sonucunu yazdırıp metinlerin sözlük düzenine göre karşılaştırıldığını gözlemleyin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Doğrudan eşit mi: False
Doğrudan farklı mı: True
Harf duyarlı eşitlik: False
Normalize eşitlik: True
Bilişim < Matematik: True
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 14: Satır ve Karakter Türü Analizi*\
#soru_bilgi[Ünite 03 (`splitlines()`, indeks/dilimleme, `isalpha()`, `isdigit()`, `isalnum()`) · Zorluk: Orta]

`kayitlar = "  Ece  \r\n\r\n1453\n Deniz \n9A12\n"` metnini `splitlines()` ile ayırın ve ham satır sayısını yazdırın. Her satırı `strip()` ile temizleyip boş satırları atlayın. Temiz kayıtları bir listede toplayın; her kaydı `isalpha()`, `isdigit()` veya `isalnum()` ile *Ad*, *Numara* ya da *Sınıf kodu* olarak sınıflandırıp sıra numarasıyla yazdırın. Son olarak listenin ilk ve son kaydını indeksle, ilk kaydın ilk iki karakterini ve son kaydın tersini dilimlemeyle gösterin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Ham satır sayısı: 5
1. Ece | Ad
2. 1453 | Numara
3. Deniz | Ad
4. 9A12 | Sınıf kodu
İlk kayıt: Ece
Son kayıt: 9A12
İlk 2 karakter: Ec
Son kaydın tersi: 21A9
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 15: casefold() ile Yinelenen Takımları Ayıklama*\
#soru_bilgi[Ünite 03 (`splitlines()`, `strip()` + `casefold()`, liste üyeliği, döngü) · Zorluk: Zor]

`metin = "  Alfa  \nBETA\n alfa \n\nWeiß\nWEISS\nGama\n"` verisini satırlara ayırın. Satırları temizleyip boş olanları atlayın; her takım için karşılaştırma anahtarını `casefold()` ile üretin. Anahtar daha önce görüldüyse kaydı yinelenen saysın, aksi hâlde özgün takım adını ve anahtarı ayrı listelere eklesin. Özgün takımları ilk görülme sıralarıyla numaralandırarak, yinelenen kayıt sayısını ve `Weiß` için üretilen `casefold()` anahtarını yazdırın. Böylece `alfa`/`Alfa` ve `Weiß`/`WEISS` eşleşmelerini tek programda gözlemleyin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
1. Alfa
2. BETA
3. Weiß
4. Gama
Yinelenen kayıt: 2
Weiß casefold: weiss
```
]
)

=== Ünite 04: Sözlük Veri Yapısı Devam Uygulamaları

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 16: Şablon Kopyalama ve İç İçe Değişiklik*\
#soru_bilgi[Ünite 04 (referans, `copy()`, `dict()`, sığ kopya, iç içe sözlük, `pop()`/`get()`) · Zorluk: Orta]

`sablon = {"rol": "öğrenci", "ayarlar": {"dil": "tr", "bildirim": True}}` yapısından `referans = sablon`, `kopya1 = sablon.copy()` ve `kopya2 = dict(sablon)` oluşturun. `kopya1`in rolünü `"veli"`, iç ayarının dilini `"en"` yapın; `kopya2`den `rol` anahtarını `pop()` ile çıkarın; `referans` üzerinden şablona `aktif = True` ekleyin. Örnek çıktıdaki alanları yazdırın. Üst düzey değişikliklerin ayrılmasına karşın iç `ayarlar` sözlüğünün sığ kopyalarla paylaşıldığını gözlemleyin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Şablon rolü: öğrenci
Şablon dili: en
copy() rolü: veli
dict() rolü: Silindi
dict() dili: en
Şablonda aktif var mı: True
referans is sablon: True
kopya1 is sablon: False
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 17: Satışları Kategoriye Göre Gruplama ve Sıralama*\
#soru_bilgi[Ünite 04 (`setdefault()`, iç içe sayaç, `items()`, `sorted()` ve `key=lambda`) · Zorluk: Zor]

`satislar = [("Kalem", "Kırtasiye", 20), ("Mouse", "Elektronik", 300), ("Defter", "Kırtasiye", 50), ("Roman", "Kitap", 150), ("Silgi", "Kırtasiye", 10)]` listesini kullanın. Her kategori için `{"adet": 0, "tutar": 0}` başlangıç özetini `setdefault()` ile oluşturun; satış adedini ve tutarını toplayın. Özetleri önce kategori anahtarına göre alfabetik yazdırın. Sonra `items()` ögelerini tutara göre azalan sıralayıp sıra numarasıyla gösterin. Sıralamada yalnızca `sorted()` kullanın; özgün sözlüğü sıralamayın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Elektronik | 1 satış | 300 TL
Kitap | 1 satış | 150 TL
Kırtasiye | 3 satış | 80 TL
Tutara göre sıralama:
1. Elektronik - 300 TL
2. Kitap - 150 TL
3. Kırtasiye - 80 TL
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 18: Kulüp Kayıtlarında CRUD ve Bütçe Raporu*\
#soru_bilgi[Ünite 04 (ekleme, `update()`, `pop()`, `items()`, iç içe değere göre sıralama) · Zorluk: Zor]

`kulupler = {"Robotik": {"uye": 12, "butce": 5000}, "Müzik": {"uye": 8, "butce": 3000}, "Resim": {"uye": 5, "butce": 1500}}` sözlüğüyle başlayın. `Bilişim` kulübünü `10` üye ve `4000` TL bütçeyle ekleyin; Müzik kulübünün üye sayısını `update()` ile `10` yapın; Resim kulübünü `pop()` ile silip adını yazdırın. Kalan kulüpleri iç sözlükteki `butce` değerine göre azalan sıralayın. Son olarak `items()` veya `values()` üzerinde döngü kurarak toplam üye sayısını ve toplam bütçeyi yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Silinen kulüp: Resim
Bütçe sıralaması:
Robotik: 5000 TL
Bilişim: 4000 TL
Müzik: 3000 TL
Toplam üye: 32
Toplam bütçe: 12000 TL
```
]
)

=== Ünite 05: Dosya İşlemleri Devam Uygulamaları

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 19: Katılım Dosyası Oluşturma ve Günlük Ekleme*\
#soru_bilgi[Ünite 05 (`pathlib`, `with open()`, UTF-8, `write()`/`writelines()`, `"a"`, `readline()`/`splitlines()`) · Zorluk: Orta]

`Path("etkinlik_verileri")` klasörünü `mkdir(parents=True, exist_ok=True)` ile oluşturun ve içindeki `katilim.txt` dosyasını kullanın. Dosyayı UTF-8 ve `"w"` moduyla açıp başlığı `write()` ile, `Elif` ve `Can` satırlarını `writelines()` ile yazın. `"a"` modunda `Deniz` satırını ekleyin. Dosyayı yeniden okurken başlığı `readline()` ile, kalan metni `read().splitlines()` ile alın. Başlığı, katılımcıları sıra numarasıyla ve toplam katılımcı sayısını yazdırın; her metin satırının sonunda `\n` bulunsun.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Etkinlik: Kodlama
1. Elif
2. Can
3. Deniz
Katılımcı sayısı: 3
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 20: JSON Laboratuvar Verisini Güvenli Okuma*\
#soru_bilgi[Ünite 05 (`json.dump()`/`load()`, iç içe veri, `FileNotFoundError`, `JSONDecodeError`) · Zorluk: Zor]

`{"atolye": "Fizik", "malzemeler": [{"ad": "Pil", "adet": 4}, {"ad": "Kablo", "adet": 8}]}` verisini `laboratuvar.json` dosyasına `ensure_ascii=False` ve `indent=4` ile kaydedin. `veri_yukle(yol)` fonksiyonu dosyayı UTF-8 ile okuyup `json.load()` sonucunu döndürsün; eksik dosyada `FileNotFoundError`, bozuk JSON'da `JSONDecodeError` yakalayarak örnek çıktıdaki mesajları versin ve `None` döndürsün. Geçerli dosyadan atölyeyi, malzeme türü sayısını ve ilk malzemeyi yazdırın. Ardından içeriği `{"atolye": ` olan `bozuk.json` dosyasını oluşturup fonksiyonu bu dosya ve bulunmayan `eksik.json` için çağırarak iki hata yolunu da test edin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Atölye: Fizik
Malzeme türü: 2
İlk malzeme: Pil (4 adet)
Hata: Geçersiz JSON: bozuk.json
Hata: Dosya bulunamadı: eksik.json
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 21: Robotik Kulübü Envanteri ve İşlem Günlüğü*\
#soru_bilgi[Ünite 05 (JSON kalıcılığı, iç içe veri, metin günlüğü, hata kontrolü, oku–değiştir–kaydet) · Zorluk: Zor]

`envanter.json` ve `islem.log` kullanan kapsamlı bir program yazın:
+ JSON dosyası varsa yükleyin. Yoksa `Pil` (`4` adet, kritik sınır `2`) ve `Kablo` (`1` adet, kritik sınır `2`) içeren, kulüp adı `Robotik` olan bir yapı oluşturun. Bozuk JSON'da dosyayı silmeden hata verip programı sonlandırın.
+ Pil sayısını `2` artırın. `LED` (`6` adet, kritik sınır `3`) yoksa ekleyin; aynı kaydı ikinci kez eklemeyin.
+ Yapılan işlemleri `islem.log` dosyasına `"a"` modunda UTF-8 satırlar olarak yazın. Envanteri `ensure_ascii=False`, `indent=4` ile kaydedip yeniden yükleyin.
+ Malzemeleri ada göre sıralayıp adedi ve durumu yazdırın. Adet kritik sınırdan küçükse `Kritik`, değilse `Yeterli` olsun; toplam adedi de gösterin.

Örnek çıktı, dosyaların bulunmadığı *ilk çalıştırmaya* aittir.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Yeni envanter oluşturuldu.
İşlem günlüğü güncellendi.
Kablo | 1 adet | Kritik
LED | 6 adet | Yeterli
Pil | 6 adet | Yeterli
Toplam malzeme: 13 adet
```
]
)
