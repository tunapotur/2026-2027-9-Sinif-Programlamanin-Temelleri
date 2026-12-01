// İnfografik: Döngü Yapıları (tek sayfa)
// Kullanım: ana belgede  #include "03_Files/Unite_02_Dongu_Yapilari/14_infografik_dongu_yapilari.typ"
#import "/02_Files/infografik_ortak.typ": *

#sayfa(
  (auto, 150pt, 128pt, 148pt, 95pt, 114pt, auto),

  // ---------- BAŞLIK ----------
  baslik_bandi(
    [=== Döngü Yapıları İnfografik],
    [Tekrarlı işlemleri otomatikleştiren for ve while döngüleri, range() ve döngü kontrolü],
    [for #h(2pt) · #h(2pt) range() #h(2pt) · #h(2pt) while],
  ),

  // ---------- 1. İKİ TEMEL DÖNGÜ VE RANGE ----------
  bolum(1, [İki Temel Döngü Yapısı ve `range()`], ipucu: [DRY: Kendini Tekrar Etme], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_mavi, [Belirli Tekrar (`for`)], ikon_: daire(1, c_mavi.main, r: 7pt), [
      Tekrar sayısı *baştan belli* ise kullanılır.
      #v(3pt)
      #kodblok(c: c_mavi, boy: 7.8pt,
        "for i in range(3):",
        "    print(f\"Adım: {i}\")",
      )
      #v(2pt)
      Çıktı: #kod("0, 1, 2", c: c_mavi, boy: 7.8pt) (toplam 3 tur).
    ]),
    kart(c_yesil, [Koşullu Tekrar (`while`)], ikon_: daire(2, c_yesil.main, r: 7pt), [
      Koşul #kod("True", c: c_yesil, boy: 8pt) olduğu sürece çalışır.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.8pt,
        "sayac = 1",
        "while sayac <= 3:",
        "    print(sayac)",
        "    sayac += 1",
      )
    ]),
    kart(c_mor, [`range()` Parametreleri], ikon_: daire(3, c_mor.main, r: 7pt), [
      Başlangıç dâhil, *bitiş hariçtir* (indeksler #kod("0", c: c_mor, boy: 7.8pt)'dan başlar).
      #v(3pt)
      #kodblok(c: c_mor, boy: 7.4pt,
        "range(5)        # 0,1,2,3,4",
        "range(2, 6)     # 2,3,4,5",
        "range(1, 10, 2) # 1,3,5,7,9",
        "range(8, 2, -2) # 8,6,4",
      )
    ]),
  )),

  // ---------- 2. FOR MU WHILE MI VE DÖNGÜ KONTROLÜ ----------
  bolum(2, [`for` mu, `while` mı? ve Döngü Kontrolü], grid(
    columns: (1fr, 1fr), column-gutter: 6pt,
    kart(c_turuncu, [Doğru Döngüyü Seçmek], ikon_: ikon("!", c_turuncu.main), [
      - Adım sayısı önceden biliniyorsa #kod("for", c: c_turuncu, boy: 8pt) seçilir.
      - Bitiş kullanıcı girdisine veya bir olaya bağlıysa #kod("while", c: c_turuncu, boy: 8pt) kullanılır.
      - *Nöbetçi değer* (ör. çıkış için `0` / `-1`) ve *girdi doğrulama* için #kod("while", c: c_turuncu, boy: 8pt) idealdir.
    ]),
    kart(c_mavi, [`break`, `continue` ve Temiz Alternatifler], ikon_: ikon("→", c_mavi.main), [
      - #kod("break", c: c_mavi, boy: 8pt) döngüyü erken sonlandırır; #kod("continue", c: c_mavi, boy: 8pt) o turu atlar.
      - Okunabilirlik için #kod("break", c: c_mavi, boy: 8pt) yerine *bayrak değişkeni* (`devam = True`), #kod("continue", c: c_mavi, boy: 8pt) yerine #kod("if", c: c_mavi, boy: 8pt) koşulu tercih edilir.
    ]),
  )),

  // ---------- 3. İÇ İÇE DÖNGÜLER VE DEĞİŞKEN ÖMRÜ ----------
  bolum(3, [İç İçe Döngüler ve Değişkenlerin Ömrü], grid(
    columns: (1fr, 1fr), column-gutter: 6pt,
    kart(c_yesil, [İç İçe Döngüler (Nested Loop)], [
      Dış döngünün *her bir adımı* için iç döngü başından sonuna kadar tüm turlarını tamamlar.
      #v(4pt)
      #kodblok(c: c_yesil, boy: 7.6pt,
        "for dis in range(1, 3):     # 2 tur",
        "    for ic in range(1, 4):  # 3 tur",
        "        print(dis, ic)      # Toplam 6 kez",
      )
    ]),
    kart(c_mor, [Değişkenlerin Ömrü (Life Cycle)], [
      - Girintili blok içinde tanımlanan değişken kural olarak *o blok içinde yaşar*; blok dışında kullanılmamalıdır.
      #v(3pt)
      - Döngü bittikten sonra da kullanılacak #kod("toplam", c: c_mor, boy: 7.8pt) gibi değişkenler mutlaka *döngüden önce* tanımlanmalıdır.
    ]),
  )),

  // ---------- 4. TUZAKLAR ----------
  bolum(4, [Sık Yapılan Hatalar ve Kritik Tuzaklar], grid(
    columns: (1fr,) * 3, column-gutter: 6pt,
    kart(c_kirmizi, [Sonsuz Döngü Riski], sol-cubuk: true, ic: 6pt, [
      #kod("while", c: c_kirmizi, boy: 8pt) içinde sayaç güncellenmezse döngü durmaz. Durdurmak için #kod("Ctrl + C", c: c_kirmizi, boy: 7.8pt) kullanılır.
    ]),
    kart(c_turuncu, [Bitiş Değeri Tuzağı], sol-cubuk: true, ic: 6pt, [
      #kod("range(1, 5)", c: c_turuncu, boy: 7.8pt) ifadesinde `5` dâhil değildir (`1, 2, 3, 4` üretir); sayma #kod("0", c: c_turuncu, boy: 7.8pt)'dan başlar.
    ]),
    kart(c_kirmizi, [Geri Sayımda Yanlış Adım], sol-cubuk: true, ic: 6pt, [
      #kod("range(2, 8, -1)", c: c_kirmizi, boy: 7.8pt) hiç çalışmaz. Geriye sayarken başlangıç > bitiş ve adım negatif olmalıdır.
    ]),
  )),

  // ---------- ÖRNEK KOD ----------
  bolum(none, [Örnek Uygulama: 1'den 5'e Kadar Sayıların Toplamı], grid(
    columns: (1.35fr, 1fr), column-gutter: 8pt, align: horizon,
    kodblok(c: c_mavi, boy: 8pt,
      "toplam = 0  # Döngü dışında tanımlanır",
      "",
      "for sayi in range(1, 6):",
      "    toplam += sayi",
      "",
      "print(f\"Toplam: {toplam}\")",
    ),
    kart(c_yesil, [Çalışma Mantığı ve Örnek Çıktı], [
      `toplam` döngüden önce `0` yapılır; her turda `1..5` eklenir.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.8pt,
        "Toplam: 15",
      )
    ]),
  )),

  // ---------- ÖZET ----------
  ozet("Özet", [
    Tekrarlı işlemlerde *DRY* ilkesi gereği döngü kullanılır: adım sayısı belliyse #kod("for") ve #kod("range()"), koşula bağlıysa #kod("while") seçilir; sayaç güncellemesi, bitiş sınırının hariç olması ve değişken ömrü daima kontrol edilmelidir.
  ]),
)
