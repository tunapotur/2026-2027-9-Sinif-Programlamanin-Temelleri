#import "/02_Files/infografik_ortak.typ": *

= Modüler Programlama ve\ Veri Yönetimi

#v(2pt)

#align(left)[
  #block(width: 86%)[
    #set par(justify: false)
    #text(size: 9pt, fill: rgb("#334155"))[
      Bu bölüm; kodu fonksiyonlar ve modüllerle düzenli parçalara ayırmayı, hataları `try-except` ile yakalayarak güvenli hâle getirmeyi, metinleri karakter dizileriyle ve verileri sözlüklerle işlemeyi, dosyalar ve JSON ile kalıcı hâle getirmeyi ele alır.
    ]
  ]
]

#v(3pt)

#let hucre(baslik, ozet, c) = block(
  width: 100%,
  height: 55pt,
  fill: c.light,
  stroke: 0.9pt + c.border,
  radius: 5pt,
  inset: (x: 6pt, y: 4pt),
  breakable: false,
)[
  #set par(justify: false)
  #text(weight: "bold", size: 8pt, fill: c.dark)[#baslik]
  #v(2pt)
  #set text(size: 7.2pt, fill: rgb("#1e293b"))
  #set par(leading: 0.38em)
  #ozet
]

#let satir_baslik(no, baslik, c) = block(
  width: 100%,
  height: 18pt,
  fill: c.main,
  radius: 4pt,
  inset: (x: 8pt, y: 2pt),
)[
  #align(horizon)[
    #text(weight: "bold", size: 10pt, fill: white)[#no #baslik]
  ]
]

#let satir(no, baslik, ozet, c, hucreler, ozet_y: 28pt) = {
  satir_baslik(no, baslik, c)
  v(2pt)
  block(
    width: 100%,
    height: ozet_y,
    fill: c.light,
    stroke: 0.7pt + c.border,
    radius: 4pt,
    inset: (x: 8pt, y: 5pt),
  )[
    #set par(justify: false, leading: 0.42em)
    #text(size: 7.8pt, fill: rgb("#334155"))[#ozet]
  ]
  v(2pt)
  grid(columns: (1fr,) * 4, gutter: 5pt, ..hucreler)
}

// 1. SATIR
#satir([Ünite 1:], [Fonksiyon Tanımlama, Modüler Yapı],
  [Kullanıcı tanımlı fonksiyonlarla kodu parçalara ayırma; parametre/argüman aktarımı, `return`, varsayılan değerler, etki alanı ve modüllerle yeniden kullanım.],
  c_mavi,
  (
  hucre([Fonksiyon Tanımlama],
    [`def` ile tanım; `snake_case`, `()` ve `:`; 4 boşluk girinti ve adıyla çağırma.], c_mavi),
  hucre([Parametre ve return],
    [Konumsal/isimli argüman; `return` ile sonuç, `print()` farkı, `None` ve varsayılan değer.], c_mavi),
  hucre([Etki Alanı (Scope)],
    [Yerel ve küresel değişkenler; gölgeleme ve `return` ile değer taşıma.], c_mavi),
  hucre([Modüller ve Kütüphane],
    [`.py` ile modül; `import`, `from ... import`, `as`; `math` ve `random` modülleri.], c_mavi),
))

#v(3pt)

// 2. SATIR
#satir([Ünite 2:], [İstisna Yönetimi (Exception Handling)],
  [Programın çökmesini önleyen hata yönetimi; hata türleri, `try-except` akışı, yaygın istisnalar, `else`/`finally` blokları ve `raise` ile kontrollü hata fırlatma.],
  c_turuncu,
  (
  hucre([Hata Türleri ve Traceback],
    [Sözdizimi, çalışma zamanı ve mantık hataları; traceback son satırından hata türü okuma.], c_turuncu),
  hucre([Try-Except Yapısı],
    [`try` riskli kod, `except` kurtarma; `as hata`, çoklu `except` ve akış.], c_turuncu),
  hucre([Yaygın İstisnalar],
    [`ValueError`, `TypeError`, `IndexError`, `ZeroDivisionError` vb.; spesifik `except`.], c_turuncu),
  hucre([else, finally ve raise],
    [Hatasızda `else`, her durumda `finally`; kural ihlalinde `raise`.], c_turuncu),
))

#v(3pt)

// 3. SATIR
#satir([Ünite 3:], [Karakter Dizileri (string Veri Tipi)],
  [Metni temsil eden karakter dizileri; uzunluk, indeks/dilimleme, birleştirme, karşılaştırma, normalizasyon ve hazır metotlarla metin işleme.],
  c_yesil,
  (
  hucre([Oluşturma ve Kaçış],
    [`str()` dönüşümü; tek/çift/üç tırnak; `\n`, `\t`, `\\` kaçış karakterleri.], c_yesil),
  hucre([İndeks ve Dilimleme],
    [`len()` ve `in`; pozitif/negatif indeks, `IndexError`; `[baş:bitiş:adım]` dilimleme.], c_yesil),
  hucre([Birleştirme ve Gezinme],
    [Değiştirilemezlik; `+`/`*` ile birleştirme ve tekrarlama; `for` ile gezinme.], c_yesil),
  hucre([Karşılaştırma ve Metotlar],
    [`==` harf duyarlılığı; `strip()`, `lower()`, `casefold()`, `split()`, `find()` vb.], c_yesil),
))

#v(3pt)

// 4. SATIR
#satir([Ünite 4:], [Sözlük Veri Yapısı (Dictionary)],
  [Anahtar-değer ikilileriyle veri modelleme; erişim, ekleme/güncelleme/silme, gezinme, kopyalama, iç içe yapılar ve sıralama.],
  c_mor,
  (
  hucre([Oluşturma ve Erişim],
    [`{}` ile anahtar-değer; `[]` ile erişim, `KeyError` ve güvenli `get()`.], c_mor),
  hucre([Ekleme, Güncelleme, Silme],
    [`update()` ile ekleme/güncelleme; `del`, `pop()` ve `clear()` ile silme.], c_mor),
  hucre([Kontrol ve Gezinme],
    [`in` ile üyelik, `len()`; `keys()`, `values()`, `items()` ve `for` döngüsü.], c_mor),
  hucre([İç İçe Veri ve Sıralama],
    [İç içe sözlük/liste; `copy()` ve referans, `setdefault()`, `sorted()` ile sıralama.], c_mor),
))

#v(3pt)

// 5. SATIR
#satir([Ünite 5:], [Dosya İşlemleri (I/O) ve Veri Kalıcılığı],
  [Veriyi dosyada kalıcı hâle getirme; açma ve modlar, okuma/yazma, yol ve hata yönetimi ile JSON formatında saklama.],
  c_kirmizi,
  (
  hucre([Açma, Modlar ve Yollar],
    [`open()` ve `with`; `"r"`, `"w"`, `"a"` modları, `encoding`; `Path` ile yol yönetimi.], c_kirmizi),
  hucre([Okuma ve Yazma],
    [`read()`, `readline()`, `readlines()` ile okuma; `write()` ve `writelines()` ile yazma.], c_kirmizi),
  hucre([Hata ve Varlık Kontrolü],
    [`FileNotFoundError` yakalama; `exists()`, `is_file()` ve `mkdir()` ile kontrol.], c_kirmizi),
  hucre([JSON ile Kalıcılık],
    [`json.dump()`/`load()`; `ensure_ascii=False`, `indent=4` ve iç içe verilerin saklanması.], c_kirmizi),
))
