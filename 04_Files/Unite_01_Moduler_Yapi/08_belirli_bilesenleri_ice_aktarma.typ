#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Belirli Bileşenleri İçe Aktarma (from ... import)

Bir modülün içindeki tüm fonksiyonları değil de yalnızca ihtiyacımız olan bir veya birkaç fonksiyonu programa dâhil etmek için `from modul_adi import fonksiyon_adi` yapısı kullanılır. Bu yöntemle içe aktarılan fonksiyonlar, başına modül adı ve nokta (`.`) yazılmadan doğrudan kendi adlarıyla çağrılabilir.

#kod-cikti(columns: (60%, 40%), baslik: "Seçici İçe Aktarma", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  # Sadece gereken fonksiyonları içe aktarma
  from hesaplama_motoru import indirim_yap

  # Modül adı yazmadan doğrudan çağırma
  yeni_fiyat = indirim_yap(1000, 15)
  print(f"İndirimli Fiyat: {yeni_fiyat:.2f} TL")
  ```
  ]
][
  ```text
  İndirimli Fiyat: 850.00 TL
  ```
]

#not_block(title: "Dikkat:")[
  `from modul import *` yazımı modüldeki her şeyi doğrudan aktarır; ancak farklı modüllerdeki aynı isimli fonksiyonların çakışmasına yol açabileceği için büyük projelerde önerilmez.
]
