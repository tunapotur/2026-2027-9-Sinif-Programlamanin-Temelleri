#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Belirli Bileşenleri İçe Aktarma (from ... import)

Bir modülün içindeki tüm fonksiyonları değil de yalnızca ihtiyacımız olan bir veya birkaç fonksiyonun adını mevcut programa dâhil etmek için `from modul_adi import fonksiyon_adi` yapısı kullanılır. Birden fazla isim virgülle ayrılarak yazılabilir. Bu yöntemle içe aktarılan fonksiyonlar, başına modül adı ve nokta (`.`) yazılmadan doğrudan kendi adlarıyla çağrılabilir. Bu yazım, modül dosyasının yalnızca seçilen satırlarının yüklendiği anlamına gelmez; seçilen *isimlerin* mevcut programda kullanılabilir hâle gelmesini sağlar.

#kod-cikti(columns: (60%, 40%), baslik: "Seçici İçe Aktarma", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  # Gereken fonksiyon adlarını virgülle ayırarak içe aktarma
  from hesaplama_motoru import indirim_yap, kdv_hesapla

  # Modül adı yazmadan doğrudan çağırma
  indirimli = indirim_yap(1000, 15)
  son_fiyat = kdv_hesapla(indirimli)
  print(f"İndirimli ve KDV'li Fiyat: {son_fiyat:.2f} TL")
  ```
  ]
][
  ```text
  İndirimli ve KDV'li Fiyat: 1020.00 TL
  ```
]

#not_block(title: "Dikkat:")[
  `from modul import *` yazımı modüldeki her şeyi doğrudan aktarır; ancak farklı modüllerdeki aynı isimli fonksiyonların çakışmasına yol açabileceği için büyük projelerde önerilmez.
]
