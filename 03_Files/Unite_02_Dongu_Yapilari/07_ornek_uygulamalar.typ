#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Örnek Uygulamalar

==== Belirli Sayıda Tekrarla Toplama (`for` Döngüsü)

1'den 5'e kadar (5 dâhil) olan sayıların toplamını `for` ve `range()` kullanarak hesaplayalım.

#kod-cikti(baslik: "1'den 5'e Kadar Sayıların Toplamı", columns: (31em, auto), baslik-yeri: "sag")[
  ```python
  toplam = 0
  for sayi in range(1, 6):
      toplam += sayi
  print(f"1'den 5'e kadar toplam: {toplam}")
  ```
][
  ```text
  1'den 5'e kadar toplam: 15
  ```
]

==== Kullanıcıdan Çıkış Değeri Gelene Kadar Tekrar

Kullanıcının kaç adet sayı veya komut gireceği önceden bilinmediğinde, belirlenen özel bir *çıkış (nöbetçi / sentinel) değeri* gelene kadar `while` döngüsü ile veri alınır.

#kod-cikti(baslik: "0 Girilene Kadar Sayıları Toplama", columns: (31em, auto))[
  ```python
  toplam = 0
  sayi = int(input("Sayı giriniz (Çıkış için 0): "))
  while sayi != 0:
      toplam += sayi
      sayi = int(input("Sayı giriniz (Çıkış için 0): "))
  print(f"Girilen sayıların toplamı: {toplam}")
  ```
][
  ```text
  Sayı giriniz (Çıkış için 0): 12
  Sayı giriniz (Çıkış için 0): 8
  Sayı giriniz (Çıkış için 0): 5
  Sayı giriniz (Çıkış için 0): 0
  Girilen sayıların toplamı: 25
  ```
]

==== Geçerli Veri Girilene Kadar Tekrar

Kullanıcıdan alınan verinin beklenen aralıkta veya biçimde olmasını garanti altına almak için *girdi doğrulama (input validation)* yapılır. Kullanıcı hatalı veri girdiği sürece `while` döngüsü uyarı verip yeniden giriş ister.

#kod-cikti(baslik: "0–100 Arası Geçerli Not İsteme", columns: (31em, auto))[
  ```python
  notu = int(input("Sınav notunuzu giriniz (0-100): "))
  while notu < 0 or notu > 100:
      print("Hata! 0-100 arası not giriniz.")
      notu = int(input("Sınav notunuzu giriniz (0-100): "))

  print(f"Geçerli not kaydedildi: {notu}")
  ```
][
  ```text
  Sınav notunuzu giriniz (0-100): 120
  Hata! 0-100 arası not giriniz.
  Sınav notunuzu giriniz (0-100): -5
  Hata! 0-100 arası not giriniz.
  Sınav notunuzu giriniz (0-100): 85
  Geçerli not kaydedildi: 85
  ```
]

==== Belirli Bir Sayıya Kadar Çift Sayıları Yazdırma

Kullanıcıdan alınan bir üst sınıra kadar olan çift sayıları `for` döngüsü ve `%` (mod) operatörü ile ekrana yazdıralım.

#kod-cikti(baslik: "1'den N'e Kadar Çift Sayılar", columns: (31em, auto))[
  ```python
  sinir = int(input("Üst sınırı giriniz: "))
  for sayi in range(1, sinir + 1):
      if sayi % 2 == 0:
          print(sayi, end=" ")
  ```
][
  ```text
  Üst sınırı giriniz: 10
  2 4 6 8 10
  ```
]
