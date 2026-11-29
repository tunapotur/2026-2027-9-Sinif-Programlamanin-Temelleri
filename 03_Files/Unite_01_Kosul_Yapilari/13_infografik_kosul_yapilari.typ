// İnfografik: Koşul Yapıları (tek sayfa)
// Kullanım: ana belgede  #include "03_Files/Unite_01_Kosul_Yapilari/13_infografik_kosul_yapilari.typ"
#import "/02_Files/infografik_ortak.typ": *

#sayfa(
  (auto, 165pt, 118pt, 132pt, 95pt, auto, 1fr),

  // ---------- BAŞLIK ----------
  baslik_bandi(
    [=== Koşul Yapıları İnfografik],
    [Program akışını yönlendiren karar mekanizmaları, girinti kuralı ve mantıksal bağlaçlar],
    [if #h(2pt) → #h(2pt) elif #h(2pt) → #h(2pt) else],
  ),

  // ---------- 1. ÜÇ TEMEL KARAR YAPISI ----------
  bolum(1, [Üç Temel Karar Yapısı], ipucu: [Sıralı akıştan koşullu akışa geçiş], grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    kart(c_mavi, [Tek Yönlü (`if`)], ikon_: daire(1, c_mavi.main, r: 7pt), [
      Yalnızca koşul #kod("True", c: c_mavi, boy: 8pt) ise ek işlem yapar; aksi hâlde bloğu atlar.
      #v(3pt)
      #kodblok(c: c_mavi, boy: 7.8pt,
        "if sicaklik < 0:",
        "    print(\"Don uyarısı\")",
      )
      #v(2pt)
      Koşul #kod("False", c: c_mavi, boy: 7.8pt) ise sonraki satırdan devam eder.
    ]),
    kart(c_yesil, [Çift Yönlü (`if-else`)], ikon_: daire(2, c_yesil.main, r: 7pt), [
      İki olasılıktan *biri mutlaka* çalışır. #kod("else", c: c_yesil, boy: 8pt) kendi başına koşul almaz.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.8pt,
        "if yas >= 18:",
        "    print(\"Reşit\")",
        "else:",
        "    print(\"Reşit değil\")",
      )
    ]),
    kart(c_mor, [Çok Kriterli (`if-elif-else`)], ikon_: daire(3, c_mor.main, r: 7pt), [
      Yukarıdan aşağıya kontrol eder; *ilk doğru* dal çalışır, diğerleri atlanır.
      #v(3pt)
      #kodblok(c: c_mor, boy: 7.4pt,
        "if notu >= 85:",
        "    print(\"Pekiyi\")",
        "elif notu >= 70:",
        "    print(\"İyi\")",
        "else:",
        "    print(\"Kaldı\")",
      )
    ]),
  )),

  // ---------- 2. SÖZDİZİMİ, GİRİNTİ VE KISA DEVRE ----------
  bolum(2, [Sözdizimi, Girinti Kuralı ve Değerlendirme Mantığı], ipucu: [Python blokları süslü parantez yerine girinti ile ayırır], grid(
    columns: (1fr, 1fr), column-gutter: 6pt,
    kart(c_turuncu, [İki Nokta (`:`) ve 4 Boşluk Girinti], ikon_: ikon("!", c_turuncu.main), [
      - #kod("if", c: c_turuncu, boy: 8pt), #kod("elif", c: c_turuncu, boy: 8pt) ve #kod("else", c: c_turuncu, boy: 8pt) satırları mutlaka #kod(":", c: c_turuncu, boy: 8pt) ile biter.
      - Blok içindeki tüm satırlar *4 boşluk* (1 Tab) içeriden yazılır.
      - Girinti bittiği anda karar bloku da sona erer.
    ]),
    kart(c_mavi, [Koşul Sırası ve Kısa Devre (Short-Circuit)], ikon_: ikon("→", c_mavi.main), [
      - #kod("if-elif", c: c_mavi, boy: 8pt) zincirinde koşullar *dar/özelden genele* sıralanmalıdır.
      - #kod("and", c: c_mavi, boy: 8pt) ilk #kod("False", c: c_mavi, boy: 8pt) değerinde, #kod("or", c: c_mavi, boy: 8pt) ilk #kod("True", c: c_mavi, boy: 8pt) değerinde durur.
      - Örnek: #kod("bolen != 0 and sayi / bolen > 2", c: c_mavi, boy: 7.7pt) sıfıra bölme hatasını önler.
    ]),
  )),

  // ---------- 3. KARŞILAŞTIRMA, MANTIK VE İÇ İÇE YAPI ----------
  bolum(3, [Koşul Oluşturma: Operatörler ve İç İçe Yapılar], grid(
    columns: (1.1fr, 1fr), column-gutter: 6pt,
    kart(c_yesil, [Karşılaştırma ve Mantıksal Operatörler], [
      #rozet("==  !=  <  >  <=  >=", c_yesil, boy: 7.8pt)\
      #v(4pt)
      Sonucu daima #kod("True", c: c_yesil, boy: 7.8pt) veya #kod("False", c: c_yesil, boy: 7.8pt) olur.
      #v(4pt)
      #grid(
        columns: (auto, 1fr), column-gutter: 6pt, row-gutter: 5pt, align: horizon,
        rozet("and", c_turuncu, boy: 8pt), [Her iki koşul da #kod("True", c: c_turuncu, boy: 7.8pt) ise sonuç #kod("True", c: c_turuncu, boy: 7.8pt).],
        rozet("or", c_mavi, boy: 8pt), [En az bir koşul #kod("True", c: c_mavi, boy: 7.8pt) ise sonuç #kod("True", c: c_mavi, boy: 7.8pt).],
        rozet("not", c_mor, boy: 8pt), [Mantıksal sonucu tersine çevirir.],
      )
    ]),
    kart(c_mor, [İç İçe `if` mi, Mantıksal Operatör mü?], [
      - İki şart *tek bir ortak sonuç* üretiyorsa #kod("and", c: c_mor, boy: 8pt) / #kod("or", c: c_mor, boy: 8pt) kullanmak kodu sadeleştirir.
      #v(6pt)
      - İlk şarta bağlı *farklı alt sorular* sorulacaksa iç içe #kod("if", c: c_mor, boy: 8pt) tercih edilir.
      #v(6pt)
      #kodblok(c: c_mor, boy: 7.6pt,
        "if yas < 18:",
        "    if ogrenci == \"evet\":",
        "        indirim = True",
      )
    ]),
  )),

  // ---------- 4. TUZAKLAR ----------
  bolum(4, [Sık Yapılan Hatalar ve Kritik Tuzaklar], grid(
    columns: (1fr,) * 3, column-gutter: 6pt,
    kart(c_kirmizi, [`=` ile `==` Karışıklığı], sol-cubuk: true, ic: 6pt, [
      #kod("=", c: c_kirmizi, boy: 8pt) değer atar, #kod("==", c: c_kirmizi, boy: 8pt) eşitlik sorar. #kod("if x = 5:", c: c_kirmizi, boy: 8pt) yazmak sözdizimi hatası verir.
    ]),
    kart(c_turuncu, [Girinti ve `:` Hatası], sol-cubuk: true, ic: 6pt, [
      Satır sonundaki #kod(":", c: c_turuncu, boy: 8pt) unutulursa veya blok içi hizalama bozulursa #kod("IndentationError", c: c_turuncu, boy: 7.8pt) oluşur.
    ]),
    kart(c_kirmizi, [Yanlış Koşul Sırası], sol-cubuk: true, ic: 6pt, [
      Önce #kod("notu >= 50", c: c_kirmizi, boy: 7.8pt) yazılırsa alttaki #kod("elif notu >= 85", c: c_kirmizi, boy: 7.8pt) dalına hiçbir zaman ulaşılamaz.
    ]),
  )),

  // ---------- ÖZET ----------
  ozet("Özet", [
    Koşul yapıları programın duruma göre karar vermesini sağlar: *tek şart* için #kod("if"), *iki seçenek* için #kod("if-else"), *çoklu durum* için #kod("if-elif-else") kullanılır; girinti, #kod("==") operatörü ve koşul sırası daima kontrol edilmelidir.
  ]),

  // ---------- ÖRNEK KOD (if-else) ----------
  bolum(none, [Örnek Uygulama: Tek / Çift Sayı Kontrolü], ipucu: [Mod operatörü (%) ve if-else ile karar verme], grid(
    columns: (1.35fr, 1fr), column-gutter: 8pt, align: horizon,
    kodblok(c: c_mavi, boy: 8pt,
      "sayi = int(input(\"Bir tam sayı giriniz: \"))",
      "if sayi % 2 == 0:",
      "    print(f\"{sayi} bir ÇİFT sayıdır.\")",
      "else:",
      "    print(f\"{sayi} bir TEK sayıdır.\")",
    ),
    kart(c_yesil, [Çalışma Mantığı ve Örnek Çıktı], [
      `sayi % 2 == 0` koşulu *Doğru* ise `if`, *Yanlış* ise `else` bloku çalışır.
      #v(3pt)
      #kodblok(c: c_yesil, boy: 7.8pt,
        "Bir tam sayı giriniz: 17",
        "17 bir TEK sayıdır.",
      )
    ]),
  )),
)
