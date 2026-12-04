#import "/02_Files/infografik_ortak.typ": *

= Algoritmik Düşünme ve Tasarım

#v(2pt)

#align(left)[
  #block(width: 86%)[
    #set par(justify: false)
    #text(size: 9pt, fill: rgb("#334155"))[
      Bu bölüm; problemleri analiz edip algoritmalarla çözmeyi, sözde kod ve elle çalıştırmayı, akış şeması sembollerini, değişken ve veri tiplerini, karar ve döngü yapılarını ele alır.
    ]
  ]
]

#v(8pt)

#let hucre(baslik, ozet, c) = block(
  width: 100%,
  height: 78pt,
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
#satir(1, [Problem Analizi ve Algoritma],
  [Problemi anlama ve çözümü adımlara ayırma; analiz, algoritma kriterleri, bileşenlere ayırma ve girdi–işlem–çıktı modeli.],
  c_mavi,
  (
  hucre([Problem Analizi],
    [Sorunun ne olduğu, çözüm için gereken bilgiler ve beklenen sonucun belirlenmesi, gerçek durumların incelenmesi.], c_mavi),
  hucre([Algoritma Kriterleri],
    [Açık, sırayla uygulanan ve bir sonuca ulaşan adımlar; iki sayının toplamı gibi çözümün adım adım yazılması.], c_mavi),
  hucre([Bileşenlere Ayırma],
    [Büyük ve karmaşık problemi küçük, yönetilebilir parçalara bölme; oyun karakteri, ses ve puan modülleri örneği.], c_mavi),
  hucre([Girdi–İşlem–Çıktı Modeli],
    [Veri alma (girdi), hesaplama ve kontrol (işlem), sonuç üretme (çıktı); bankamatikten para çekme örneği.], c_mavi),
))

#v(10pt)

// 2. SATIR
#satir(2, [Sözde Kod ve Değişkenler],
  [Algoritmayı günlük dile yakın yazma ve kâğıt üzerinde test etme; sözde kod, elle çalıştırma tablosu, veri tipleri ve değişkenler.],
  c_turuncu,
  (
  hucre([Sözde Kod],
    [Programlama dilinden bağımsız, açık komutlarla algoritma yazımı; BAŞLA/DUR adımları ve EĞER karar ifadeleri.], c_turuncu),
  hucre([Elle Çalıştırma (Dry Run)],
    [Değişken değerlerini tabloyla adım adım izleme; mantık hatalarını kodlamaya başlamadan önce yakalama.], c_turuncu),
  hucre([Temel Veri Tipleri],
    [Tamsayı, Reel (ondalıklı), String (metin) ve Boolean (true/false); her veri tipinin değerleri ve kullanım alanı.], c_turuncu),
  hucre([İsimlendirme Kuralları],
    [`camelCase` yazım (`sistemYil`, `dogumYil`); boşluksuz değişken adları ve Türkçe karakter kullanmaktan kaçınma.], c_turuncu),
))

#v(10pt)

// 3. SATIR
#satir(3, [Akış Şeması ve Karar Yapıları],
  [Algoritmanın sembollerle görselleştirilmesi; akış şeması sembolleri, karşılaştırma operatörleri ve karar (eğer) dallanmaları.],
  c_yesil,
  (
  hucre([Temel Akış Sembolleri],
    [Oval (başla/bitir), paralelkenar (girdi/çıktı), dikdörtgen (işlem), eşkenar dörtgen (karar) ve akış okları.], c_yesil),
  hucre([Karşılaştırma Operatörleri],
    [`==`, `!=`, `>`, `<`, `>=`, `<=` ile koşul kurma; her karşılaştırmanın sonucunun true veya false olması.], c_yesil),
  hucre([Karar (Eğer) Dallanması],
    [Koşul doğruysa bir yola, yanlışsa diğer yola ilerleme; şifre kontrolü, sıcaklık ve ehliyet örnekleri.], c_yesil),
  hucre([Akış Şeması Çizimi],
    [Girdi → işlem → karar → çıktı sıralaması; toplam/ortalama, kargo ücreti ve bakiye kontrolü uygulamaları.], c_yesil),
))

#v(10pt)

// 4. SATIR
#satir(4, [Döngüler (Loop)],
  [Belirli koşul sağlanana kadar tekrar eden işlemler; sayaç kontrollü döngünün başlangıç, koşul ve güncelleme adımları.],
  c_mor,
  (
  hucre([Döngü Kavramı],
    [Tekrarlı işlemleri otomatikleştirme; koşul doğru (true) olduğu sürece devam eden, yanlışsa sona eren yapı.], c_mor),
  hucre([Başlangıç ve Koşul],
    [Sayaca ilk değer atama \ (`sayac = 1`) ve döngünün devam koşulunu belirleme (`sayac <= 3`).], c_mor),
  hucre([Sayaç Güncelleme],
    [Her tur sonunda `sayac = sayac + 1` ile değeri artırma; döngünün sonsuza kadar sürmesini önleme.], c_mor),
  hucre([Elle İzleme ve Uygulama],
    [Döngü tablosuyla tur tur değer takibi; "Merhaba Geliştirici" mesajını 3 kez yazdırma örneği.], c_mor),
))
