#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Fonksiyondan Sonuç Döndürme (`return`)

Fonksiyonun ürettiği sonucu çağrıldığı yere geri döndürmek için `return` anahtar kelimesi kullanılır. `return` ile döndürülen değer bir değişkene atanabilir, matematiksel bir işlemde kullanılabilir veya doğrudan ekrana yazdırılabilir.

`return` ifadesinin iki önemli özelliği vardır:
+ *Veri Döndürür:* Hesaplanan sonucu fonksiyonun dışına taşır.
+ *Fonksiyonu Sonlandırır:* `return` çalıştığı anda fonksiyon biter. Aynı yürütme yolunda `return` sonrasında kalan ve hiç çalışmayan satırlara *ölü kod (dead code)* denir.

#kod-cikti(columns: (60%, 40%), baslik: "return ve print Farkı", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  def kdv_ekle(fiyat):
      sonuc = fiyat * 1.20
      return sonuc
      print("Bu satır hiç çalışmaz!") # Ölü kod

  odenecek = kdv_ekle(200)
  print(f"KDV Dahil: {odenecek:.2f} TL")
  ```
  ]
][
  ```text
  KDV Dahil: 240.00 TL
  ```
]

==== `print()` ile `return` Arasındaki Fark

`print()` bir değeri yalnızca ekranda gösterir; `return` ise değeri fonksiyonu çağıran koda geri verir. Ekranda görünen bir yazı, fonksiyonun mutlaka değer döndürdüğü anlamına gelmez:

#kod-cikti(columns: (60%, 40%), baslik: "Dönüş Değeri Olmayan Fonksiyon", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  def selam_ver():
      print("Merhaba")

  sonuc = selam_ver()
  print(f"Fonksiyonun dönüş değeri: {sonuc}")
  ```
  ]
][
  ```text
  Merhaba
  Fonksiyonun dönüş değeri: None
  ```
]

#not_block(title: "Not:")[
  `return` ifadesi bulunmayan veya değer belirtmeden yalnızca `return` yazan fonksiyonlar, çağrıldıkları yere `None` (boş değer) döndürür. `print()` ekrana yazdırır; `return` ise sonucu başka bir değişkende veya işlemde kullanılabilir hâle getirir.
]
