// İnfografik: İstisna Yönetimi (tek sayfa)
// Kullanım: ana belgede  #include "04_Files/Unite_02_Istisna_Yonetimi/08_infografik_istisna_yonetimi.typ"
#import "/02_Files/infografik_ortak.typ": *

#sayfa(
  (auto, 145pt, 135pt, 1fr, 95pt, 112pt, auto),

  // ---------- BAŞLIK ----------
  baslik_bandi(
    [=== İstisna Yönetimi İnfografik],
    [Hataları tanıma, `try-except` ile yakalama ve güvenli program akışı],
    [try #h(2pt) → #h(2pt) except #h(2pt) → #h(2pt) finally],
  ),

  // ---------- 1. HATA TÜRLERİ ----------
  bolum(1, [Programlamada Hata Türleri: Üç Farklı Problem], ipucu: [`try-except` yalnızca istisnaları yakalar], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_kirmizi, [Sözdizimi Hatası], ikon_: daire(1, c_kirmizi.main, r: 7pt), [
      Yazım kuralları bozuktur; program *hiç çalışmaya başlamaz*. `try-except` ile yakalanmaz, önce kod düzeltilir.
      #v(3pt)
      #kodblok(c: c_kirmizi, boy: 7.8pt,
        "if yas >= 18   # ':' eksik",
        "    print(\"Reşit\")",
      )
      #v(3pt)
      #kod("Sonuç: SyntaxError", c: c_kirmizi, boy: 7.8pt)
    ]),
    kart(c_turuncu, [Çalışma Zamanı / İstisna], ikon_: daire(2, c_turuncu.main, r: 7pt), [
      Yazım doğrudur; ancak çalışırken beklenmedik durum oluşur. `try-except` ile yakalanıp yönetilebilir.
      #v(3pt)
      #kodblok(c: c_turuncu, boy: 7.8pt,
        "int(\"abc\")  # ValueError",
        "",
        "10 / 0  # ZeroDivisionError",
      )
    ]),
    kart(c_mor, [Mantık Hatası], ikon_: daire(3, c_mor.main, r: 7pt), [
      Program hata vermeden çalışır ama *yanlış sonuç* üretir. `try-except` bunu bulamaz; test ile fark edilir.
      #v(3pt)
      #kodblok(c: c_mor, boy: 7.4pt,
        "# Ortalama yanlış kuruldu",
        "ort = (vize + final) / 3",
      )
    ]),
  )),

  // ---------- 2. TRY-EXCEPT AKIŞI VE İSTİSNA TÜRLERİ ----------
  bolum(2, [Try-Except Çalışma Akışı ve Yaygın İstisnalar], grid(
    columns: (1fr, 1fr), column-gutter: 6pt,
    kart(c_mavi, [Try-Except Çalışma Akışı], ikon_: ikon("→", c_mavi.main), [
      + Python önce `try` blokundaki satırları sırayla çalıştırır.
      + Hata yoksa `except` blokları *atlanır*.
      + Hata varsa `try` içindeki kalan satırlar atlanır; hatayla eşleşen *ilk* `except` çalışır.
      + #kod("except ValueError as hata:", c: c_mavi, boy: 7.7pt) yazımında `as hata`, yakalanan istisna nesnesini `hata` değişkenine atar; `print(hata)` bu nesnenin hata mesajını yazdırır.
    ]),
    kart(c_yesil, [Yaygın İstisna Türleri], [
      #rozet("ValueError", c_yesil, boy: 7.8pt) Geçersiz dönüşüm: `int("abc")`\
      #rozet("ZeroDivisionError", c_yesil, boy: 7.4pt) Sıfıra bölme: `10 / 0`\
      #rozet("TypeError", c_yesil, boy: 7.8pt) Uyumsuz türler: `"yas: " + 15`\
      #rozet("IndexError", c_yesil, boy: 7.8pt) Geçersiz indeks: `liste[99]`\
      #rozet("NameError", c_yesil, boy: 7.8pt) Tanımsız ad: `print(bilinmeyen)`\
      #rozet("ModuleNotFoundError", c_yesil, boy: 7.2pt) Bulunamayan modül: `import yok`
    ]),
  )),

  // ---------- 3. ELSE, FINALLY VE RAISE ----------
  bolum(3, [Else, Finally ve Kontrollü Hata Fırlatma], grid(
    columns: (1fr, 1fr), column-gutter: 6pt,
    kart(c_mor, [`else` ve `finally` Blokları], [
      - #kod("else", c: c_mor, boy: 8pt) yalnızca `try` *hatasız* tamamlanırsa çalışır.
      - #kod("finally", c: c_mor, boy: 8pt) hata olsa da olmasa da *en sonda kesinlikle* çalışır; kapanış ve temizlik işleri buraya yazılır.
      #v(3pt)
      #kodblok(c: c_mor, boy: 7.6pt,
        "except ValueError:",
        "    print(\"Hata\")",
        "else:",
        "    print(\"Başarılı\")",
        "finally:",
        "    print(\"Bitti\")",
      )
    ]),
    kart(c_turuncu, [`raise` ile Kontrollü Hata], [
      Python hata üretmese bile iş kuralına aykırı veride bilinçli istisna fırlatılır. `raise` çalışınca kalan satırlar atlanır; uygun `except` yoksa program bu istisnayla sona erer.
      #v(3pt)
      #kodblok(c: c_turuncu, boy: 7.6pt,
        "if not 0 <= puan <= 100:",
        "    raise ValueError(\"0-100 olmalı!\")",
      )
    ]),
  )),

  // ---------- 4. TUZAKLAR ----------
  bolum(4, [Sık Yapılan Hatalar ve Kritik Tuzaklar], grid(
    columns: (1fr,) * 3, column-gutter: 6pt,
    kart(c_kirmizi, [Her Şeyi Yakalayan `except:`], sol-cubuk: true, ic: 6pt, [
      Tür belirtmeden `except:` gerçek hatayı gizler; #kod("except ValueError:", c: c_kirmizi, boy: 7.5pt) gibi spesifik yazın. `try`'de yalnızca riskli satırları tutun.
    ]),
    kart(c_mor, [Mantık Hatasını Beklemek], sol-cubuk: true, ic: 6pt, [
      `try-except` yanlış formül veya koşul gibi mantık hatalarını bulamaz; bunlar örnek girdilerle *test* edilerek fark edilir.
    ]),
    kart(c_turuncu, [Yanlış Türü Yakalamak], sol-cubuk: true, ic: 6pt, [
      Oluşan istisna hiçbir `except` ile eşleşmezse program durur. Traceback mesajının *son satırından* hata türü okunur.
    ]),
  )),

  // ---------- ÖRNEK KOD ----------
  bolum(none, [Örnek Uygulama: Güvenli Bölme], grid(
    columns: (1.35fr, 1fr), column-gutter: 8pt, align: horizon,
    kodblok(c: c_mavi, boy: 8pt,
      "try:",
      "    b = int(input(\"Bölen: \"))",
      "    print(f\"Sonuç: {12 / b:.2f}\")",
      "except ValueError:",
      "    print(\"Tam sayı giriniz!\")",
      "except ZeroDivisionError:",
      "    print(\"Sıfıra bölünemez!\")",
    ),
    kart(c_yesil, [Çalışma Mantığı ve Örnek Çıktı], [
      Giriş `abc` ise `ValueError`, `0` ise `ZeroDivisionError` bloku çalışır; geçerli sayıda sonuç yazdırılır.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.8pt,
        "Bölen: 0",
        "Sıfıra bölünemez!",
      )
    ]),
  )),

  // ---------- ÖZET ----------
  ozet("Özet", [
    İstisnalar programın çökmesini önler: riskli kod `try`, kurtarma `except`, hatasız devam `else`, kesin kapanış `finally` bloklarında yönetilir. İş kuralı ihlalleri `raise` ile bilinçli olarak fırlatılır; mantık hataları ise test ile bulunur.
  ]),
)
