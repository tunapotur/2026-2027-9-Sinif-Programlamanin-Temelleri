#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== `range()` Fonksiyonu
*`range()`* (aralık) fonksiyonu, verilen başlangıç, bitiş ve adım bilgilerine göre bir sayı dizisi üretir. Python dilinde `range()` fonksiyonu en sık `for` döngüsünün tam olarak istenen miktarda dönmesini sağlamak amacıyla kullanılır.

#icerik-tablo(
  tablo_baslik: "range() Fonksiyonunun Kullanım Biçimleri",
  sutunlar: (auto, 1fr, auto),
  sutun_basliklari: ("Kullanım", "Açıklama", "Üretilen Değerler"),
  icerik_hizalama: (left + horizon, left + horizon, left + horizon),
  sutun_baslik_hizalama: (center + horizon, center + horizon, center + horizon),
  dikey-bosluk: 5.4pt,
  [`range(bitis)`], [0'dan başlar, 1'er artar], [`range(5)` → `0, 1, 2, 3, 4`],
  [`range(baslangic, bitis)`], [`baslangic`'tan başlar, 1'er artar.], [`range(2, 6)` → `2, 3, 4, 5`],
  [`range(baslangic, bitis, adim)`], [`baslangic`'tan başlar, `adim` kadar artar.], [`range(1, 10, 2)` → `1, 3, 5, 7, 9`],
)

`range()` fonksiyonunun ürettiği sayıları görmek için `list(range(...))` kullanılır.

#kod-cikti(baslik: "range() Çıktılarının İncelenmesi", columns: (28em, auto))[
  ```python
  print(list(range(5)))
  print(list(range(3, 8)))
  print(list(range(10, 0, -2)))
  print(list(range(1, 10, 2)))
  ```
][
  ```text
  [0, 1, 2, 3, 4]
  [3, 4, 5, 6, 7]
  [10, 8, 6, 4, 2]
  [1, 3, 5, 7, 9]
  ```
]
