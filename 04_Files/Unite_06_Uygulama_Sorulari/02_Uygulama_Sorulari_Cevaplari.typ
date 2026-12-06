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

#pagebreak()
=== Ünite 03: Karakter Dizileri Devam Uygulamaları

*Soru 13: Kullanıcı Girişinde Metin Karşılaştırma*
#kod-blok(width: 100%)[
  ```python
  kayitli = "Robotik"
  giris = "  rOBOTIK  "

  print("Doğrudan eşit mi:", giris == kayitli)
  print("Doğrudan farklı mı:", giris != kayitli)
  print("Harf duyarlı eşitlik:", kayitli == "robotik")
  normalize_giris = giris.strip().lower()
  normalize_kayitli = kayitli.strip().lower()
  print("Normalize eşitlik:", normalize_giris == normalize_kayitli)
  print("Bilişim < Matematik:", "Bilişim" < "Matematik")
  ```
]

*Soru 14: Satır ve Karakter Türü Analizi*
#kod-blok(width: 100%)[
  ```python
  kayitlar = "  Ece  \r\n\r\n1453\n Deniz \n9A12\n"
  satirlar = kayitlar.splitlines()
  print("Ham satır sayısı:", len(satirlar))

  temiz_kayitlar = []
  for satir in satirlar:
      kayit = satir.strip()
      if kayit == "":
          continue

      temiz_kayitlar.append(kayit)
      if kayit.isalpha():
          tur = "Ad"
      elif kayit.isdigit():
          tur = "Numara"
      elif kayit.isalnum():
          tur = "Sınıf kodu"
      else:
          tur = "Diğer"
      print(f"{len(temiz_kayitlar)}. {kayit} | {tur}")

  print("İlk kayıt:", temiz_kayitlar[0])
  print("Son kayıt:", temiz_kayitlar[-1])
  print("İlk 2 karakter:", temiz_kayitlar[0][:2])
  print("Son kaydın tersi:", temiz_kayitlar[-1][::-1])
  ```
]

*Soru 15: casefold() ile Yinelenen Takımları Ayıklama*
#kod-blok(width: 100%)[
  ```python
  metin = "  Alfa  \nBETA\n alfa \n\nWeiß\nWEISS\nGama\n"
  anahtarlar = []
  benzersiz_takimlar = []
  yinelenen = 0

  for satir in metin.splitlines():
      takim = satir.strip()
      if takim == "":
          continue

      anahtar = takim.casefold()
      if anahtar in anahtarlar:
          yinelenen += 1
      else:
          anahtarlar.append(anahtar)
          benzersiz_takimlar.append(takim)

  for sira, takim in enumerate(benzersiz_takimlar, start=1):
      print(f"{sira}. {takim}")
  print("Yinelenen kayıt:", yinelenen)
  print("Weiß casefold:", "Weiß".casefold())
  ```
]

#pagebreak()
=== Ünite 04: Sözlük Veri Yapısı Devam Uygulamaları

*Soru 16: Şablon Kopyalama ve İç İçe Değişiklik*
#kod-blok(width: 100%)[
  ```python
  sablon = {
      "rol": "öğrenci",
      "ayarlar": {"dil": "tr", "bildirim": True},
  }
  referans = sablon
  kopya1 = sablon.copy()
  kopya2 = dict(sablon)

  kopya1["rol"] = "veli"
  kopya1["ayarlar"]["dil"] = "en"
  kopya2.pop("rol")
  referans["aktif"] = True

  print("Şablon rolü:", sablon["rol"])
  print("Şablon dili:", sablon["ayarlar"]["dil"])
  print("copy() rolü:", kopya1["rol"])
  print("dict() rolü:", kopya2.get("rol", "Silindi"))
  print("dict() dili:", kopya2["ayarlar"]["dil"])
  print("Şablonda aktif var mı:", "aktif" in sablon)
  print("referans is sablon:", referans is sablon)
  print("kopya1 is sablon:", kopya1 is sablon)
  ```
]

*Soru 17: Satışları Kategoriye Göre Gruplama ve Sıralama*
#kod-blok(width: 100%)[
  ```python
  satislar = [
      ("Kalem", "Kırtasiye", 20),
      ("Mouse", "Elektronik", 300),
      ("Defter", "Kırtasiye", 50),
      ("Roman", "Kitap", 150),
      ("Silgi", "Kırtasiye", 10),
  ]
  ozetler = {}

  for urun, kategori, tutar in satislar:
      ozet = ozetler.setdefault(kategori, {"adet": 0, "tutar": 0})
      ozet["adet"] += 1
      ozet["tutar"] += tutar

  for kategori in sorted(ozetler):
      bilgi = ozetler[kategori]
      print(f"{kategori} | {bilgi['adet']} satış | {bilgi['tutar']} TL")

  print("Tutara göre sıralama:")
  sirali = sorted(
      ozetler.items(),
      key=lambda oge: oge[1]["tutar"],
      reverse=True,
  )
  for sira, (kategori, bilgi) in enumerate(sirali, start=1):
      print(f"{sira}. {kategori} - {bilgi['tutar']} TL")
  ```
]

#pagebreak()
*Soru 18: Kulüp Kayıtlarında CRUD ve Bütçe Raporu*
#kod-blok(width: 100%)[
  ```python
  kulupler = {
      "Robotik": {"uye": 12, "butce": 5000},
      "Müzik": {"uye": 8, "butce": 3000},
      "Resim": {"uye": 5, "butce": 1500},
  }

  kulupler["Bilişim"] = {"uye": 10, "butce": 4000}
  kulupler["Müzik"].update({"uye": 10})
  silinen_ad = "Resim"
  kulupler.pop(silinen_ad)
  print("Silinen kulüp:", silinen_ad)

  print("Bütçe sıralaması:")
  sirali = sorted(
      kulupler.items(),
      key=lambda oge: oge[1]["butce"],
      reverse=True,
  )
  for ad, bilgi in sirali:
      print(f"{ad}: {bilgi['butce']} TL")

  toplam_uye = 0
  toplam_butce = 0
  for ad, bilgi in kulupler.items():
      toplam_uye += bilgi["uye"]
      toplam_butce += bilgi["butce"]
  print("Toplam üye:", toplam_uye)
  print("Toplam bütçe:", toplam_butce, "TL")
  ```
]

#pagebreak()
=== Ünite 05: Dosya İşlemleri Devam Uygulamaları

*Soru 19: Katılım Dosyası Oluşturma ve Günlük Ekleme*
#kod-blok(width: 100%)[
  ```python
  from pathlib import Path

  klasor = Path("etkinlik_verileri")
  klasor.mkdir(parents=True, exist_ok=True)
  yol = klasor / "katilim.txt"

  with open(yol, "w", encoding="utf-8") as dosya:
      dosya.write("Etkinlik: Kodlama\n")
      dosya.writelines(["Elif\n", "Can\n"])

  with open(yol, "a", encoding="utf-8") as dosya:
      dosya.write("Deniz\n")

  with open(yol, "r", encoding="utf-8") as dosya:
      baslik = dosya.readline().strip()
      katilimcilar = dosya.read().splitlines()

  print(baslik)
  for sira, ad in enumerate(katilimcilar, start=1):
      print(f"{sira}. {ad}")
  print("Katılımcı sayısı:", len(katilimcilar))
  ```
]

*Soru 20: JSON Laboratuvar Verisini Güvenli Okuma*
#kod-blok(width: 100%)[
  ```python
  import json
  from pathlib import Path


  def veri_yukle(yol):
      try:
          with open(yol, "r", encoding="utf-8") as dosya:
              return json.load(dosya)
      except FileNotFoundError:
          print(f"Hata: Dosya bulunamadı: {yol}")
      except json.JSONDecodeError:
          print(f"Hata: Geçersiz JSON: {yol}")
      return None


  veri = {
      "atolye": "Fizik",
      "malzemeler": [
          {"ad": "Pil", "adet": 4},
          {"ad": "Kablo", "adet": 8},
      ],
  }
  with open("laboratuvar.json", "w", encoding="utf-8") as dosya:
      json.dump(veri, dosya, ensure_ascii=False, indent=4)

  okunan = veri_yukle(Path("laboratuvar.json"))
  if okunan is not None:
      print("Atölye:", okunan["atolye"])
      print("Malzeme türü:", len(okunan["malzemeler"]))
      ilk = okunan["malzemeler"][0]
      print(f"İlk malzeme: {ilk['ad']} ({ilk['adet']} adet)")

  with open("bozuk.json", "w", encoding="utf-8") as dosya:
      dosya.write('{"atolye": ')

  veri_yukle(Path("bozuk.json"))
  veri_yukle(Path("eksik.json"))
  ```
]

#pagebreak()
*Soru 21: Robotik Kulübü Envanteri ve İşlem Günlüğü*
#kod-blok(width: 100%)[
  ```python
  import json
  from pathlib import Path

  JSON_YOLU = Path("envanter.json")
  LOG_YOLU = Path("islem.log")

  try:
      with open(JSON_YOLU, "r", encoding="utf-8") as dosya:
          envanter = json.load(dosya)
      print("Mevcut envanter yüklendi.")
  except FileNotFoundError:
      envanter = {
          "kulup": "Robotik",
          "malzemeler": [
              {"ad": "Pil", "adet": 4, "kritik": 2},
              {"ad": "Kablo", "adet": 1, "kritik": 2},
          ],
      }
      print("Yeni envanter oluşturuldu.")
  except json.JSONDecodeError:
      print("Hata: envanter.json bozuk; dosya korunmalıdır.")
      raise SystemExit(1)

  for malzeme in envanter["malzemeler"]:
      if malzeme["ad"] == "Pil":
          malzeme["adet"] += 2
  led_var = False
  for malzeme in envanter["malzemeler"]:
      if malzeme["ad"] == "LED":
          led_var = True
  if not led_var:
      envanter["malzemeler"].append(
          {"ad": "LED", "adet": 6, "kritik": 3}
      )
  with open(LOG_YOLU, "a", encoding="utf-8") as dosya:
      dosya.write("Pil: +2\n")
      if not led_var:
          dosya.write("LED: eklendi\n")
  ```
]

Aşağıdaki blok, önceki blokta hazırlanan `envanter` sözlüğünü kullanarak dosyayı kaydeder ve raporu yazdırır.

#kod-blok(width: 100%, ilk-satir: 40)[
  ```python
  with open(JSON_YOLU, "w", encoding="utf-8") as dosya:
      json.dump(envanter, dosya, ensure_ascii=False, indent=4)
  with open(JSON_YOLU, "r", encoding="utf-8") as dosya:
      okunan = json.load(dosya)
  print("İşlem günlüğü güncellendi.")
  sirali = sorted(okunan["malzemeler"], key=lambda oge: oge["ad"])
  for malzeme in sirali:
      if malzeme["adet"] < malzeme["kritik"]:
          durum = "Kritik"
      else:
          durum = "Yeterli"
      print(f"{malzeme['ad']} | {malzeme['adet']} adet | {durum}")

  toplam = 0
  for malzeme in okunan["malzemeler"]:
      toplam += malzeme["adet"]
  print("Toplam malzeme:", toplam, "adet")
  ```
]
