#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Try-Except Yapısı

Hata oluşturabilecek riskli kodlar `try`, hata yakalandığında çalışacak kurtarma kodları `except` blokuna yazılır. İsteğe bağlı olarak hata oluşsa da oluşmasa da en sonda çalışacak temizlik kodları `finally` blokuna eklenebilir:

#kod-blok(width: 100%)[
```python
try:
    riskli_gorev_satiri_1
    riskli_gorev_satiri_2
except BeklenenHataTuru as e:
    hata_uyarisi_ve_kurtarma_satiri
finally:
    temizlik_ve_kapanis_satiri
```
]

#ornek_baslik[Örnek 3: Çoklu İstisna Yönetimi (Güvenli Bölme İşlemi)]

Kullanıcının sayı yerine harf girmesi (`ValueError`) veya böleni `0` girmesi (`ZeroDivisionError`) durumlarını yöneten örnek:

#kod-blok(width: 100%)[
```python
print("--- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---")
try:
    # Hata riski taşıyan veri alma ve matematiksel işlem blokları
    bolunen = int(input("Bölünecek sayıyı giriniz: "))
    bolen = int(input("Bölen sayıyı giriniz: "))
    sonuc = bolunen / bolen
    print(f"İşlem Başarılı! Sonuç: {sonuc:.2f}")
# 1. Kalkan: Kullanıcı sayı yerine metin girerse devreye girer.
except ValueError as e:
    print(f"[SİSTEM UYARISI] Lütfen geçerli bir tam sayı giriniz! Detay: {e}")
# 2. Kalkan: Kullanıcı bölen olarak 0 (sıfır) girerse devreye girer.
except ZeroDivisionError as e:
    print(f"[SİSTEM UYARISI] Bir sayı sıfıra bölünemez! Detay: {e}")
# Ne olursa olsun en son çalışacak temizlik bloku
finally:
    print("Bölme işlemi denemesi sonlandı.")
```
]

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  output-box(title: "Terminal Çıktısı (Harf Girildiğinde)")[
  ```text
  --- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---
  Bölünecek sayıyı giriniz: on beş
  [SİSTEM UYARISI] Lütfen geçerli bir tam sayı giriniz! Detay: invalid literal for int() with base 10: 'on beş'
  Bölme işlemi denemesi sonlandı.
  ```
  ],
  output-box(title: "Terminal Çıktısı (Bölen 0 Girildiğinde)")[
  ```text
  --- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---
  Bölünecek sayıyı giriniz: 12
  Bölen sayıyı giriniz: 0
  [SİSTEM UYARISI] Bir sayı sıfıra bölünemez! Detay: division by zero
  Bölme işlemi denemesi sonlandı.
  ```
  ],
)
