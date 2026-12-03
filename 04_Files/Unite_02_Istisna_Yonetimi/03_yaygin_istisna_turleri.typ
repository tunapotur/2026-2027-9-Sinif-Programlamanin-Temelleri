#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Yaygın İstisna Türleri

Hataları doğru şekilde yakalayabilmek için Python'da en sık karşılaşılan istisna türlerini tanımak önemlidir:

#table(
  columns: (28%, 37%, 35%),
  inset: 7pt,
  stroke: 0.6pt + gray,
  [*İstisna Türü*], [*Ne Zaman Oluşur?*], [*Örnek Durum*],
  [`ValueError`], [Veri türü doğru olsa da değeri geçersiz olduğunda], [`int("merhaba")`],
  [`ZeroDivisionError`], [Bir sayı sıfıra (`0`) bölündüğünde], [`10 / 0`],
  [`TypeError`], [Uyumsuz veri türleri arasında işlem yapıldığında], [`"yas: " + 15`],
  [`IndexError`], [Listede olmayan bir indekse erişilmek istendiğinde], [`liste[99]`],
  [`NameError`], [Tanımlanmamış bir değişken veya fonksiyon çağrıldığında], [`print(bilinmeyen)`],
  [`ModuleNotFoundError`], [İçe aktarılmak istenen modül bulunamadığında], [`import olmayan_modul`],
)

#not_block(title: "Dikkat:")[
  Hata türünü belirtmeden yalnızca `except:` yazmak tüm istisnaları yakalar; ancak gerçek hatanın ne olduğunu gizleyebileceği için mümkün olduğunca spesifik istisna adını (`except ValueError:` gibi) yazmak en iyi uygulamadır.
]
