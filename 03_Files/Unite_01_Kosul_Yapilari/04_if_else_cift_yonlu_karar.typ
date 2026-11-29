#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/flowchart.typ": *

=== if-else (Eğer-Değilse) Çift Yönlü Karar Mekanizmaları

Bir koşulun sağlanması durumunda bir işlem, sağlanmaması durumunda ise *farklı bir işlem* yapılması gerektiğinde `if-else` yapısı kullanılır.

#grid(
  columns: (42%, 58%),
  gutter: 10pt,
  align: horizon,
  kod-blok(width: 100%)[
  ```python
  if kosul:
      # Koşul True ise çalışacak kodlar
  else:
      # Koşul False ise çalışacak kodlar
  ```
],[
  `else` anahtar kelimesi "aksi halde / değilse" anlamına gelir ve kendi başına bir koşul almaz; çünkü `if` koşulunun `False` olduğu tüm durumları kapsar. `else:` satırı `if` ile aynı girinti hizasında yazılır.
]
)

#kod-cikti(baslik: "Yaş Kontrolü (Reşit / Reşit Değil)", columns: (32em, auto), baslik-yeri: "sag")[
  ```python
  yas = int(input("Yaşınızı giriniz: "))

  if yas >= 18:
      print("Ehliyet başvurusu yapabilirsiniz.")
  else:
      kalan = 18 - yas
      print(f"Başvuru için {kalan} yıl daha beklemelisiniz.")
  ```
][
  ```text
  Yaşınızı giriniz: 15
  Başvuru için 3 yıl daha bekleme...
  ```
]

Kullanıcı `15` girdiğinde `yas >= 18` ifadesi `False` sonucunu üretir. Bu nedenle `if` bloku atlanır ve doğrudan `else` bloku çalıştırılır.

#v(0.5em)
#align(center)[
  *Çift Yönlü Karar Yapısı (if-else) Akış Diyagramı*
  #set par(justify: false)
  #let textSize = 8.5pt

  #diagram(
    spacing: (5pt, 29pt),
    edge-stroke: 1pt,
    mark-scale: 65%,

    // Düğümler (sütun 0: Yanlış, sütun 1: orta, sütun 2: Doğru)
    girdi((1, 1), text(size: textSize)[`yas = int(input("Yaşınızı giriniz: "))`], width: 170pt),
    karar((1, 2), [*if yas >= 18:*], width: 85pt, height: 35pt),
    islem((0, 3), text(size: textSize)[`kalan = 18 - yas`], width: 95pt),
    cikti((0, 4), text(size: textSize)[`print(f"Başvuru için {kalan} yıl daha bek...")`], width: 201pt),
    cikti((2, 3), text(size: textSize)[`print("Ehliyet başvurusu yap...")`], width: 150pt),
    birlesim((1, 5)),

    // Oklar
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (0, 2), (0, 3), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((0, 3), (0, 4), "-|>"),
    edge((0, 4), (0, 5), (1, 5), "-|>"),
    edge((1, 2), (2, 2), (2, 3), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((2, 3), (2, 5), (1, 5), "-|>"),
  )
]
