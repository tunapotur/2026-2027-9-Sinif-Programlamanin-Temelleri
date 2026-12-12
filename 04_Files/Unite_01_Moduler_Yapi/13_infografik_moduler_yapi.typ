// İnfografik: Modüler Yapı (tek sayfa)
// Kullanım: ana belgede  #include "04_Files/Unite_01_Moduler_Yapi/13_infografik_moduler_yapi.typ"
#import "/02_Files/infografik_ortak.typ": *

#sayfa(
  (auto, 145pt, 1fr, 152pt, 95pt, 112pt, auto),

  // ---------- BAŞLIK ----------
  baslik_bandi(
    [=== Modüler Yapı İnfografik],
    [Fonksiyonlarla kodu parçalara ayırma, veri aktarımı ve modüllerle yeniden kullanım],
    [def #h(2pt) → #h(2pt) return #h(2pt) → #h(2pt) import],
  ),

  // ---------- 1. FONKSİYONUN ANATOMİSİ ----------
  bolum(1, [Fonksiyonun Anatomisi: Tanımla, Çağır, Sonuç Döndür], ipucu: [`def` yalnızca tanımlar; çağrı çalıştırır], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_mavi, [1. Tanımlama (`def`)], ikon_: daire(1, c_mavi.main, r: 7pt), [
      Fonksiyon adı #kod("snake_case", c: c_mavi, boy: 8pt) yazılır; parametreler `()` içine girer, gövde `:` ve *4 boşluk* ile başlar.
      #v(3pt)
      #kodblok(c: c_mavi, boy: 7.8pt,
        "def selamla(ad):",
        "    print(f\"Merhaba {ad}\")",
      )
    ]),
    kart(c_yesil, [2. Çağırma (Call)], ikon_: daire(2, c_yesil.main, r: 7pt), [
      `def` tek başına çalıştırmaz; fonksiyon *adı ve parantezle* çağrılır, gövde her çağrıda yeniden işler. Bir kez tanımlayın, her yerde çağırın (DRY).
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.8pt,
        "selamla(\"Zeynep\")",
        "selamla(\"Ali\")",
      )
    ]),
    kart(c_mor, [3. Sonuç Döndürme (`return`)], ikon_: daire(3, c_mor.main, r: 7pt), [
      `return` sonucu çağrılan yere taşır ve fonksiyonu bitirir; sonrasındaki satırlar çalışmaz (*ölü kod*). `print` yalnızca ekrana yazar; dönüş yoksa sonuç #kod("None", c: c_mor, boy: 7.8pt) olur.
      #v(3pt)
      #kodblok(c: c_mor, boy: 7.4pt,
        "def iki_kat(x):",
        "    return x * 2",
      )
    ]),
  )),

  // ---------- 2. PARAMETRE YÖNETİMİ ----------
  bolum(2, [Parametre Yönetimi ve Veri Aktarımı], grid(
    columns: (1fr, 1fr), column-gutter: 6pt,
    kart(c_turuncu, [Parametre ↔ Argüman Eşleşmesi], ikon_: ikon("↔", c_turuncu.main), [
      - *Parametre:* tanımdaki yerel değişken. *Argüman:* çağrıdaki gerçek değer.
      - *Konumsal* argüman sırayla eşleşir; *isimli* argüman (`ad=deger`) sıradan bağımsızdır.
      #kodblok(c: c_turuncu, boy: 7.7pt,
        "ogrenci(\"Zeynep\", \"9-A\", 92)",
        "ogrenci(puan=85, ad=\"Ali\", sinif=\"9-B\")",
      )
    ]),
    kart(c_mavi, [Varsayılan Değerli Parametre], ikon_: ikon("=", c_mavi.main), [
      `def fatura(tutar, oran=10)` gibi yazılır; argüman verilmezse varsayılan değer kullanılır, verilirse yenisi geçer.
      Varsayılanlı parametreden sonra varsayınsız parametre *yazılamaz*: #kod("def f(a=1, b)", c: c_mavi, boy: 7.7pt) → `SyntaxError`.
      #kodblok(c: c_mavi, boy: 7.7pt,
        "fatura(1000)      # oran = 10",
        "fatura(1000, 20)  # oran = 20",
      )
    ]),
  )),

  // ---------- 3. ETKİ ALANI VE MODÜLLER ----------
  bolum(3, [Etki Alanı ve Modüllerle Yeniden Kullanım], grid(
    columns: (0.95fr, 1.05fr), column-gutter: 6pt,
    kart(c_mor, [Yerel ve Küresel Değişken (Scope)], [
      - Yerel değişken adına yalnızca tanımlandığı fonksiyon içinden erişilir; dışarıdan erişim #kod("NameError", c: c_mor, boy: 7.8pt) verir.
      - Aynı isimli yerel değişken küreseli *gölgeler (shadowing)*; dışarıdaki değer değişmez.
      #v(3pt)
      #kodblok(c: c_mor, boy: 7.6pt,
        "puan = 100  # küresel",
        "def f():",
        "    puan = 20  # yerel",
      )
    ]),
    kart(c_yesil, [Modül ve Standart Kütüphane], [
      - `.py` dosyası bir *modüldür*: #kod("import modul", c: c_yesil, boy: 7.8pt) → `modul.fonksiyon()`.
      - #kod("from modul import f as kisa", c: c_yesil, boy: 7.6pt) → `kisa()`; #kod("import modul as m", c: c_yesil, boy: 7.6pt) → `m.fonksiyon()`.
      #v(4pt)
      #rozet("math: sqrt, pow, pi", c_mavi, boy: 7.8pt)
      #h(3pt)
      #rozet("random: randint, choice", c_turuncu, boy: 7.8pt)
      #v(4pt)
      `randint` iki sınırı da dâhil eder; `choice` indeksi değil, seçtiği elemanı döndürür.
    ]),
  )),

  // ---------- 4. TUZAKLAR ----------
  bolum(4, [Sık Yapılan Hatalar ve Kritik Tuzaklar], grid(
    columns: (1fr,) * 3, column-gutter: 6pt,
    kart(c_kirmizi, [`def` Öncesi Çağrı ve Girinti], sol-cubuk: true, ic: 6pt, [
      Fonksiyon tanımlanmadan çağrılırsa #kod("NameError", c: c_kirmizi, boy: 7.8pt); satır sonu `:` veya 4 boşluk unutulursa sözdizimi hatası oluşur.
    ]),
    kart(c_turuncu, [`print` ile Sonucu Kullanmak], sol-cubuk: true, ic: 6pt, [
      #kod("sonuc = print(...)", c: c_turuncu, boy: 7.7pt) ataması `None` verir. Değeri sonradan kullanmak için `return` gerekir.
    ]),
    kart(c_kirmizi, [Modülü Bulamama], sol-cubuk: true, ic: 6pt, [
      `import` dosya adı `.py` uzantısız yazılır; modül farklı klasördeyse #kod("ModuleNotFoundError", c: c_kirmizi, boy: 7.4pt) oluşur.
    ]),
  )),

  // ---------- ÖRNEK KOD ----------
  bolum(none, [Örnek Uygulama: Ortalama ve Durum Hesaplama], grid(
    columns: (1.35fr, 1fr), column-gutter: 8pt, align: horizon,
    kodblok(c: c_mavi, boy: 8pt,
      "def not_durumu(vize, final, sinir=50):",
      "    ort = vize * 0.4 + final * 0.6",
      "    if ort >= sinir:",
      "        return f\"{ort:.1f} -> Geçti\"",
      "",
      "    return f\"{ort:.1f} -> Kaldı\"",
      "",
      "print(not_durumu(70, 90))",
    ),
    kart(c_yesil, [Çalışma Mantığı ve Örnek Çıktı], [
      Tek fonksiyon hem ortalamayı hesaplar hem durumu `return` ile metin olarak döndürür. `sinir` argümanı verilmediği için varsayılan `50` kullanılır.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.8pt,
        "82.0 -> Geçti",
      )
    ]),
  )),

  // ---------- ÖZET ----------
  ozet("Özet", [
    Fonksiyon `def` ile tanımlanır, `()` ile çağrılır; girdi *parametre/argüman*, çıktı *return* ile aktarılır. Modüller (`.py` dosyaları) fonksiyonları yeniden kullanılabilir paketler hâline getirir; `math` ve `random` gibi standart modüller hazır araçlar sunar.
  ]),
)
