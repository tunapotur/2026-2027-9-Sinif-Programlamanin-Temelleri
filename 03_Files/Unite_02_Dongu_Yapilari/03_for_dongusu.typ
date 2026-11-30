#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/flowchart.typ": *

=== Belirli Sayıda Tekrar: `for` Döngüsü

Bir kod blokunun tam olarak kaç kez çalıştırılacağının başlangıçta net olarak bilindiği senaryolarda *`for` döngüsü* tercih edilir. `for` döngüsü, `range()` ile üretilen sayı aralıkları üzerinde çalışır.

#grid(
  columns: (auto, auto),
  gutter: 10pt,
  align: horizon,
  [
    Döngü, her adımında (iterasyonunda) sıradaki sayıyı `degisken` içine atar ve girintili bloku baştan sona çalıştırır. Aralık tamamlandığında döngü kendiliğinden sona erer.
  ],
  [

  ]
)

#kod-blok(width: 100%)[
  ```python
  for degisken in range(baslangic, bitis, adim):
      # Her adımda tekrarlanacak kod bloku (4 boşluk girintili)
  ```
]




#grid(
  columns: (1fr, 2fr),
  gutter: 10pt,
  align: horizon,
  [
#align(center)[*range() ile Sayma*]
#kod-blok()[
    ```python
  for i in range(3):
      print(f"Adım: {i}")

  print("Devam eden kodlar")
  ```
]

#output-box(width: 16em)[
  ```text
  Adım: 0
  Adım: 1
  Adım: 2
  Devam eden kodlar
  ```
]
  ],
  [

#align(center)[
  *`for` Döngüsü Akış Diyagramı*
  #set par(justify: false)
  #let textSize = 8.5pt

  #diagram(
    spacing: (30pt, 20pt),
    edge-stroke: 1pt,
    mark-scale: 65%,

    baslangic((1, 0), text(size: textSize)[Başla], width: 65pt),
    dongu-altigen((1, 1), text(size: textSize)[*`for i in range(3):`*], width: 125pt, height: 36pt),
    cikti((1, 2), text(size: textSize)[`print(f"Adım: {i}")`], width: 125pt),
    cikti((1, 3), text(size: textSize)[`print("Devam eden kodlar")`], width: 135pt),
    baslangic((1, 4), text(size: textSize)[Bitti], width: 65pt),

    edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>", label: text(size: 8pt)[Sıradaki değer], label-side: left),
    edge((1, 2), (0, 2), (0, 1), (1, 1), "-|>", label: text(size: 8pt)[Sonraki adım], label-pos: 0.5, label-side: left),
    edge((1, 1), (2, 1), (2, 3), (1, 3), "-|>", label: text(size: 8pt)[Değerler bitti], label-pos: 0.35, label-side: left),
    edge((1, 3), (1, 4), "-|>"),
  )
]
  ]
)