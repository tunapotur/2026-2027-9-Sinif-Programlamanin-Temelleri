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
