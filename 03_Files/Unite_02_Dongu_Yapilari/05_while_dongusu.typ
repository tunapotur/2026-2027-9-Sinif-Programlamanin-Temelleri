#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/flowchart.typ": *

=== Koşula Bağlı Tekrar: `while` Döngüsü

#kod-blok(width: 100%)[
  ```python
  while kosul:
      # Koşul True olduğu sürece çalışacak kodlar
      # (Koşulu değiştirecek güncelleme adımı unutulmamalıdır!)
  ```
]

#kod-cikti(baslik: "while Döngüsü ile Sayaç Kontrolü", columns: (33em, auto), baslik-yeri: "sag")[
  ```python
  sayac = 1

  while sayac <= 3:
      print(f"Mevcut Sayaç Değeri: {sayac}")
      sayac += 1  # Sayaç değeri 1 artırılır (güncelleme adımı)

  print("Döngü tamamlandı.")
  ```
][
  ```text
  Mevcut Sayaç Değeri: 1
  Mevcut Sayaç Değeri: 2
  Mevcut Sayaç Değeri: 3
  Döngü tamamlandı.
  ```
]

#grid(
  columns: (auto, auto),
  gutter: 30pt,
  align: horizon,
  [
    Döngünün kaç kez çalışacağı başlangıçta bilinmiyorsa ve tekrar süreci tamamen bir mantıksal koşulun doğruluğuna (`True`) bağlıysa *`while` döngüsü* kullanılır. İngilizcede "-ken, ... olduğu sürece" anlamına gelen `while`, koşul ifadesi `True` ürettiği sürece altındaki kod blokunu aralıksız olarak çalıştırmaya devam eder. Koşul `False` değerine döndüğü anda döngü sona erer ve program döngüden sonraki satırdan devam eder.

    Değişkenin kendi değerini güncellediği durumlarda `sayac = sayac + 1` yazmak yerine okunabilirliği artıran bileşik atama operatörleri (`+=`, `-=`, `*=`, `/=`) kullanılır.

    Yukarıdaki örnekte `sayac` başlangıçta `1` değerini alır. Her turda `sayac <= 3` koşulu kontrol edilir; koşul `True` olduğu için ekrana yazdırılır ve `sayac += 1` ile değeri artırılır. `sayac` değeri `4` olduğunda `4 <= 3` koşulu `False` olur ve döngü sonlanır.
    ],

  align(center)[
  *`while` Döngüsü ile Sayaç Kontrolü Akış Diyagramı*
  #set par(justify: false)
  #let textSize = 8.5pt

  #diagram(
    spacing: (36pt, 19.75pt),
    edge-stroke: 1pt,
    mark-scale: 65%,

    baslangic((1, 0), text(size: textSize)[Başla], width: 65pt),
    islem((1, 1), text(size: textSize)[`sayac = 1`], width: 85pt),
    karar((1, 2), text(size: textSize)[*`while sayac <= 3:`*], width: 85pt, height: 28pt),
    cikti((1, 3), text(size: textSize)[`print(f"Mevcut Sayaç Değeri: {sayac}")`], width: 175pt),
    islem((1, 4), text(size: textSize)[`sayac += 1`], width: 85pt),
    cikti((1, 5), text(size: textSize)[`print("Döngü tamamlandı.")`], width: 145pt),
    baslangic((1, 6), text(size: textSize)[Bitti], width: 65pt),

    edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (1, 3), "-|>", label: text(size: 8pt)[Doğru (`True`)], label-side: left),
    edge((1, 3), (1, 4), "-|>"),
    edge((1, 4), (0, 4), (0, 2), (1, 2), "-|>", label: text(size: 8pt)[Tekrar kontrol], label-pos: 0.85, label-side: left),
    edge((1, 2), (2, 2), (2, 5), (1, 5), "-|>", label: text(size: 8pt)[Yanlış (`False`)], label-pos: 0.25, label-side: left),
    edge((1, 5), (1, 6), "-|>"),
  )
]
)
