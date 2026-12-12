// İnfografik: Karakter Dizileri (tek sayfa)
// Kullanım: ana belgede  #include "04_Files/Unite_03_Karakter_Dizileri/17_infografik_karakter_dizileri.typ"
#import "/02_Files/infografik_ortak.typ": *

#sayfa(
  (auto, 147pt, 122pt, 1fr, 100pt, 115pt, auto),

  // ---------- BAŞLIK ----------
  baslik_bandi(
    [=== Karakter Dizileri İnfografik],
    [Metin oluşturma, indeksleme, dilimleme, karşılaştırma ve karakter metotları],
    [str #h(2pt) · #h(2pt) [ ] #h(2pt) · #h(2pt) slicing #h(2pt) · #h(2pt) metotlar],
  ),

  // ---------- 1. TEMEL MODEL, İNDEKS VE DİLİMLEME ----------
  bolum(1, [String Modeli, İndeks ve Dilimleme], ipucu: [Sıralı · Unicode metin · 0 tabanlı indeks], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_mavi, [Oluşturma, `len()` ve `in`], ikon_: daire(1, c_mavi.main, r: 7pt), [
      Metin tek/çift/üç tırnakla oluşturulur; `str()` dönüştürür. Kaçışlar (`\n`, `\t`, `\\`) satır/sekme üretir. `len()` boşlukları da sayar, `in` harf duyarlı arar.
      #v(2pt)
      #kodblok(c: c_mavi, boy: 7.2pt,
        "s = \"Bilişim\"",
        "len(s)       # 7",
        "\"şi\" in s    # True",
      )
    ]),
    kart(c_yesil, [Pozitif ve Negatif İndeks], ikon_: daire(2, c_yesil.main, r: 7pt), [
      Pozitif indeks `0`'dan, negatif indeks sondan `-1`'den başlar. Son pozitif indeks `len(s)-1`'dir.
      #v(2pt)
      #kodblok(c: c_yesil, boy: 7.2pt,
        "s = \"PYTHON\"",
        "s[0]   # P",
        "s[-1]  # N",
      )
    ]),
    kart(c_mor, [Dilimleme (`s[baş:son:adım]`)], ikon_: daire(3, c_mor.main, r: 7pt), [
      Başlangıç *dâhil*, bitiş *hariçtir*. Negatif adım ters seçer; dilimleme yeni metin üretir.
      #v(2pt)
      #kodblok(c: c_mor, boy: 7.2pt,
        "s = \"PROGRAMLAMA\"",
        "s[:7]    # PROGRAM",
        "s[::-1]  # AMALMARGORP",
      )
    ]),
  )),

  // ---------- 2. IMMUTABLE, OPERATÖRLER VE DÖNGÜ ----------
  bolum(2, [Değiştirilemezlik, Operatörler ve Döngü], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_kirmizi, [Immutable: Karakter Atanamaz], [
      `s[0] = "A"` ifadesi `TypeError` verir. Dilim ve birleştirmeyle *yeni metin* oluşturulur.
      #kodblok(c: c_kirmizi, boy: 7pt,
        "ad = \"DENİZ\"",
        "yeni = \"C\" + ad[1:]  # CENİZ",
      )
    ]),
    kart(c_turuncu, [`+` ile Birleştir, `*` ile Tekrarla], [
      `+` metinleri birleştirir; sayı için `str()` gerekir. `*` metni tam sayı kadar tekrarlar.
      #kodblok(c: c_turuncu, boy: 7.2pt,
        "\"Ada\" + \" \" + \"Yılmaz\"",
        "\"Ha\" * 3  # HaHaHa",
      )
    ]),
    kart(c_mavi, [`for` ile Karakterleri Gezinme], [
      `for harf in s:` karakterleri sırayla verir. İndeks gerektiğinde `range(len(s))` kullanılır.
      #kodblok(c: c_mavi, boy: 7.2pt,
        "for harf in \"KOD\":",
        "    print(harf)  # K, O, D",
      )
    ]),
  )),

  // ---------- 3. METOT GRUPLARI ----------
  bolum(3, [Karakter Metotları ve Karşılaştırma], ipucu: [Dönüşümler yeni metin döndürür; asıl metin korunur], grid(
    columns: (1fr, 1.05fr, 1.05fr), column-gutter: 6pt,
    kart(c_mor, [Biçimlendirme ve Hizalama], [
      #set text(size: 7pt)
      - *Şablon:* #kod("format()", c: c_mor, boy: 7pt) (sıralı/indisli/isimli `{}`) ve #kod("f\"{deger}\"", c: c_mor, boy: 7pt)
      - *Basamak:* #kod("zfill(n)", c: c_mor, boy: 7pt) sola sıfır ekler.
      - *Hizalama:* #kod("center()", c: c_mor, boy: 7pt), #kod("ljust()", c: c_mor, boy: 7pt), #kod("rjust()", c: c_mor, boy: 7pt)
      - *Harf biçimi ve eşleştirme:* #kod("upper()", c: c_mor, boy: 7pt), #kod("lower()", c: c_mor, boy: 7pt), #kod("title()", c: c_mor, boy: 7pt), #kod("capitalize()", c: c_mor, boy: 7pt), #kod("casefold()", c: c_mor, boy: 7pt)
    ]),
    kart(c_yesil, [Temizleme, Bölme ve Birleştirme], [
      #set text(size: 7pt)
      - *Değiştir:* #kod("replace(eski,yeni)", c: c_yesil, boy: 7pt)
      - *Uçları temizle:* #kod("strip()", c: c_yesil, boy: 7pt), #kod("lstrip()", c: c_yesil, boy: 7pt), #kod("rstrip()", c: c_yesil, boy: 7pt) (karakter grubu verilebilir)
      - *Metin → liste:* #kod("split()", c: c_yesil, boy: 7pt), #kod("rsplit(ayraç, n)", c: c_yesil, boy: 7pt), #kod("splitlines()", c: c_yesil, boy: 7pt)
      - *Liste → metin:* #kod("ayraç.join(liste)", c: c_yesil, boy: 7pt)
      - *Önek/sonek:* #kod("removeprefix()", c: c_yesil, boy: 7pt), #kod("removesuffix()", c: c_yesil, boy: 7pt)
    ]),
    kart(c_turuncu, [Arama, Sayma ve Doğrulama], [
      #set text(size: 7pt)
      - *Konum:* #kod("find()", c: c_turuncu, boy: 7pt) bulamazsa `-1`; #kod("index()", c: c_turuncu, boy: 7pt) `ValueError`.
      - *Adet / uç kontrolü:* #kod("count()", c: c_turuncu, boy: 7pt), #kod("startswith()", c: c_turuncu, boy: 7pt), #kod("endswith()", c: c_turuncu, boy: 7pt)
      - *Harf biçimi:* #kod("isupper()", c: c_turuncu, boy: 7pt), #kod("islower()", c: c_turuncu, boy: 7pt), #kod("istitle()", c: c_turuncu, boy: 7pt)
      - *İçerik:* #kod("isalpha()", c: c_turuncu, boy: 7pt), #kod("isdigit()", c: c_turuncu, boy: 7pt), #kod("isalnum()", c: c_turuncu, boy: 7pt), #kod("isspace()", c: c_turuncu, boy: 7pt)
    ]),
  )),

  // ---------- 4. SIK HATALAR ----------
  bolum(4, [Sık Yapılan Hatalar ve Kritik Tuzaklar], grid(
    columns: (1fr,) * 3, column-gutter: 6pt,
    kart(c_kirmizi, [Uzunluğu Son İndeks Sanmak], sol-cubuk: true, ic: 6pt, [
      `s[len(s)]` `IndexError` verir. Son karakter `s[-1]` ile alınır; boş metinde geçerli indeks yoktur. Kullanmadan önce `indeks in range(len(s))` ile sınayın.
    ]),
    kart(c_turuncu, [Sonucu Almamak veya Türü Unutmak], sol-cubuk: true, ic: 6pt, [
      `s.upper()` sonucu yeniden atanmalıdır. `"Yaş: " + 15` yerine `str(15)` veya f-string kullanılır.
    ]),
    kart(c_mor, [Karşılaştırma Tuzakları], sol-cubuk: true, ic: 6pt, [
      `==` harf biçimine duyarlıdır: `"Python" == "python"` `False`; `"5" == 5` de `False`. Önce `strip()` + `casefold()` deneyin; Türkçe `İ/i`, `I/ı` için test edin.
    ]),
  )),

  // ---------- ÖRNEK UYGULAMA ----------
  bolum(none, [Örnek Uygulama: E-posta Adresini Dilimlerle Ayırma], grid(
    columns: (1.35fr, 1fr), column-gutter: 8pt, align: horizon,
    kodblok(c: c_mavi, boy: 7.2pt,
      "eposta = \"ece@okul.com\"",
      "konum = eposta.find(\"@\")",
      "kullanici = eposta[:konum]",
      "alan = eposta[konum + 1:]",
      "print(kullanici.title())",
      "print(alan.upper())",
      "print(\"Geçerli:\", \"@\" in eposta and alan.endswith(\".com\"))",
    ),
    kart(c_yesil, [Çalışma Mantığı ve Örnek Çıktı], [
      `find()` ayıracın indeksini verir; dilimler kullanıcı ve alan adını ayırır. Metotlar sonucu biçimlendirip denetler.
      // #v(2pt)
      #kodblok(c: c_yesil, boy: 7pt,
        "Ece",
        "OKUL.COM",
        "Geçerli: True",
      )
    ]),
  )),

  // ---------- ÖZET ----------
  ozet("Özet", [
    Karakter dizileri sıralı ve *değiştirilemezdir*: indeks/dilim erişim, `for` gezinme, `+` ve `*` yeni metin üretir. `==` karşılaştırması harf biçimine duyarlıdır; girişte `strip()` + `casefold()` ile normalize edin. Satırlarda `splitlines()`; metotlarda döndürülen yeni değeri kullanmayı unutmayın.
  ]),
)
