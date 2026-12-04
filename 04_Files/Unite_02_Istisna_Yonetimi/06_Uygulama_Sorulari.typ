#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/sorular.typ": soru_bilgi

=== Uygulama Soruları

#let sol-sutun = 2fr
#let sag-sutun = 1fr
#let aralik = 10pt
#let hizala = horizon

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 1: Güvenli Tam Sayı Girişi*\
#soru_bilgi[Konu: `try-except`, `ValueError` · Zorluk: Kolay]

Kullanıcıdan bir tam sayı girmesini isteyin. Kullanıcı sayı yerine harf veya geçersiz bir metin girerse program çökmesin; `"Hata: Lütfen yalnızca tam sayı giriniz!"` uyarısını versin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Bir tam sayı giriniz: on
Hata: Lütfen yalnızca tam sayı giriniz!
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 2: Güvenli Liste Elemanı Seçimi*\
#soru_bilgi[Konu: `IndexError`, `ValueError`, çoklu `except` · Zorluk: Orta]

`dersler = ["Matematik", "Fizik", "Bilişim", "Tarih"]` listesi tanımlayın. Kullanıcıdan bir indeks numarası isteyip ilgili dersi yazdırın. Geçersiz sayı girilirse `ValueError`, `0–3` aralığının dışında bir indeks girilirse `IndexError` yakalayıp kullanıcıyı bilgilendirin. Negatif indekslerin de bu uygulamada kabul edilmediğine dikkat edin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Ders indeksi (0-3): 7
Hata: Geçersiz indeks! 0 ile 3 arası girin.
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 3: Kişi Başı Maliyet Hesabı*\
#soru_bilgi[Konu: `ZeroDivisionError`, `else`, `finally` · Zorluk: Orta]

Kullanıcıdan toplam yemek tutarını ve kişi sayısını alın. Kişi başı düşen tutarı hesaplayın. Sıfıra bölme hatasında `"Kişi sayısı 0 olamaz."` yazdırın; hata oluşmazsa `else` blokunda sonucu yazdırın; en sonda `finally` ile `"Hesaplama oturumu kapatıldı."` mesajını gösterin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Toplam tutar (TL): 450
Kişi sayısı: 3
Kişi başı ödeme: 150.00 TL
Hesaplama oturumu kapatıldı.
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 4: Geçerli Sayı Alana Kadar Tekrarlama*\
#soru_bilgi[Konu: `while True`, `try-except`, `break` · Zorluk: Orta]

Kullanıcı geçerli bir tam sayı girene kadar tekrar tekrar giriş isteyen bir program yazın. Kullanıcı doğru bir sayı girdiğinde karesini ekrana yazdırıp döngüyü sonlandırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Sayı giriniz: abc
Geçersiz giriş, tekrar deneyin.
Sayı giriniz: 9
9 sayısının karesi: 81
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 5: Şifre Uzunluğu Doğrulama (`raise`)*\
#soru_bilgi[Konu: `raise ValueError`, fonksiyon · Zorluk: Orta]

`sifre_kontrol(sifre)` fonksiyonunu yazın. Şifre 8 karakterden kısa ise `raise ValueError("Şifre en az 8 karakter olmalıdır!")` fırlatsın; aksi hâlde `"Şifre kabul edildi."` yazdırsın. Ana programda bu fonksiyonu `try-except` içinde test edin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Şifre belirleyin: 12345
Uyarı: Şifre en az 8 karakter olmalıdır!
```
]
)

#grid(
  columns: (sol-sutun, sag-sutun),
  gutter: aralik,
  align: hizala,
  [
    *Soru 6: Güvenli Ortalama Fonksiyonu*\
#soru_bilgi[Konu: Fonksiyon, `ZeroDivisionError`, `TypeError` · Zorluk: Zor]

Bir liste alıp elemanlarının ortalamasını döndüren `liste_ortalama(sayilar)` fonksiyonunu yazın. Liste boşsa (`ZeroDivisionError`) `"Liste boş, ortalama hesaplanamaz."`, listede sayısal olmayan bir değer varsa (`TypeError`) `"Liste yalnızca sayılardan oluşmalıdır."` mesajını döndürsün.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Sonuç 1: 20.0
Sonuç 2: Liste boş, ortalama hesaplanamaz.
Sonuç 3: Liste yalnızca sayılardan oluşmalıdır.
```
]
)

#block(breakable: false)[
  *Soru 7: Hata Türlerini Ayırt Etme*\
  #soru_bilgi[Konu: Sözdizimi, çalışma zamanı ve mantık hataları · Zorluk: Kolay]

  Aşağıdaki durumların her biri hangi hata türüne aittir?
  + `if yas >= 18` satırında koşulun sonundaki `:` işaretinin unutulması
  + Program çalışırken `10 / 0` işleminin yapılması
  + İki notun ortalamasını hesaplayan programın hata vermeden çalışmasına rağmen `(vize + final) / 2` yerine `(vize + final) / 3` formülünü kullanması
]

#block(breakable: false)[
  *Soru 8: Try-Except-Else-Finally Akışını İzleme*\
  #soru_bilgi[Konu: `except`, `else`, `finally` · Zorluk: Orta]

  Aşağıdaki program kullanıcı `4` girdiğinde ve `abc` girdiğinde ekrana hangi satırları, hangi sırayla yazdırır?
  #kod-blok(width: 100%)[
  ```python
  try:
      sayi = int(input("Sayı: "))
  except ValueError:
      print("Hata")
  else:
      print("Kare:", sayi ** 2)
  finally:
      print("Bitti")
  ```
  ]
]
