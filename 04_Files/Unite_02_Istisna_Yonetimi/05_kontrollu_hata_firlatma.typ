#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Kontrollü Hata Fırlatma (raise Anahtar Kelimesi)

Bazı durumlarda Python sözdizimsel veya matematiksel bir hata üretmese bile, programın iş kurallarına aykırı bir veri geldiğinde bizim bilinçli olarak hata üretmemiz gerekir. Örneğin bir öğrencinin sınav notunun `0` ile `100` arasında olmaması Python için otomatik bir hata değildir; ancak programımız açısından geçersiz bir durumdur.

Bu gibi durumlarda `raise` anahtar kelimesi kullanılarak istenen türde bir istisna fırlatılır. `raise` çalıştığında o anki işlem yolu sonlandırılır ve istisna çağıran koda iletilir. Uygun bir `except` blokunda yakalanmazsa program bu istisnayla sona erer:

#kod-cikti(columns: (1.8fr, 1fr), baslik: "raise ile Veri Doğrulama", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  def not_kaydet(puan):
      if puan < 0 or puan > 100:
          raise ValueError("Not 0-100 aralığında olmalıdır!")
      print(f"Not kaydedildi: {puan}")

  try:
      not_kaydet(85)   # Geçerli not
      not_kaydet(125)  # İş kuralına aykırı not
  except ValueError as hata:
      print(f"Hata yakalandı: {hata}")
  ```
  ]
][
  ```text
  Not kaydedildi: 85
  Hata yakalandı: Not 0-100 aralığında olmalıdır!
  ```
]
