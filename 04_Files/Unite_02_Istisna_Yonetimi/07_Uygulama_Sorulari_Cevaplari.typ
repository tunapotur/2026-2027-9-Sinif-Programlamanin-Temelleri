#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Uygulama Soruları Cevapları

*Soru 1: Güvenli Tam Sayı Girişi*
#kod-blok(width: 100%)[
  ```python
  try:
      sayi = int(input("Bir tam sayı giriniz: "))
      print(f"Girdiğiniz sayı: {sayi}")
  except ValueError:
      print("Hata: Lütfen yalnızca tam sayı giriniz!")
  ```
]

*Soru 2: Güvenli Liste Elemanı Seçimi*
#kod-blok(width: 100%)[
  ```python
  dersler = ["Matematik", "Fizik", "Bilişim", "Tarih"]
  try:
      indeks = int(input("Ders indeksi (0-3): "))
      print(f"Seçilen ders: {dersler[indeks]}")
  except ValueError:
      print("Hata: Lütfen tam sayı giriniz!")
  except IndexError:
      print("Hata: Geçersiz indeks! 0 ile 3 arası girin.")
  ```
]

*Soru 3: Kişi Başı Maliyet Hesabı*
#kod-blok(width: 100%)[
  ```python
  try:
      tutar = float(input("Toplam tutar (TL): "))
      kisi = int(input("Kişi sayısı: "))
      kisi_basi = tutar / kisi
  except ValueError:
      print("Hata: Geçerli sayısal değerler giriniz.")
  except ZeroDivisionError:
      print("Kişi sayısı 0 olamaz.")
  else:
      print(f"Kişi başı ödeme: {kisi_basi:.2f} TL")
  finally:
      print("Hesaplama oturumu kapatıldı.")
  ```
]

*Soru 4: Geçerli Sayı Alana Kadar Tekrarlama*
#kod-blok(width: 100%)[
  ```python
  while True:
      try:
          sayi = int(input("Sayı giriniz: "))
          print(f"{sayi} sayısının karesi: {sayi ** 2}")
          break
      except ValueError:
          print("Geçersiz giriş, tekrar deneyin.")
  ```
]

*Soru 5: Şifre Uzunluğu Doğrulama (`raise`)*
#kod-blok(width: 100%)[
  ```python
  def sifre_kontrol(sifre):
      if len(sifre) < 8:
          raise ValueError("Şifre en az 8 karakter olmalıdır!")
      print("Şifre kabul edildi.")

  try:
      girilen = input("Şifre belirleyin: ")
      sifre_kontrol(girilen)
  except ValueError as hata:
      print(f"Uyarı: {hata}")
  ```
]

*Soru 6: Güvenli Ortalama Fonksiyonu*
#kod-blok(width: 100%)[
  ```python
  def liste_ortalama(sayilar):
      try:
          return sum(sayilar) / len(sayilar)
      except ZeroDivisionError:
          return "Liste boş, ortalama hesaplanamaz."
      except TypeError:
          return "Liste yalnızca sayılardan oluşmalıdır."

  print("Sonuç 1:", liste_ortalama([10, 20, 30]))
  print("Sonuç 2:", liste_ortalama([]))
  print("Sonuç 3:", liste_ortalama([10, "yirmi", 30]))
  ```
]
