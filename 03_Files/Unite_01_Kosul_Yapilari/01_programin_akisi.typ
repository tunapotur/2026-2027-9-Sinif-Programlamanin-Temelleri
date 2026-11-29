#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/flowchart.typ": *

== Koşul Yapıları

Programlama dillerinde, belirlenen bir mantıksal koşulun sonucuna — *Doğru (`True`)* veya *Yanlış (`False`)* — göre program akışının farklı dallara ayrılmasını sağlayan kontrol mekanizmalarına *karar yapıları* (koşul yapıları) denir. Python dilinde bu süreç `if`, `elif` ve `else` anahtar kelimeleri ile yönetilir.

=== Programın Akışı: Sıralı Çalışma ve Karar Verme

Şimdiye kadar yazdığımız programlarda komutlar yukarıdan aşağıya doğru, yazıldıkları sırayla çalıştırılıyordu. Bu çalışma biçimine *sıralı çalışma (sequential execution)* denir. Ancak gerçek hayattaki problemlerin neredeyse tamamı duruma göre farklı kararlar vermeyi gerektirir. Örneğin, bir okul sisteminde öğrencinin notu 50 veya üzerindeyse "Geçti", 50'nin altındaysa "Kaldı" sonucuna ancak *koşul yapıları* ile ulaşılabilir.

#kod-cikti(baslik: "Sıralı Akış (Karar Yok)", columns: (30em, auto))[
  ```python
  notu = 45
  print("Not kontrol ediliyor...")
  print("Sınav sonucu: Geçti")
  print("Sınav sonucu: Kaldı")
  ```
][
  ```text
  Not kontrol ediliyor...
  Sınav sonucu: Geçti
  Sınav sonucu: Kaldı
  ```
]

#kod-cikti(baslik: "Koşullu Akış (Karar Var)", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  notu = 45
  print("Not kontrol ediliyor...")
  if notu >= 50:
      print("Sınav sonucu: Geçti")
  else:
      print("Sınav sonucu: Kaldı")
  ```
][
  ```text
  Not kontrol ediliyor...
  Sınav sonucu: Kaldı
  ```
]

#v(0.5em)
#grid(
  columns: (auto, 15em), 
  gutter: 10pt,
  align:  top,
  align(center)[
  *Karar Yapısı Akış Diyagramı*
  #set par(justify: false)
  #let textSize = 8.5pt

  #diagram(
    spacing: (0pt, 24pt),
    edge-stroke: 1pt,
    mark-scale: 65%,

    // Düğümler (sütun 0: Yanlış, sütun 1: orta, sütun 2: Doğru)
    
    cikti((1, 1), text(size: textSize)[Karardan önceki kodlar],width: 110pt),
    karar((1, 2), [*if notu >= 50:*], width: 76pt,height: 35pt),
    girdi((0, 3), text(size: textSize)[Koşul işlemi sonucu\ *`notu >= 50`* = *False* \ ise çalışacak kodlar], width: 89pt),
    girdi((2, 3), text(size: textSize)[Koşul işlemi sonucu\ *`notu >= 50`* = *True* \ ise çalışacak kodlar], width: 89pt),
    birlesim((1, 4)),
    girdi((1, 5), text(size: textSize)[Programın devam eden kodları], width: 140pt),
    

    // Oklar
    // edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (0, 2), (0, 3), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((1, 2), (2, 2), (2, 3), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((0, 3), (0, 4), (1, 4), "-|>"),
    edge((2, 3), (2, 4), (1, 4), "-|>"),
    edge((1, 4), (1, 5), "-|>"),
    // edge((1, 5), (1, 6), "-|>"),
  )
],[
  Sıralı akış örneğinde, notu 45 olan bir öğrencinin geçip geçmediğini belirleyecek bir çözüm bulunamıyor. Koşullu akış örneğinde ise öğrencinin kaldığı karar yapıları ile tespit edilebilmektedir. Bu örnekte `if` anahtar kelimesinden sonra gelen `notu >= 50` karşılaştırma işleminin sonucu `True` çıkarsa hemen altındaki kod bloğuna, `False` çıkarsa `else` kelimesinin altındaki bloğa geçilir. Örnekte `notu = 45` olduğu için `notu >= 50` karşılaştırma işleminin sonucu `False` çıkar; böylece `else` bloğu işletilerek ekrana `Sınav sonucu: Kaldı` yazısı yazdırılır.
]

  )
