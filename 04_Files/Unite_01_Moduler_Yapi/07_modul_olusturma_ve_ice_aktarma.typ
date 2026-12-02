#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Kodun Fiziksel Parçalanması: Modül Oluşturma ve İçe Aktarma

Büyüyen projelerde kod karmaşasını önlemek için ilişkili fonksiyonlar bağımsız `.py` dosyalarına bölünür; bu dosyalara *modül* denir. Başka bir dosyadaki modülü kullanmak için `import` komutu kullanılır:

+ Fonksiyonlar ayrı bir dosyaya (örneğin `hesaplama_motoru.py`) kaydedilir.
+ Aynı klasördeki ana dosyanın en üstüne `import hesaplama_motoru` yazılır.
+ Fonksiyon, modül adı ve nokta (`.`) operatörü ile çağrılır (`hesaplama_motoru.indirim_yap()`).

Bu yapı, kodun farklı projelerde yeniden kullanılabilmesini (*reusability*) sağlar.

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  kod-blok(width: 100%)[
  ```python
  # hesaplama_motoru.py
  def kdv_hesapla(tutar):
      return tutar * 1.20

  def indirim_yap(tutar, oran):
      return tutar - (tutar * oran / 100)
  ```
  ],
  kod-blok(width: 100%)[
  ```python
  # main.py
  import hesaplama_motoru

  fiyat = hesaplama_motoru.indirim_yap(500, 10)
  son_fiyat = hesaplama_motoru.kdv_hesapla(fiyat)
  print(f"Ödenecek: {son_fiyat:.2f} TL")
  ```
  ]
)
