#import "infografik_ortak.typ": *

= Karar Yapıları ve Döngüler

#v(2pt)

#align(left)[
  #block(width: 86%)[
    #set par(justify: false)
    #text(size: 9pt, fill: rgb("#334155"))[
      Bu bölüm; program akışını koşullara göre yönlendiren karar yapılarını, tekrarlı işlemleri otomatikleştiren döngüleri ve çoklu verileri yöneten liste işlemlerini ele alır.
    ]
  ]
]

#v(8pt)

#let hucre(baslik, ozet, c) = block(
  width: 100%,
  height: 94pt,
  fill: c.light,
  stroke: 0.9pt + c.border,
  radius: 5pt,
  inset: (x: 7pt, y: 7pt),
  breakable: false,
)[
  #set par(justify: false)
  #text(weight: "bold", size: 8.5pt, fill: c.dark)[#baslik]
  #v(3.5pt)
  #set text(size: 7.6pt, fill: rgb("#1e293b"))
  #set par(leading: 0.48em)
  #ozet
]

#let satir_baslik(no, baslik, c) = block(
  width: 100%,
  height: 24pt,
  fill: c.main,
  radius: 4pt,
  inset: (x: 8pt, y: 4pt),
)[
  #align(horizon)[
    #text(weight: "bold", size: 10.5pt, fill: white)[#no #baslik]
  ]
]

#let satir(no, baslik, ozet, c, hucreler, ozet_y: 32pt) = {
  satir_baslik(no, baslik, c)
  v(3pt)
  block(
    width: 100%,
    height: ozet_y,
    fill: c.light,
    stroke: 0.7pt + c.border,
    radius: 4pt,
    inset: (x: 8pt, y: 6pt),
  )[
    #set par(justify: false, leading: 0.48em)
    #text(size: 8.2pt, fill: rgb("#334155"))[#ozet]
  ]
  v(3pt)
  grid(columns: (1fr,) * 4, gutter: 5pt, ..hucreler)
}

// 1. SATIR
#satir(1, [Koşul Yapıları],
  [Program akışını mantıksal koşullara göre dallandırma; girinti kuralı, tek/çift/çok kriterli kararlar, iç içe yapılar ve kısa devre mantığı.],
  c_mavi,
  (
  hucre([Akış ve Girinti Kuralı],
    [Sıralı çalışma ile karar verme farkı; `:` sonrası 4 boşlukluk girinti (indentation), blok sınırları ve `IndentationError` hatası.], c_mavi),
  hucre([if, if-else ve if-elif-else],
    [Tek yönlü (`if`), çift yönlü (`if-else`) ve çok kriterli (`if-elif-else`) karar mekanizmaları; özelden genele doğru koşul sırası.], c_mavi),
  hucre([İç İçe Koşul ve Operatörler],
    [İç içe (nested) karar blokları; karşılaştırma (`==`, `!=`, `<`, `>`) ve mantıksal operatörlerin (`and`, `or`, `not`) birlikte kullanımı.], c_mavi),
  hucre([Uygulamalar ve Kısa Devre],
    [Mod (`%`) ile tek-çift kontrolü, `.lower()`/`.upper()` ile harf duyarlılığı, okunabilirlik ve kısa devre (short-circuit) mantığı.], c_mavi),
))

#v(10pt)

// 2. SATIR
#satir(2, [Döngü Yapıları],
  [DRY ilkesiyle tekrarlı işlemleri otomatikleştirme; `range()`, 0 tabanlı indeksleme, `for` ve `while` döngüleri, döngü kontrolü, iç içe döngüler ve değişken ömrü.],
  c_turuncu,
  (
  hucre([range(), 0 İndeks ve for],
    [0 tabanlı indeksleme mantığı; `range()` ile başlangıç, bitiş ve adım değerlerinin yönetimi; belirli sayıda tekrar için `for` döngüsü.], c_turuncu),
  hucre([while ve Sonsuz Döngü],
    [Koşula bağlı tekrar için `while`; sayaç güncelleme, sonsuz döngü riski, nöbetçi (sentinel) değer ve geçerli veri kontrolü.], c_turuncu),
  hucre([for mu while mı ve Kontrol],
    [`for` ile `while` seçimi; `break` (döngüyü kır) ve `continue` (turu atla) ifadeleri ile bayrak değişkeni ve `if` alternatifleri.], c_turuncu),
  hucre([İç İçe Döngü ve Değişken Ömrü],
    [Dış ve iç döngünün çalışma sırası, çarpım tablosu ve yıldız desenleri; blok içinde tanımlanan değişkenlerin ömrü (life cycle).], c_turuncu),
))

#v(10pt)

// 3. SATIR
#satir(3, [Liste İşlemleri ve Döngü Entegrasyonu],
  [Birden fazla veriyi tek bir değişkende saklama, indeksleme, dilimleme, döngüyle veri işleme, istatistiksel hesaplamalar ve temel liste metotları.],
  c_yesil,
  (
  hucre([Liste, İndis ve Dilimleme],
    [Köşeli parantez `[ ]` ile liste oluşturma; 0 tabanlı ve negatif indeksleme, `IndexError` ve dilimleme (`[bas:bitis:adim]`).], c_yesil),
  hucre([len(), in ve Gezinme],
    [`len()` ile eleman sayısı, `in` ile üyelik kontrolü; `for` ve `range(len())` ile liste elemanlarını okuma ve güncelleme.], c_yesil),
  hucre([İstatistiksel Hesaplamalar],
    [Döngü kullanarak listedeki elemanların toplamını, ortalamasını, en büyük ve en küçük değerini bulma ile `sum()`, `max()`, `min()`.], c_yesil),
  hucre([Metotlar, Filtreleme ve copy()],
    [`append()`, `insert()`, `extend()`, `remove()`, `pop()`, `clear()`, `index()`, `count()`, `sort()`, `reverse()`, `copy()` ve filtreleme.], c_yesil),
))
