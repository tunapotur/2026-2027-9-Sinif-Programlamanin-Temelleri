#import "/pageGeneralConfig.typ": *
#import "/lib/not-block.typ": *
#import "/lib/kod-bloklari.typ": *
#import "/lib/icerik-tablo.typ": *
#import "/lib/yardimcilar.typ": *

#pagebreak()
=== Genel Uygulama Soruları Cevapları

*Soru 1: Elektrik Faturası Kademe Hesabı*
#kod-blok(width: 100%)[
  ```python
  tuketim = float(input("Aylık tüketim (kWh): "))

  if tuketim <= 150:
      birim = 1.50
  elif tuketim <= 300:
      birim = 2.20
  else:
      birim = 3.00

  print(f"Birim fiyat: {birim:.2f} TL")
  print(f"Fatura tutarı: {tuketim * birim:.2f} TL")
  ```
]

*Soru 2: İndirim Kuponu ve Üyelik Kontrolü*
#kod-blok(width: 100%)[
  ```python
  tutar = float(input("Alışveriş tutarı (TL): "))
  kupon = input("Kupon kodu: ")

  if kupon.upper() == "INDIRIM20" and tutar >= 250:
      odeme = tutar * 0.80
      print(f"İndirim uygulandı! Ödenecek tutar: {odeme:.2f} TL")
  else:
      print(f"Ödenecek tutar: {tutar:.2f} TL")
  ```
]

*Soru 3: Artık Yıl (Leap Year) Kontrolü*
#kod-blok(width: 100%)[
  ```python
  yil = int(input("Yıl giriniz: "))
  if (yil % 4 == 0 and yil % 100 != 0) or (yil % 400 == 0):
      print(f"{yil} bir artık yıldır.")
  else:
      print(f"{yil} artık yıl değildir.")
  ```
]

*Soru 4: Faktöriyel Hesaplama*
#kod-blok(width: 100%)[
  ```python
  n = int(input("Faktöriyeli hesaplanacak sayı: "))
  faktoriyel = 1

  for i in range(1, n + 1):
      faktoriyel *= i

  print(f"{n}! = {faktoriyel}")
  ```
]

*Soru 5: Sayı Tahmin Hakkı (3 Hak)*
#kod-blok(width: 100%)[
  ```python
  gizli = 42
  hak = 3
  bildi = False

  while hak > 0 and not bildi:
      tahmin = int(input(f"Tahmininiz (Kalan hak {hak}): "))
      if tahmin == gizli:
          bildi = True
      else:
          hak -= 1

  if bildi:
      print("Tebrikler, bildiniz!")
  else:
      print(f"Hakkınız bitti, sayı {gizli} idi.")
  ```
]

*Soru 6: İç İçe Döngü ile Ters Yıldız Üçgeni*
#kod-blok(width: 100%)[
  ```python
  for satir in range(5, 0, -1):
      for _ in range(satir):
          print("*", end=" ")
      print()
  ```
]

#pagebreak()
*Soru 7: Alışveriş Sepeti Yönetimi*
#kod-blok(width: 100%)[
  ```python
  sepet = ["Ekmek", "Süt", "Yumurta"]
  sepet.append("Peynir")
  sepet.remove("Süt")
  print("Güncel sepet:", sepet)
  print("Sepetteki ürün sayısı:", len(sepet))
  ```
]

*Soru 8: En Yüksek 3 Notu Bulma*
#kod-blok(width: 100%)[
  ```python
  notlar = [55, 92, 74, 88, 63, 98, 70]
  notlar.sort(reverse=True)
  print("En yüksek 3 not:", notlar[:3])
  ```
]

*Soru 9: Tekrar Eden Kelimeyi Sayma*
#kod-blok(width: 100%)[
  ```python
  kelimeler = ["python", "kod", "python", "veri", "python", "döngü"]
  print(f"'python' kelimesi {kelimeler.count('python')} kez geçiyor.")
  print(f"İlk bulunduğu indis: {kelimeler.index('python')}")
  ```
]

*Soru 10: Dinamik Not Girişi ve Geçen/Kalan Analizi*
#kod-blok(width: 100%)[
  ```python
  notlar = []
  girdi = input("Not giriniz (Çıkış için q): ")

  while girdi.lower() != "q":
      puan = int(girdi)
      if 0 <= puan <= 100:
          notlar.append(puan)
      else:
          print("Geçersiz not! 0-100 arası giriniz.")
      girdi = input("Not giriniz (Çıkış için q): ")

  if len(notlar) > 0:
      toplam = 0
      gecenler = []
      for n in notlar:
          toplam += n
          if n >= 50:
              gecenler.append(n)
      print(f"Toplam geçerli not: {len(notlar)}, Ortalama: {toplam / len(notlar):.1f}")
      print("Geçen notlar:", gecenler)
  ```
]

*Soru 11: Tek ve Çift Sayıları Ayırma ve Sıralama*
#kod-blok(width: 100%)[
  ```python
  sayilar = [45, 12, 7, 28, 33, 4, 19, 60]
  ciftler = []
  tekler = []

  for s in sayilar:
      if s % 2 == 0:
          ciftler.append(s)
      else:
          tekler.append(s)

  ciftler.sort()
  tekler.sort()
  print("Çiftler:", ciftler)
  print("Tekler:", tekler)
  ```
]

#pagebreak()
*Soru 12: Günlük Harcama Takibi ve Bütçe Uyarısı*
#kod-blok(width: 100%)[
  ```python
  harcamalar = []
  for gun in range(1, 6):
      tutar = float(input(f"{gun}. gün harcaması: "))
      harcamalar.append(tutar)

  toplam = 0
  en_yuksek = harcamalar[0]
  en_yuksek_gun = 1

  for i in range(len(harcamalar)):
      toplam += harcamalar[i]
      if harcamalar[i] > en_yuksek:
          en_yuksek = harcamalar[i]
          en_yuksek_gun = i + 1

  print(f"Toplam harcama: {toplam:.1f} TL")
  print(f"En yüksek harcama: {en_yuksek_gun}. gün ({en_yuksek:.1f} TL)")
  if toplam > 1000:
      print("Bütçe aşıldı!")
  else:
      print("Bütçe kontrol altında.")
  ```
]

*Soru 13: Etkileşimli Yapılacaklar Listesi Menüsü*
#kod-blok(width: 100%)[
  ```python
  gorevler = []
  secim = input("1-Ekle, 2-Sil, 3-Listele, 4-Çıkış: ")

  while secim != "4":
      if secim == "1":
          yeni = input("Eklenecek görev: ")
          gorevler.append(yeni)
      elif secim == "2":
          silinecek = input("Silinecek görev: ")
          if silinecek in gorevler:
              gorevler.remove(silinecek)
          else:
              print("Görev listede bulunamadı.")
      elif secim == "3":
          print("Görevler:", gorevler)
      else:
          print("Geçersiz seçim!")
      secim = input("1-Ekle, 2-Sil, 3-Listele, 4-Çıkış: ")

  print("Programdan çıkılıyor.")
  ```
]



*Soru 14: Asal Sayı Kontrolü*
#kod-blok(width: 100%)[
```python
sayi = int(input("Bir sayı giriniz: "))
toplam = 0

for i in range(1, sayi + 1):
    if sayi % i == 0:
        toplam += 1

if toplam == 2:
    print("Asal Sayı")
else:
    print("Asal Sayı Değil")
```
]

#pagebreak()
*Soru 15 Permütasyon Hesabı Cevabı*

#kod-blok(width: 100%)[
```python
n = int(input("n değeri: "))
r = int(input("r değeri: "))
fakt = 1
bolum = 1

for i in range(1, n + 1):
    fakt *= i

for j in range(1, n - r + 1):
    bolum *= j

print(f"P({n}, {r}) = {fakt // bolum}")
```
]

*Soru 16: Fibonacci Sayıları Cevabı*
#kod-blok(width: 100%)[
```python
n = int(input("Üst sınır (n): "))
a = 0
b = 1

while a < n:
    print(a, end=" ")
    temp = a
    a = b
    b = temp + b

print()
```
]

*Soru 17 Mükemmel Sayı Kontrolü Cevabı*
#kod-blok(width: 100%)[
```python
sayi = int(input("Bir sayı giriniz: "))
bolen_toplam = 0

for i in range(1, sayi):
    if sayi % i == 0:
        bolen_toplam += i

if sayi == bolen_toplam:
    print("Mükemmel Sayı")
else:
    print("Mükemmel Sayı Değil")
```
]