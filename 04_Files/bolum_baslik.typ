#import "/02_Files/infografik_ortak.typ": *

= Fonksiyon Tanımlama, Modüler Yapı ve İstisna Yönetimi

#v(2pt)

#align(left)[
  #block(width: 86%)[
    #set par(justify: false)
    #text(size: 9pt, fill: rgb("#334155"))[
      Bu bölüm; kodu fonksiyonlar ve modüllerle düzenli parçalara ayırmayı, hataları `try-except` ile yakalayarak programı güvenli hâle getirmeyi ve bu yapıları birleştiren kod uygulamalarını ele alır.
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
#satir(1, [Fonksiyon Tanımlama, Modüler Yapı],
  [Kullanıcı tanımlı fonksiyonlarla kodu parçalara ayırma; parametre/argüman aktarımı, `return`, varsayılan değerler, etki alanı ve modüllerle yeniden kullanım.],
  c_mavi,
  (
  hucre([Fonksiyon Tanımlama ve Çağırma],
    [`def` ile fonksiyon tanımlama; `snake_case` adlandırma, `()` ve `:` kullanımı, 4 boşluk girinti ve fonksiyonun adıyla çağrılması.], c_mavi),
  hucre([Parametre, Argüman ve return],
    [Konumsal ve isimli argüman eşleşmesi; `return` ile sonuç döndürme, `print()` farkı ve `None`; varsayılan değerli parametreler.], c_mavi),
  hucre([Değişken Etki Alanı (Scope)],
    [Yerel ve küresel değişkenler; fonksiyon dışından erişilemeyen yerel adlar, gölgeleme (shadowing) ve `return` ile değer taşıma.], c_mavi),
  hucre([Modüller ve Standart Kütüphane],
    [`.py` dosyasıyla modül oluşturma; `import`, `from ... import` ve `as` ile takma ad; `math` ve `random` modülleri.], c_mavi),
))

#v(10pt)

// 2. SATIR
#satir(2, [İstisna Yönetimi],
  [Programın çökmesini önleyen hata yönetimi; hata türleri, `try-except` akışı, yaygın istisnalar, `else`/`finally` blokları ve `raise` ile kontrollü hata fırlatma.],
  c_turuncu,
  (
  hucre([Hata Türleri ve Traceback],
    [Sözdizimi, çalışma zamanı (istisna) ve mantık hataları; traceback mesajının son satırından hata türünü okuma.], c_turuncu),
  hucre([Try-Except Yapısı],
    [Riskli kodun `try`, kurtarma kodunun `except` blokuna yazılması; akış, `as hata` ile hata nesnesi ve birden fazla `except`.], c_turuncu),
  hucre([Yaygın İstisna Türleri],
    [`ValueError`, `ZeroDivisionError`, `TypeError`, `IndexError`, `NameError`, `ModuleNotFoundError`; spesifik `except` yazımı.], c_turuncu),
  hucre([else, finally ve raise],
    [Hatasız durumda `else`, her durumda `finally`; iş kuralı ihlallerinde `raise` ile bilinçli istisna fırlatma.], c_turuncu),
))

#v(10pt)

// 3. SATIR
#satir(3, [Bölüm Kod Uygulamaları],
  [Önceki bölümlerde öğrenilen konuları gerçek hayat problemlerinde birleştiren uygulamalar; fonksiyon, modül ve istisna yönetimiyle güvenli programlar.],
  c_kirmizi,
  (
  hucre([Güvenli VKİ Hesaplayıcı],
    [`vki_hesapla(kilo, boy)` fonksiyonu; `float()` dönüşümü, `if-elif-else` ile durum belirleme ve `try-except` ile hata yakalama.], c_kirmizi),
  hucre([Güvenli Sayı Tahmin Oyunu],
    [`random.randint()` ile gizli sayı; `while` ve `break`, aralık kontrolü, `ValueError` ile hak kaybetmeden tekrar giriş.], c_kirmizi),
  hucre([Modüler ATM Simülasyonu],
    [`para_cek()` fonksiyonuyla bakiye güncelleme; `raise ValueError` ile yetersiz bakiye ve geçersiz tutar kontrolü.], c_kirmizi),
  hucre([Tek-Çift Ayırıcı ve Özet],
    [Listeleri `for` ile ayırma; `math.sqrt` ile çiftler toplamının karekökü ve negatif toplamda `ValueError` yönetimi.], c_kirmizi),
))
