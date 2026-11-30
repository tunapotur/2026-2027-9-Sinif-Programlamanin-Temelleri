#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/flowchart.typ": *

=== if (Eğer) Tek Yönlü Karar Mekanizmaları

En temel karar yapısı `if` (eğer) yapısıdır. Belirtilen koşulun mantıksal sonucu `True` (Doğru) ise `if` bloku altında girintilenmiş olan kod satırları çalıştırılır. Koşul `False` (Yanlış) ise bu blok tamamen atlanır ve program `if` blokunun dışındaki ilk satırdan çalışmaya devam eder.

#grid(
  columns: (41%, 59%),
  gutter: 10pt,
  align: horizon,
  kod-blok(width: auto)[
  ```python
  if kosul:
      # Koşul True ise çalışacak kodlar
  ```
],
[
  Tek yönlü karar mekanizmaları, yalnızca belirli bir şart gerçekleştiğinde ek bir işlem yapılmasını istediğimiz durumlarda kullanılır.
] 
)

// #kod-blok(width: 41%)[
//   ```python
//   if kosul:
//       # Koşul True ise çalışacak kodlar
//   ```
// ]

// Tek yönlü karar mekanizmaları, yalnızca belirli bir şart gerçekleştiğinde ek bir işlem yapılmasını istediğimiz durumlarda kullanılır. Örneğin bir hava durumu uygulamasında sıcaklık 0 derecenin altındaysa don uyarısı verilmesi, değilse herhangi bir uyarı verilmemesi tek yönlü bir karardır.

Örneğin bir hava durumu uygulamasında sıcaklık 0 derecenin altındaysa don uyarısı verilmesi, değilse herhangi bir uyarı verilmemesi tek yönlü bir karardır.

#kod-cikti(baslik: "Koşul Sağlandığında (True)", columns: (30em, auto))[
  ```python
  sicaklik = -3
  if sicaklik < 0:
      print("Dikkat! Don tehlikesi var.")
  print("İyi günler.")
  ```
][
  ```text
  Dikkat! Don tehlikesi var.
  İyi günler.
  ```
]

#kod-cikti(baslik: "Koşul Sağlanmadığında (False)", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  sicaklik = 12
  if sicaklik < 0:
      print("Dikkat! Don tehlikesi var.")
  print("İyi günler.")
  ```
][
  ```text
  İyi günler.
  ```
]

#align(center)[
  *Tek Yönlü Karar Yapısı Akış Diyagramı*
  #set par(justify: false)
  #let textSize = 8.5pt

  #diagram(
    spacing: (30pt, 20pt),
    edge-stroke: 1pt,
    mark-scale: 65%,

    // Düğümler (sütun 0: Yanlış, sütun 1: orta, sütun 2: Doğru)
    islem((1, 1), text(size: textSize)[`sicaklik = -3`], width: 90pt),
    karar((1, 2), [*if sicaklik < 0:*], width: 90pt, height: 35pt),
    cikti((2, 3), text(size: textSize)[`print("Dikkat! Don tehlikesi var.")`], width: 156pt),
    birlesim((1, 4)),
    cikti((1, 5), text(size: textSize)[`print("İyi günler.")`], width: 110pt),

    // Oklar
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (0, 2), (0, 4), (1, 4), "-|>", label: [Yanlış], label-pos: 0.15, label-side: right),
    edge((1, 2), (2, 2), (2, 3), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((2, 3), (2, 4), (1, 4), "-|>"),
    edge((1, 4), (1, 5), "-|>"),
  )
]


#not_block(title: "Hatırlatma:")[
  Koşul ifadesinin sonunda mutlaka iki nokta (`:`) işareti bulunmalıdır. `=` atama operatörü, `==` ise eşitlik karşılaştırma operatörüdür; `if` koşullarında eşitlik kontrolü için daima `==` kullanılır.
]
