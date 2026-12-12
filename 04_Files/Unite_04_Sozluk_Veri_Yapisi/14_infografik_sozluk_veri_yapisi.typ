// İnfografik: Sözlük Veri Yapısı (tek sayfa)
// Kullanım: ana belgede #include "04_Files/Unite_04_Sozluk_Veri_Yapisi/14_infografik_sozluk_veri_yapisi.typ"
#import "/02_Files/infografik_ortak.typ": *

#sayfa(
  (auto, 146pt, 132pt, 137pt, 106pt, 100pt, auto),

  // ---------- BAŞLIK ----------
  baslik_bandi(
    [=== Sözlük Veri Yapısı İnfografik],
    [Anahtar-değer kayıtları oluşturma, erişme, güncelleme, silme ve veri modelleme],
    [key #h(2pt) : #h(2pt) value #h(2pt) · #h(2pt) dict #h(2pt) · #h(2pt) CRUD],
  ),

  // ---------- 1. OLUŞTURMA VE ERİŞİM ----------
  bolum(1, [Oluşturma ve Erişim], ipucu: [Değiştirilebilir · Benzersiz anahtar · Ekleme sırası korunur], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_mavi, [Sözlük Oluşturma (`{ }`)], ikon_: daire(1, c_mavi.main, r: 7pt), [
      Ögeler #kod("anahtar: deger", c: c_mavi, boy: 7.4pt) biçiminde yazılır ve virgülle ayrılır.
      #v(3pt)
      #kodblok(c: c_mavi, boy: 7.4pt,
        "bos = {}",
        "ogrenci = {\"ad\": \"Elif\",",
        "           \"no\": 154}",
      )
      Değer; metin, sayı, liste veya başka sözlük olabilir; `dict()` ile de oluşturulur.
    ]),
    kart(c_yesil, [`[]`, `get()` ve `KeyError`], ikon_: daire(2, c_yesil.main, r: 7pt), [
      #kod("s[k]", c: c_yesil, boy: 7.5pt) olmayan anahtarda *KeyError* verir. #kod("get(k, v)", c: c_yesil, boy: 7.3pt) ise `v` döndürür; varsayılan yoksa `None` verir ve ekleme yapmaz.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7pt,
        "s[\"ad\"]",
        "s.get(\"kulup\")",
        "s.get(\"kulup\", \"Yok\")",
      )
    ]),
    kart(c_mor, [Anahtar ve Değer Kuralları], ikon_: daire(3, c_mor.main, r: 7pt), [
      - Anahtar *benzersizdir*; `str`, `int` veya uygun `tuple` kullanılabilir.
      - Liste ve sözlük *anahtar olamaz*.
      - Değer her türde olabilir ve tekrar edebilir.
      - Yinelenen anahtarda *son değer* kalır. Metin anahtarlarda büyük-küçük harf önemlidir.
    ]),
  )),

  // ---------- 2. CRUD ----------
  bolum(2, [CRUD: Kayıt Ekleme, Okuma, Güncelleme ve Silme], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_mavi, [Ekleme ve Güncelleme], [
      #set text(size: 8pt)
      #kod("s[k] = deger", c: c_mavi, boy: 7.3pt): anahtar yoksa ekler, varsa günceller.
      #v(3pt)
      #kodblok(c: c_mavi, boy: 7pt,
        "s[\"renk\"] = \"Mavi\"",
        "s.update({\"stok\": 30,",
        "          \"marka\": \"B\"})",
        "s.setdefault(\"dil\", \"tr\")",
      )
      `setdefault()` varsa korur; yoksa ekler/döndürür.
    ]),
    kart(c_kirmizi, [Silme Araçları], [
      #kodblok(c: c_kirmizi, boy: 6.8pt,
        "del s[k]      # Sil",
        "s.pop(k)      # Değeri ver",
        "s.pop(k, v)   # Güvenli sil",
        "s.clear()     # Boşalt",
      )
      #v(3pt)
      Olmayan anahtarda `del` ve varsayılansız `pop()` *KeyError* verir.
    ]),
    kart(c_turuncu, [`in` ve `len()`], [
      `in` anahtarda, `values()` ile değerde arama yapar. `len()` çift sayısını verir.
      #v(3pt)
      #kodblok(c: c_turuncu, boy: 7pt,
        "len(s)",
        "\"ad\" in s",
        "45 in s.values()",
      )
      Değeri `0` olan bir anahtar da *var* sayılır.
    ]),
  )),

  // ---------- 3. GEZİNME VE İÇ İÇE YAPILAR ----------
  bolum(3, [Görünümler, for Döngüsü ve İç İçe Veri Modelleme], grid(
    columns: (1fr, 1fr), column-gutter: 6pt,
    kart(c_yesil, [`keys()`, `values()`, `items()` ve `for`], ikon_: ikon("→", c_yesil.main), [
      `items()` ögeleri `(anahtar, değer)` demeti olarak verir. Görünümler liste gerekirse `list()` ile dönüştürülür.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.4pt,
        "for ad, puan in notlar.items():",
        "    print(ad, puan)",
        "toplam = sum(notlar.values())",
      )
      `for ad in notlar:` anahtarları gezer. Mevcut değerleri güncellemek güvenlidir; gezinirken ekleme/silme yapma, filtrelemeyi yeni sözlükle yapın.
    ]),
    kart(c_mor, [Sözlük Listesi ve İç İçe Sözlük], [
      *Sözlük listesinde* önce liste indisi, sonra anahtar kullanılır. *İç içe sözlükte* her `[]` bir katman seçer.
      #v(3pt)
      #kodblok(c: c_mor, boy: 7.2pt,
        "kayitlar[0][\"not\"][0]        # 80",
        "siniflar[\"9/A\"][\"ogretmen\"]  # Ayşe",
      )
      Sıralı benzer kayıtlar için liste; kodla doğrudan erişilen kayıtlar için iç içe sözlük uygundur. Eksik dış anahtarda `{}` varsayılanlı `get()` zinciri güvenlidir.
    ]),
  )),

  // ---------- 4. KOPYALAMA, SIRALAMA VE HATALAR ----------
  bolum(4, [Kopyalama, sorted() ve Kritik Tuzaklar], grid(
    columns: (1fr,) * 3, column-gutter: 6pt,
    kart(c_mor, [Kopyalama ve Referans], sol-cubuk: true, ic: 6pt, [
      #set text(size: 7.6pt)
      #kod("yeni = eski", c: c_mor, boy: 7pt) → aynı nesne.\
      `copy()` / `dict()` → bağımsız dış sözlük, *sığ kopya*.\
      İç liste ve sözlükler ortaktır.\
      Tam bağımsızlık için `copy.deepcopy()`.
    ]),
    kart(c_yesil, [`sorted()` ile Sıralama], sol-cubuk: true, ic: 6pt, [
      #set text(size: 7.6pt)
      `sorted(s)` → anahtar listesi.\
      `sorted(s.items())` → öge listesi.\
      `key=lambda x: x[1]` → değer ölçütü.\
      `reverse=True` → azalan sıra.\
      `dict(sirali)` → yeni sözlük; özgün değişmez.
    ]),
    kart(c_kirmizi, [Sık Hatalar], sol-cubuk: true, ic: 6pt, [
      #set text(size: 7.8pt)
      #kod("s[0]", c: c_kirmizi, boy: 7pt) ilk ögeyi seçmez.\
      `in` yalnız anahtara bakar.\
      Gezerken ekleme/silme yapma.\
      `sorted()` özgünü değiştirmez.\
      Sığ kopyada iç yapılar ortaktır.
    ]),
  )),

  // ---------- ÖRNEK UYGULAMA ----------
  bolum(none, [Örnek Uygulama: setdefault() Sayacı ve sorted() Raporu], grid(
    columns: (1.45fr, 1fr), column-gutter: 8pt, align: horizon,
    kodblok(c: c_mavi, boy: 7.4pt,
      "stok = {}",
      "for urun in [\"Kalem\", \"Defter\", \"Kalem\", \"Silgi\", \"Kalem\"]:",
      "    stok[urun] = stok.setdefault(urun, 0) + 1",
      "for ad, adet in sorted(stok.items()):",
      "    print(f\"{ad}: {adet}\")",
    ),
    kart(c_yesil, [Örnek Çıktı], [
      #kodblok(c: c_yesil, boy: 7.5pt,
        "Defter: 1",
        "Kalem: 3",
        "Silgi: 1",
      )
    ]),
  )),

  // ---------- ÖZET ----------
  pad(top: 8pt, ozet("Özet", [
    Atama ve `update()` ekler/günceller; `del`, `pop()`, `clear()` siler; `get()` okur, `setdefault()` eksikse ekler. `in` anahtara bakar, `items()` birlikte gezer. `sorted()` yeni liste üretir; `=` aynı nesneyi bağlar, `copy()`/`dict()` sığ kopyalar, `deepcopy()` iç yapıları da ayırır.
  ])),
)
