#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/sorular.typ": soru_bilgi

=== Uygulama Soruları

#grid(
  columns: (auto, 18em),
  gutter: 10pt,
  align: top,
  [
    *Soru 1: Selamlama Fonksiyonu*\
#soru_bilgi[Konu: `def`, parametresiz fonksiyon · Zorluk: Kolay]

Ekrana 3 satırlık bir okul karşılama panosu yazdıran `pano_goster()` adlı parametresiz bir fonksiyon tanımlayın ve bu fonksiyonu art arda 2 kez çağırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
=== BİLİŞİM ATÖLYESİ ===
Ders: Programlamanın Temelleri
==============================
=== BİLİŞİM ATÖLYESİ ===
Ders: Programlamanın Temelleri
==============================
```
]
)

#grid(
  columns: (auto, 16em),
  gutter: 10pt,
  align: top,
  [
    *Soru 2: Dikdörtgen Alan ve Çevre Fonksiyonu*\
#soru_bilgi[Konu: Parametreler, `return` · Zorluk: Kolay]

Kısa kenar ve uzun kenar bilgisini parametre olarak alan `dikdortgen_alan(kisa, uzun)` fonksiyonunu yazın. Fonksiyon alanı `return` ile döndürsün; ana programda kullanıcıdan alınan değerlerle sonucu ekrana yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Kısa kenar: 6
Uzun kenar: 10
Dikdörtgenin alanı: 60
```
]
)

#grid(
  columns: (auto, 18em),
  gutter: 10pt,
  align: top,
  [
    *Soru 3: Kargo Ücreti Hesaplama (Varsayılan Parametre)*\
#soru_bilgi[Konu: Varsayılan değerli parametre, `return` · Zorluk: Orta]

`kargo_hesapla(tutar, kargo_ucreti=40)` fonksiyonunu tanımlayın. Sipariş tutarı 500 TL ve üzerindeyse kargo ücretsiz (`0 TL`) olsun ve yalnızca `tutar` döndürülsün; 500 TL altındaysa `tutar + kargo_ucreti` döndürülsün. Fonksiyonu hem varsayılan kargo ücretiyle hem de özel kargo ücreti (`60 TL`) vererek test edin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Standart kargo (350 TL): 390.00 TL
Özel kargo (350 TL): 410.00 TL
Ücretsiz kargo (600 TL): 600.00 TL
```
]
)

#grid(
  columns: (auto, 18em),
  gutter: 10pt,
  align: top,
  [
    *Soru 4: İki Sayıdan Büyüğünü Bulma*\
#soru_bilgi[Konu: Parametreler, koşullu `return` · Zorluk: Kolay]

İki sayıyı parametre olarak alıp büyük olanı `return` ile döndüren `en_buyuk_bul(a, b)` fonksiyonunu yazın. Sayılar eşitse ilk sayıyı döndürsün.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
1. sayı: 24
2. sayı: 37
Büyük olan sayı: 37
```
]
)

#grid(
  columns: (auto, 19em),
  gutter: 10pt,
  align: top,
  [
    *Soru 5: Yerel ve Küresel Değişken Takibi*\
#soru_bilgi[Konu: Değişken etki alanı (scope) · Zorluk: Orta]

Programın en üstünde `puan = 100` şeklinde küresel bir değişken tanımlayın. `bonus_ekle()` fonksiyonunun içinde yerel olarak `puan = 20` tanımlayıp ekrana yazdırın. Fonksiyon çağrıldıktan sonra dışarıdaki `puan` değişkenini de yazdırarak değerinin değişmediğini gösterin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Fonksiyon içi (yerel) puan: 20
Fonksiyon dışı (küresel) puan: 100
```
]
)

#grid(
  columns: (auto, 18em),
  gutter: 10pt,
  align: top,
  [
    *Soru 6: Kendi Matematik Modülünü Oluşturma*\
#soru_bilgi[Konu: Modül oluşturma, `import`, `as` · Zorluk: Orta]

İçinde `kare_al(sayi)` ve `kup_al(sayi)` fonksiyonları bulunan `sayisal.py` adlı bir modül yazın. Ardından `ana_program.py` dosyasında bu modülü `import sayisal as s` şeklinde içe aktarıp `4` sayısının karesini ve küpünü ekrana yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
4 sayısının karesi: 16
4 sayısının küpü: 64
```
]
)

#grid(
  columns: (auto, 18em),
  gutter: 10pt,
  align: top,
  [
    *Soru 7: Hipotenüs Hesaplama (`math` Modülü)*\
#soru_bilgi[Konu: `from math import sqrt`, `pow` · Zorluk: Orta]

`math` modülünden yalnızca `sqrt` fonksiyonunu `from math import sqrt` ile içe aktarın. İki dik kenarı parametre olarak alan `hipotenus_hesapla(a, b)` fonksiyonunu yazarak $c = sqrt(a^2 + b^2)$ değerini döndürün.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
1. dik kenar: 3
2. dik kenar: 4
Hipotenüs: 5.0
```
]
)

#grid(
  columns: (auto, 18em),
  gutter: 10pt,
  align: top,
  [
    *Soru 8: Çekiliş Fonksiyonu (`random` Modülü)*\
#soru_bilgi[Konu: `random.choice()`, liste parametresi · Zorluk: Orta]

İsimlerden oluşan bir listeyi parametre olarak alan ve `random` modülünü kullanarak listeden rastgele bir kazanan döndüren `kazanan_sec(katilimcilar)` fonksiyonunu yazın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Çekiliş Kazananı: Elif
```
]
)
