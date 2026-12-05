#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Genel Uygulama Soruları Cevapları

*Soru 1: Güvenli Vücut Kitle İndeksi (VKİ) Hesaplayıcı*
#kod-blok(width: 100%)[
  ```python
  def vki_hesapla(kilo, boy):
      return kilo / (boy ** 2)

  try:
      kilo = float(input("Kilonuz (kg): "))
      boy = float(input("Boyunuz (m): "))
      vki = vki_hesapla(kilo, boy)
  except ValueError:
      print("Hata: Lütfen sayısal değer giriniz.")
  except ZeroDivisionError:
      print("Hata: Boy 0 olamaz.")
  else:
      if vki < 18.5:
          durum = "Zayıf"
      elif vki < 25:
          durum = "Normal"
      else:
          durum = "Fazla Kilolu"
      print(f"VKİ: {vki:.2f} - Durum: {durum}")
  ```
]

#pagebreak()
*Soru 2: Güvenli Sayı Tahmin Oyunu*
#kod-blok(width: 100%)[
  ```python
  import random

  def oyun_baslat():
      gizli = random.randint(1, 50)
      hak = 5
      deneme = 0
      kazandi = False
      while hak > 0:
          try:
              tahmin = int(input("Tahmin (1-50): "))
          except ValueError:
              print("Hata: Geçerli bir tam sayı giriniz!")
              continue
          if tahmin < 1 or tahmin > 50:
              print("Lütfen 1-50 arasında bir sayı girin.")
              continue
          deneme += 1
          hak -= 1
          if tahmin == gizli:
              kazandi = True
              print(f"Tebrikler! {deneme}. denemede bildiniz.")
              break
          elif tahmin < gizli:
              print("Daha büyük bir sayı deneyin.")
          else:
              print("Daha küçük bir sayı deneyin.")
      if not kazandi:
          print(f"Hakkınız bitti! Sayı: {gizli}")

  oyun_baslat()
  ```
]

*Soru 3: Öğrenci Not Listesi Analiz Fonksiyonu*
#kod-blok(width: 100%)[
  ```python
  def not_ozeti(notlar):
      if len(notlar) == 0:
          raise ValueError("Not listesi boş olamaz!")
      toplam = 0
      en_yuksek = notlar[0]
      en_dusuk = notlar[0]
      for n in notlar:
          toplam += n
          if n > en_yuksek:
              en_yuksek = n
          if n < en_dusuk:
              en_dusuk = n
      ortalama = toplam / len(notlar)
      print(f"Sınıf Ortalaması: {ortalama:.2f}")
      print(f"En Yüksek Not: {en_yuksek}")
      print(f"En Düşük Not: {en_dusuk}")
  try:
      not_ozeti([70, 95, 55, 85])
      not_ozeti([])  # Boş liste için raise yolunu test etme
  except ValueError as e:
      print(f"Hata: {e}")
  ```
]

#pagebreak()
*Soru 4: Alışveriş Sepeti ve İndirim Motoru*
#kod-blok(width: 100%)[
  ```python
  def sepet_tutari(fiyatlar, indirim_orani=10):
      toplam = sum(fiyatlar)
      return toplam - (toplam * indirim_orani / 100)

  sepet = []
  while True:
      try:
          fiyat = float(input("Ürün fiyatı (Çıkış 0): "))
      except ValueError:
          print("Geçersiz fiyat! Sayı giriniz.")
          continue
      if fiyat == 0:
          break
      if fiyat < 0:
          print("Geçersiz fiyat! Negatif değer giremezsiniz.")
          continue
      sepet.append(fiyat)
  print(f"İndirimli Toplam: {sepet_tutari(sepet):.2f} TL")
  ```
]

*Soru 5: Modüler ATM Simülasyonu*
#kod-blok(width: 100%)[
  ```python
  def para_cek(mevcut_bakiye, miktar):
      if miktar <= 0:
          raise ValueError("Çekilecek tutar 0'dan büyük olmalıdır!")
      if miktar > mevcut_bakiye:
          raise ValueError("Yetersiz bakiye!")
      return mevcut_bakiye - miktar
  bakiye = 1000.0
  while True:
      secim = input("1-Bakiye  2-Para Çek  3-Çıkış: ")
      if secim == "1":
          print(f"Mevcut bakiye: {bakiye:.2f} TL")
      elif secim == "2":
          try:
              tutar = float(input("Çekilecek tutar: "))
              bakiye = para_cek(bakiye, tutar)
              print(f"Yeni bakiye: {bakiye:.2f} TL")
          except ValueError as hata:
              print(f"İşlem Hatası: {hata}")
      elif secim == "3":
          print("İyi günler dileriz.")
          break
      else:
          print("Geçersiz seçim!")
  ```
]

*Soru 6: Güvenli Çarpım Tablosu Üretici*
#kod-blok(width: 100%)[
  ```python
  def carpim_tablosu(n):
      if n < 1 or n > 10:
          raise ValueError("1-10 arası değer girin.")
      for i in range(1, n + 1):
          satir = ""
          for j in range(1, n + 1):
              satir += f"{i}x{j}={i * j}  "
          print(satir)

  try:
      boyut = int(input("Tablo boyutu (1-10): "))
      carpim_tablosu(boyut)
  except ValueError as e:
      print(f"Hata: {e}")
  ```
]

#pagebreak()
*Soru 7: Rastgele Parola Önerici*
#kod-blok(width: 100%)[
  ```python
  import random

  def parola_uret(uzunluk=8):
      karakterler = "abcdefghijkmnopqrstuvwxyz0123456789"
      parola = ""
      for _ in range(uzunluk):
          parola += random.choice(karakterler)
      return parola

  try:
      boy = int(input("Parola uzunluğu: "))
      if boy <= 0:
          raise ValueError("Uzunluk pozitif olmalıdır!")
      print(f"Önerilen Parola: {parola_uret(boy)}")
  except ValueError as e:
      print(f"Hata: {e}")

  print(f"Varsayılan uzunluk (8): {parola_uret()}")
  ```
]

*Soru 8: Tek-Çift Ayırıcı ve Matematiksel Özet*
#kod-blok(width: 100%)[
  ```python
  import math

  def sayilari_ayir(liste):
      ciftler = []
      tekler = []
      for s in liste:
          if s % 2 == 0:
              ciftler.append(s)
          else:
              tekler.append(s)
      print(f"Çiftler: {ciftler}")
      print(f"Tekler: {tekler}")
      try:
          karekok = math.sqrt(sum(ciftler))
      except ValueError:
          print("Çiftler toplamı negatif; karekök alınamaz.")
      else:
          print(f"Çiftler toplamının karekökü: {karekok:.2f}")

  sayilar = []
  while len(sayilar) < 5:
      try:
          deger = int(input(f"{len(sayilar) + 1}. tam sayı: "))
          sayilar.append(deger)
      except ValueError:
          print("Lütfen tam sayı giriniz!")

  print(f"Sayılar: {sayilar}")
  sayilari_ayir(sayilar)
  ```
]

*Soru 9: Asal Sayı Kontrolü (Fonksiyon ile)*
#kod-blok(width: 100%)[
  ```python
  def asal_mi(sayi):
      toplam = 0
      for i in range(1, sayi + 1):
          if sayi % i == 0:
              toplam += 1
      return toplam == 2

  sayi = int(input("Bir sayı giriniz: "))
  if asal_mi(sayi):
      print("Asal Sayı")
  else:
      print("Asal Sayı Değil")
  ```
]

#pagebreak()
*Soru 10: Permütasyon Hesabı (Fonksiyon ile)*
#kod-blok(width: 100%)[
  ```python
  def faktoriyel(sayi):
      sonuc = 1
      for i in range(1, sayi + 1):
          sonuc *= i
      return sonuc

  def permutasyon(n, r):
      return faktoriyel(n) // faktoriyel(n - r)

  n = int(input("n değeri: "))
  r = int(input("r değeri: "))
  print(f"P({n}, {r}) = {permutasyon(n, r)}")
  ```
]

*Soru 11: Fibonacci Sayıları (Fonksiyon ile)*
#kod-blok(width: 100%)[
  ```python
  def fibonacci_yazdir(n):
      a = 0
      b = 1
      while a < n:
          print(a, end=" ")
          temp = a
          a = b
          b = temp + b
      print()

  n = int(input("Üst sınır (n): "))
  fibonacci_yazdir(n)
  ```
]

*Soru 12: Mükemmel Sayı Kontrolü (Fonksiyon ile)*
#kod-blok(width: 100%)[
  ```python
  def mukemmel_mi(sayi):
      bolen_toplam = 0
      for i in range(1, sayi):
          if sayi % i == 0:
              bolen_toplam += i
      return sayi == bolen_toplam

  sayi = int(input("Bir sayı giriniz: "))
  if mukemmel_mi(sayi):
      print("Mükemmel Sayı")
  else:
      print("Mükemmel Sayı Değil")
  ```
]
