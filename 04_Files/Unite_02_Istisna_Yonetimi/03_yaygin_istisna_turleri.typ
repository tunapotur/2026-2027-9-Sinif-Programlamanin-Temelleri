#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Yaygın İstisna Türleri

Hataları doğru şekilde yakalayabilmek için Python'da en sık karşılaşılan istisna türlerini tanımak önemlidir:

#icerik-tablo(
  sutunlar: (1fr, auto, 1fr),
  sutun_basliklari: ("İstisna Türü", "Ne Zaman Oluşur?", "Örnek Durum"),
  icerik_hizalama: (left + horizon, left + horizon, left + horizon),
  sutun_baslik_hizalama: (center + horizon, center + horizon, center + horizon),
  dikey-bosluk: 8pt,
  [*`ValueError`*], [Veri türü doğru olsa da değeri geçersiz olduğunda], [`int("merhaba")`],
  [*`ZeroDivisionError`*], [Bir sayı sıfıra (`0`) bölündüğünde], [`10 / 0`],
  [*`TypeError`*], [Uyumsuz veri türleri arasında işlem yapıldığında], [`"yas: " + 15`],
  [*`IndexError`*], [Listede olmayan bir indekse erişilmek istendiğinde], [`liste[99]`],
  [*`NameError`*], [Tanımlanmamış bir değişken veya fonksiyon çağrıldığında], [`print(bilinmeyen)`],
  [*`ModuleNotFoundError`*], [İçe aktarılmak istenen modül bulunamadığında], [`import olmayan_modul`],
)

#not_block(title: "Dikkat:")[
  Mümkün olduğunca spesifik istisna türlerini belirterek hataları yakalamak, kullanıcıyı yönlendirmek açısından daha doğru bir yöntemdir. Hata türünü belirtmeden yalnızca `except:` yazmak tüm istisnaları yakalar ve hatanın neden kaynaklandığını ayırt etmez.
]
