// İnfografik: Liste İşlemleri ve Döngü Entegrasyonu (tek sayfa)
// Kullanım: ana belgede  #include "03_Files/Unite_03_Liste_Islemleri/10_infografik_liste_islemleri.typ"
#import "/02_Files/infografik_ortak.typ": *

#sayfa(
  (auto, 130pt, 132pt, 160pt, 95pt, 112pt, auto),

  // ---------- BAŞLIK ----------
  baslik_bandi(
    [=== Liste İşlemleri İnfografik],
    [Sıralı veri saklama, indeksleme, dilimleme, döngüyle gezinme ve temel liste metotları],
    [[ ] #h(2pt) · #h(2pt) indis #h(2pt) · #h(2pt) for #h(2pt) · #h(2pt) metotlar],
  ),

  // ---------- 1. LİSTE KAVRAMI, İNDİS VE DİLİMLENE ----------
  bolum(1, [Liste Oluşturma, İndis ve Dilimleme], ipucu: [Sıralı · Değiştirilebilir (mutable) · Karma veri türü], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_mavi, [Liste Kavramı (`[ ]`)], ikon_: daire(1, c_mavi.main, r: 7pt), [
      Birden fazla veriyi tek değişkende saklar; tekrarlı elemanlara izin verir.
      #v(3pt)
      #kodblok(c: c_mavi, boy: 7.6pt,
        "bos = []",
        "notlar = [85, 92, 78]",
        "karma = [15.5, True, \"Ali\"]",
      )
    ]),
    kart(c_yesil, [İndis ile Erişim], ikon_: daire(2, c_yesil.main, r: 7pt), [
      Soldan #kod("0", c: c_yesil, boy: 7.8pt)'dan, sondan #kod("-1", c: c_yesil, boy: 7.8pt)'den başlar.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.6pt,
        "notlar[0]      # 85 (ilk)",
        "notlar[-1]     # 78 (son)",
        "notlar[1] = 95 # Günceller",
      )
    ]),
    kart(c_mor, [Dilimleme (Slicing)], ikon_: daire(3, c_mor.main, r: 7pt), [
      `liste[bas:bitis:adim]` (*bitis hariç*, yeni liste üretir).
      #v(3pt)
      #kodblok(c: c_mor, boy: 7.6pt,
        "s[1:4]   # 1, 2, 3. indisler",
        "s[:3]    # İlk 3 eleman",
        "s[::-1]  # Ters kopya",
      )
    ]),
  )),

  // ---------- 2. DÖNGÜ ENTEGRASYONU VE İSTATİSTİK ----------
  bolum(2, [Döngü Entegrasyonu ve İstatistiksel Özet], grid(
    columns: (1fr, 1fr), column-gutter: 6pt,
    kart(c_turuncu, [`len()`, `in` ve Döngü ile Gezinme], ikon_: ikon("→", c_turuncu.main), [
      - #kod("len(L)", c: c_turuncu, boy: 7.8pt) eleman sayısını, #kod("x in L", c: c_turuncu, boy: 7.8pt) üyeliği verir.
      - Yalnızca değer okumak için #kod("for x in L:", c: c_turuncu, boy: 7.8pt) kullanılır.
      - Elemanları güncellemek için #kod("for i in range(len(L)):", c: c_turuncu, boy: 7.6pt) tercih edilir.
    ]),
    kart(c_mavi, [Toplam, Ortalama, En Büyük / En Küçük], ikon_: ikon("Σ", c_mavi.main), [
      - Hazır fonksiyonlar: #kod("sum(L)", c: c_mavi, boy: 7.8pt), #kod("max(L)", c: c_mavi, boy: 7.8pt), #kod("min(L)", c: c_mavi, boy: 7.8pt) ve ortalama #kod("sum(L) / len(L)", c: c_mavi, boy: 7.6pt).
      - Döngüyle bulunurken #kod("en_buyuk = L[0]", c: c_mavi, boy: 7.8pt) kabul edilip diğer elemanlarla kıyaslanır.
    ]),
  )),

  // ---------- 3. LİSTE METOTLARI VE FİLTRELEME ----------
  bolum(3, [Temel Liste Metotları ve Filtreleme], grid(
    columns: (1.1fr, 1fr), column-gutter: 6pt,
    kart(c_yesil, [Ekleme, Silme, Sıralama ve Kopyalama], [
      - *Ekle:* #kod(".append(x)", c: c_yesil, boy: 7.5pt) tek eleman, #kod(".insert(i, x)", c: c_yesil, boy: 7.5pt) araya ekler; #kod(".extend(L2)", c: c_yesil, boy: 7.5pt) elemanları tek tek katar.
      - *Sil:* #kod(".remove(x)", c: c_yesil, boy: 7.5pt), #kod(".pop(i)", c: c_yesil, boy: 7.5pt), #kod(".clear()", c: c_yesil, boy: 7.5pt)
      - *Ara / Sırala:* #kod(".index(x)", c: c_yesil, boy: 7.5pt), #kod(".count(x)", c: c_yesil, boy: 7.5pt); #kod(".sort()", c: c_yesil, boy: 7.5pt) ve #kod(".reverse()", c: c_yesil, boy: 7.5pt) yerinde değiştirir, #kod("sorted(L)", c: c_yesil, boy: 7.5pt) yeni liste döndürür.
      - *Kopyala:* #kod(".copy()", c: c_yesil, boy: 7.5pt) sığ kopya (yeni dış liste) üretir; iç listeler paylaşılır.
    ]),
    kart(c_mor, [Listede Filtreleme], [
      Koşula uyan elemanları yeni listeye aktarır (*orijinal liste korunur*).
      #v(4pt)
      #kodblok(c: c_mor, boy: 7.5pt,
        "gecenler = []",
        "for notu in tum_notlar:",
        "    if notu >= 50:",
        "        gecenler.append(notu)",
      )
    ]),
  )),

  // ---------- 4. TUZAKLAR ----------
  bolum(4, [Sık Yapılan Hatalar ve Kritik Tuzaklar], grid(
    columns: (1fr,) * 3, column-gutter: 6pt,
    kart(c_kirmizi, [`IndexError` ve `ValueError`], sol-cubuk: true, ic: 6pt, [
      Geçersiz #kod("L[4]", c: c_kirmizi, boy: 7.8pt) veya #kod("pop(4)", c: c_kirmizi, boy: 7.8pt) `IndexError`; olmayan değerde `remove()` / `index()` `ValueError` verir. Önce `in` / `len()` ile kontrol edilir.
    ]),
    kart(c_turuncu, [`en_buyuk = 0` Tuzağı], sol-cubuk: true, ic: 6pt, [
      Tüm sayılar negatifse (`[-10, -5]`), #kod("0", c: c_turuncu, boy: 7.8pt) almak yanlış sonuç verir; #kod("L[0]", c: c_turuncu, boy: 7.8pt) başlangıç seçilmelidir.
    ]),
    kart(c_kirmizi, [Yanlış Kopyalama (`b = a`)], sol-cubuk: true, ic: 6pt, [
      #kod("b = a", c: c_kirmizi, boy: 7.8pt) yeni liste oluşturmaz, ikisi aynı listeyi gösterir. Yeni dış liste için #kod("a.copy()", c: c_kirmizi, boy: 7.8pt) gerekir; iç listeler paylaşılır.
    ]),
  )),

  // ---------- ÖRNEK KOD ----------
  bolum(none, [Örnek Uygulama: İndis ile Liste Elemanlarını Güncelleme (%10 Zam)], grid(
    columns: (1.35fr, 1fr), column-gutter: 8pt, align: horizon,
    kodblok(c: c_mavi, boy: 8pt,
      "fiyatlar = [100, 200, 300]",
      "",
      "for i in range(len(fiyatlar)):",
      "    fiyatlar[i] = fiyatlar[i] * 1.10",
      "",
      "print(fiyatlar)",
    ),
    kart(c_yesil, [Çalışma Mantığı ve Örnek Çıktı], [
      `range(len(fiyatlar))` her indise erişip listeyi yerinde günceller.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.8pt,
        "[110.0, 220.0, 330.0]",
      )
    ]),
  )),

  // ---------- ÖZET ----------
  pad(top: 4pt, ozet("Özet", [
    Listeler sıralı ve değiştirilebilir yapılardır. #kod(".sort()", c: c_mavi, boy: 8pt) özgün listeyi değiştirir, #kod("sorted(L)", c: c_mavi, boy: 8pt) yeni liste üretir; #kod("=", c: c_mavi, boy: 8pt) aynı nesneyi bağlar, #kod(".copy()", c: c_mavi, boy: 8pt) sığ kopya oluşturur.
  ])),
)
