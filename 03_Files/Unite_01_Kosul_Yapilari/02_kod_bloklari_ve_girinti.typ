#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Kod Blokları ve Girinti (Indentation) Kuralı

C++, Java, C\# veya JavaScript gibi dillerde bir kod blokunun hangi koşula veya döngüye ait olduğunu belirtmek için süslü parantezler (`{ }`) kullanılır. Python dil mimarisinde ise bu işlem, kod satırlarının başına konulan *girinti (indentation)* ile gerçekleştirilir.

Python yorumlayıcısı, bir kontrol yapısının (`if`, `else`, `elif`, `for`, `while`) başladığını belirten iki nokta (`:`) sembolünü gördüğü andan itibaren bir sonraki satırın içe doğru kaydırılmasını bekler. Standart olarak *4 boşluk* (veya editörde *1 `Tab`* tuşu) kullanılır. Aynı girinti seviyesinde bulunan ardışık tüm satırlar, tek bir mantıksal blok olarak kabul edilir.

#kod-cikti(baslik: "Doğru Girinti Kullanımı", columns: (30em, auto))[
  ```python
  puan = 85
  if puan >= 50:
      print("Tebrikler!")
      print("Dersi geçtiniz.")
  print("Kontrol tamamlandı.")
  ```
][
  ```text
  Tebrikler!
  Dersi geçtiniz.
  Kontrol tamamlandı.
  ```
]
