#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Try-Except Yapısı

Hata oluşturabilecek riskli kodlar `try`, hata yakalandığında çalışacak kurtarma kodları ise `except` blokuna yazılır:

#kod-blok(width: 100%)[
```python
try:
    riskli_gorev_satiri_1
    riskli_gorev_satiri_2
except BeklenenHataTuru as e:
    hata_uyarisi_ve_kurtarma_satiri
```
]

==== Çalışma Akışı ve Hata Nesnesi

+ Python önce `try` blokundaki satırları sırayla çalıştırır.
+ Hata oluşmazsa `except` blokları atlanır ve program yoluna devam eder.
+ Hata oluşursa `try` içindeki kalan satırlar atlanır; oluşan hatayla eşleşen ilk `except` bloku çalışır.
+ Hiçbir `except` bloku hatayla eşleşmezse istisna yakalanmamış olur ve program hata iletisiyle durur.

`except BeklenenHataTuru as e:` yazımındaki `e`, yakalanan istisnayı temsil eden değişkendir. `print(e)` ile Python'un ürettiği hata mesajı görüntülenebilir. Bu değişkene `e`, `hata` veya `hata_mesaji` gibi anlamlı bir ad verilebilir. `try` blokunda yalnızca hata riski taşıyan satırların tutulması, beklenmeyen başka hataların yanlışlıkla yakalanmasını önler.

==== Temel Try-Except Kullanımı

Aşağıdaki programda yalnızca `ValueError` hatası yakalanır. Giriş geçerliyse sonuç yazdırılır; giriş sayıya dönüştürülemiyorsa kullanıcıya anlaşılır bir uyarı gösterilir:

#kod-blok(width: 100%)[
```python
try:
    yas = int(input("Yaşınız: "))
    print(f"Kayıt başarılı. Yaş: {yas}")
except ValueError:
    print("Geçersiz giriş! Lütfen tam sayı giriniz.")
```
]

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  output-box(title: "Terminal Çıktısı (Geçerli Giriş)")[
  ```text
  Yaşınız: 15
  Kayıt başarılı. Yaş: 15
  ```
  ],
  output-box(title: "Terminal Çıktısı (Hatalı Giriş)")[
  ```text
  Yaşınız: on beş
  Geçersiz giriş! Lütfen tam sayı giriniz.
  ```
  ],
)

#ornek_baslik[Örnek 3: Birden Fazla except ile Farklı Hataları Yönetme]

Kullanıcının sayı yerine harf girmesi (`ValueError`) veya böleni `0` girmesi (`ZeroDivisionError`) durumları farklı `except` bloklarıyla ele alınabilir. Yalnızca oluşan hatayla eşleşen `except` bloku çalışır:

#kod-blok(width: 100%)[
```python
print("--- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---")
try:
    bolunen = int(input("Bölünecek sayıyı giriniz: "))
    bolen = int(input("Bölen sayıyı giriniz: "))
    sonuc = bolunen / bolen
    print(f"İşlem Başarılı! Sonuç: {sonuc:.2f}")
except ValueError as e:
    print(f"Lütfen geçerli bir tam sayı giriniz! Detay: {e}")
except ZeroDivisionError as e:
    print(f"Bir sayı sıfıra bölünemez! Detay: {e}")
```
]

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  output-box(title: "Terminal Çıktısı (Harf Girildiğinde)")[
  ```text
  --- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---
  Bölünecek sayıyı giriniz: on beş
  Lütfen geçerli bir tam sayı giriniz! Detay: invalid literal for int() with base 10: 'on beş'
  ```
  ],
  output-box(title: "Terminal Çıktısı (Bölen 0 Girildiğinde)")[
  ```text
  --- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---
  Bölünecek sayıyı giriniz: 12
  Bölen sayıyı giriniz: 0
  Bir sayı sıfıra bölünemez! Detay: division by zero
  ```
  ],
)
