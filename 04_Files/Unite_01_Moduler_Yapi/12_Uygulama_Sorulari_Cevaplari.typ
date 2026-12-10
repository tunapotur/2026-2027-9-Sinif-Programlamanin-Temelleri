#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

#pagebreak()
=== Fonksiyon Tanımlama, Modüler Yapı Ünitesi Uygulama Soruları Cevapları

*Soru 1: Selamlama Fonksiyonu*
#kod-blok(width: 100%)[
  ```python
  def pano_goster():
      print("=== BİLİŞİM ATÖLYESİ ===")
      print("Ders: Programlamanın Temelleri")
      print("==============================")

  pano_goster()
  pano_goster()
  ```
]

*Soru 2: Dikdörtgen Alan Fonksiyonu*
#kod-blok(width: 100%)[
  ```python
  def dikdortgen_alan(kisa, uzun):
      return kisa * uzun

  a = int(input("Kısa kenar: "))
  b = int(input("Uzun kenar: "))

  print(f"Dikdörtgenin alanı: {dikdortgen_alan(a, b)}")
  ```
]

*Soru 3: Kargo Ücreti Hesaplama (Varsayılan Parametre)*
#kod-blok(width: 100%)[
  ```python
  def kargo_hesapla(tutar, kargo_ucreti=40):
      if tutar >= 500:
          return tutar
      return tutar + kargo_ucreti

  print(f"Standart kargo (350 TL): {kargo_hesapla(350):.2f} TL")
  print(f"Özel kargo (350 TL): {kargo_hesapla(350, 60):.2f} TL")
  print(f"Sınır (500 TL): {kargo_hesapla(500):.2f} TL")
  print(f"Ücretsiz kargo (600 TL): {kargo_hesapla(600):.2f} TL")
  ```
]

*Soru 4: İki Sayıdan Büyüğünü Bulma*
#kod-blok(width: 100%)[
  ```python
  def en_buyuk_bul(a, b):
      if a >= b:
          return a
      return b

  s1 = int(input("1. sayı: "))
  s2 = int(input("2. sayı: "))

  print(f"Büyük olan sayı: {en_buyuk_bul(s1, s2)}")
  print(f"Eşitlik durumu (8, 8): {en_buyuk_bul(8, 8)}")
  ```
]

*Soru 5: Yerel ve Küresel Değişken Takibi*
#kod-blok(width: 100%)[
  ```python
  puan = 100

  def yerel_puan_goster():
      puan = 20
      print(f"Fonksiyon içi (yerel) puan: {puan}")

  yerel_puan_goster()
  print(f"Fonksiyon dışı (küresel) puan: {puan}")
  ```
]

*Soru 6: Kendi Matematik Modülünü Oluşturma*
#grid(
  columns: (0.8fr, 1.2fr),
  gutter: 10pt,
  align: bottom,
  kod-blok(width: 100%)[
    ```python
    # sayisal.py
    def kare_al(sayi):
        return sayi ** 2

    def kup_al(sayi):
        return sayi ** 3
    ```
  ],
  kod-blok(width: 100%)[
    ```python
    # ana_program.py
    import sayisal as s

    print(f"4 sayısının karesi: {s.kare_al(4)}")
    print(f"4 sayısının küpü: {s.kup_al(4)}")
    ```
  ]
)

#block(breakable: false)[
*Soru 7: Hipotenüs Hesaplama (`math` Modülü)*
#kod-blok(width: 100%)[
  ```python
  from math import sqrt

  def hipotenus_hesapla(a, b):
      return sqrt(a ** 2 + b ** 2)

  k1 = float(input("1. dik kenar: "))
  k2 = float(input("2. dik kenar: "))

  print(f"Hipotenüs: {hipotenus_hesapla(k1, k2)}")
  ```
]
]

*Soru 8: Çekiliş Fonksiyonu (`random` Modülü)*
#kod-blok(width: 100%)[
  ```python
  import random

  def kazanan_sec(katilimcilar):
      return random.choice(katilimcilar)

  ogrenciler = ["Ahmet", "Elif", "Mehmet", "Zeynep"]

  print(f"Çekiliş Kazananı: {kazanan_sec(ogrenciler)}")
  ```
]

*Soru 9: Ders Kaydı Kartı (İsimli Argümanlar)*
#kod-blok(width: 100%)[
  ```python
  def ders_karti(ad, ders, sinif):
      return f"Ad: {ad} | Ders: {ders} | Sınıf: {sinif}"

  print(ders_karti(ders="Programlamanın Temelleri", sinif="9-A", ad="Zeynep"))
  ```
]

*Soru 10: Modüler Not Değerlendirme Programı*
#kod-blok(width: 100%)[
  ```python
  # not_araclari.py
  def ortalama_hesapla(vize, final):
      return vize * 0.40 + final * 0.60

  def durum_belirle(ortalama, gecme_notu=50):
      if ortalama >= gecme_notu:
          return "Geçti"
      return "Kaldı"
  ```
]
#kod-blok(width: 100%)[
  ```python
  # ana_program.py
  from not_araclari import ortalama_hesapla as ort, durum_belirle

  vize = float(input("Vize: "))
  final = float(input("Final: "))
  ortalama = ort(vize, final)
  
  print(f"Ortalama: {ortalama:.1f}")
  print(f"Durum: {durum_belirle(ortalama)}")
  ```
]
