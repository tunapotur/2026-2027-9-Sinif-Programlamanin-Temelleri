// İnfografik: Dosya İşlemleri (tek sayfa)
// Kullanım: ana belgede #include "04_Files/Unite_05_Dosya_Islemleri/12_infografik_dosya_islemleri.typ"
#import "/02_Files/infografik_ortak.typ": *

#sayfa(
  (auto, 145pt, 145pt, 135pt, 80pt, 135pt, auto),

  // ---------- BAŞLIK ----------
  baslik_bandi(
    [=== Dosya İşlemleri İnfografik],
    [Veriyi kalıcı saklama: güvenli yol, doğru mod, kontrollü okuma-yazma ve JSON],
    [open #h(2pt) → #h(2pt) with #h(2pt) → #h(2pt) JSON],
  ),

  // ---------- 1. OPEN, WITH VE MODLAR ----------
  bolum(1, [Dosyanın Yaşam Döngüsü: Aç, Kullan, Otomatik Kapat], ipucu: [Her metin dosyasında `encoding="utf-8"`], grid(
    columns: (1.08fr, 0.96fr, 0.96fr), column-gutter: 6pt,
    kart(c_mavi, [`open()` ve `with`], ikon_: daire(1, c_mavi.main, r: 7pt), [
      `open()` dosya nesnesi verir; içeriği kendiliğinden okumaz. `with` bloğu bitince dosyayı *hata olsa bile* kapatır.
      #v(3pt)
      #kodblok(c: c_mavi, boy: 7.2pt,
        "with open(\"not.txt\", \"r\",",
        "     encoding=\"utf-8\") as f:",
        "    metin = f.read()",
      )
    ]),
    kart(c_turuncu, [Mod Seçimi: r / w / a], ikon_: daire(2, c_turuncu.main, r: 7pt), [
      #rozet("r", c_turuncu, boy: 7.6pt) Okur; dosya yoksa `FileNotFoundError`.\
      #rozet("w", c_turuncu, boy: 7.6pt) Yazar/yoksa oluşturur; varsa *hemen sıfırlar*.\
      #rozet("a", c_turuncu, boy: 7.6pt) Korur ve sona ekler; yoksa oluşturur.
    ]),
    kart(c_mor, [Yol (Path) Yönetimi], ikon_: daire(3, c_mor.main, r: 7pt), [
      *Mutlak yol* kökten başlar; *göreceli yol* çalışma klasörüne bağlıdır.
      #v(3pt)
      #kodblok(c: c_mor, boy: 7.2pt,
        "from pathlib import Path",
        "yol = Path(\"veriler\") / \"a.txt\"",
        "print(Path.cwd())",
      )
      #v(3pt)
      `Path(__file__).parent` program klasörünü verir.
    ]),
  )),

  // ---------- 2. OKUMA VE YAZMA ----------
  bolum(2, [Okuma ve Yazma: Doğru Aracı ve Satır Sonunu Seç], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_yesil, [Metni Okuma], [
      - `read()` → bütün metni tek `str` verir.
      - `readline()` → bir sonraki satırı verir.
      - `readlines()` → satır listesi verir; `\n` karakterleri *korunur*.
      - `for satir in dosya` → büyük dosyada bellek dostu satır okuma sağlar.
    ]),
    kart(c_mavi, [`write()` ve `writelines()`], [
      İkisi de metin yazar; *satır sonu veya ayraç eklemez*. Sayıları önce `str()` ya da f-string ile metne çevirin.
      #v(3pt)
      #kodblok(c: c_mavi, boy: 7.4pt,
        "f.write(\"Ece\\n\")",
        "f.writelines([\"Can\\n\", \"Su\\n\"])",
      )
      #v(3pt)
      Liste elemanlarında `\n` yoksa metinler bitişir.
    ]),
    kart(c_turuncu, [İmleç ve Temizleme], [
      Okuma ilerledikçe imleç ilerler. Dosya sonundaki ikinci `read()` boş metin (`""`) verir; `seek(0)` başa döndürür.
      #v(3pt)
      `strip()` baş ve sondaki boşluklarla `\n` karakterini temizler. Yalnız satır sonu için `rstrip("\n")` kullanılabilir.
    ]),
  )),

  // ---------- 3. HATA KONTROLÜ VE JSON ----------
  bolum(3, [Hata Kontrolü ve JSON ile Yapılandırılmış Veri], grid(
    columns: (0.9fr, 1.1fr), column-gutter: 6pt,
    kart(c_kirmizi, [Dosya Var mı? Açma Başarılı mı?], [
      `Path.exists()` dosya *veya klasörü*, `Path.is_file()` yalnız dosyayı sınar. Kontrol akış planlar; `try-except` ise açma anındaki sorunu karşılar.
      #v(3pt)
      #kodblok(c: c_kirmizi, boy: 7.1pt,
        "try:",
        "    with yol.open(encoding=\"utf-8\") as f:",
        "        veri = json.load(f)",
        "except FileNotFoundError:",
        "    print(\"Dosya bulunamadı.\")",
      )
    ]),
    kart(c_mor, [`json.dump()` ↔ `json.load()` ve Türler], [
      `dump(..., ensure_ascii=False, indent=4)` Türkçe ve düzenli metin üretir; `load()` veriyi Python yapısına çevirir. İç içe sözlük/listeler desteklenir.
      #v(2pt)
      #rozet("True ↔ true", c_mor, boy: 7.1pt) #h(3pt)
      #rozet("None ↔ null", c_mor, boy: 7.1pt) #h(3pt)
      #rozet("tuple → list", c_mor, boy: 7.1pt)
      #v(3pt)
      Anahtarlar JSON'da *çift tırnaklı metindir*; `101` anahtarı geri okununca `"101"` olur. Bozuk biçim `json.JSONDecodeError` verir. `set` kaydedilemez: `TypeError`.
    ]),
  )),

  // ---------- 4. SIK HATALAR ----------
  bolum(4, [Sık Yapılan Hatalar ve Kritik Tuzaklar], grid(
    columns: (1fr,) * 3, column-gutter: 6pt,
    kart(c_kirmizi, [`w` ile Eski Veriyi Silmek], sol-cubuk: true, ic: 6pt, [
      Dosyayı yalnız denemek için `"w"` ile açmak bile içeriği boşaltır. Korumak için `"r"`, sona eklemek için `"a"` seçin.
    ]),
    kart(c_turuncu, [Satır Sonunu Unutmak], sol-cubuk: true, ic: 6pt, [
      `write("A"); write("B")` sonucu `AB` olur. `readlines()` ise `\n` karakterlerini listeden kaldırmaz.
    ]),
    kart(c_mor, [JSON'un Sonuna Nesne Eklemek], sol-cubuk: true, ic: 6pt, [
      JSON günlük değildir: `load` → listede `append` → bütün belgeyi `dump` ile `"w"` modunda yeniden kaydedin.
    ]),
  )),

  // ---------- ÖRNEK UYGULAMA ----------
  bolum(none, [Örnek Uygulama: Kalıcı Not Listesi], grid(
    columns: (1.45fr, 0.85fr), column-gutter: 8pt, align: horizon,
    kodblok(c: c_mavi, boy: 7.3pt,
      "import json",
      "from pathlib import Path",
      "yol = Path(\"not.json\")",
      "veri = {\"ad\": \"Ece\", \"notlar\": []}",
      "veri[\"notlar\"].append(90)",
      "with yol.open(\"w\", encoding=\"utf-8\") as f:",
      "    json.dump(veri, f, ensure_ascii=False, indent=4)",
      "with yol.open(encoding=\"utf-8\") as f:",
      "    print(json.load(f))",
    ),
    kart(c_yesil, [İşlem ve Örnek Çıktı], [
      İç içe veriye `90` eklenir, bütün belge JSON olarak kaydedilir ve hemen geri okunur.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.4pt,
        "{'ad': 'Ece', 'notlar': [90]}",
      )
      #v(3pt)
      Sonraki açılışta da `load()` kayıtlı listeyi geri getirir.
    ]),
  )),

  // ---------- ÖZET ----------
  ozet("Özet", [
    Göreceli yolu çalışma klasörüyle birlikte düşünün; `with` ve UTF-8 kullanın. Modu veriye göre seçin, satır sonlarını açıkça yönetin, eksik dosyayı `Path` ve `try-except` ile karşılayın. JSON'da anahtar/tür kurallarına uyun ve iç içe veriyi oku–değiştir–kaydet akışıyla kalıcı hâle getirin.
  ]),
)
