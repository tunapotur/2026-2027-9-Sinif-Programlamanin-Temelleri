#import "pageGeneralConfig.typ": *
#import "lib/flowchart.typ": *
#import "lib/qr_code.typ": *
#import "lib/icerik-tablo.typ": *
#import "lib/akis-sembolleri.typ": *
#import "lib/not-block.typ":*

/* #show: conf

#outline(title: "İçindekiler", indent: 12pt)
#pagebreak(to: "odd")
#counter(page).update(1)
#set page(numbering: "1") */

#include "01_Files/bolum_baslik.typ"

== Algoritmik Düşünme ve Tasarım

=== Problem Analizi ve Bileşenleri

#not_block(title: "Analiz:")[Bir olayı veya durumu incelemek ve ayrıntılı biçimde anlamaya çalışmaktır.]
#v(-0.5em)
Programlama sürecinde problem analizi, çözülmesi gereken sorunu dikkatlice inceleme aşamasıdır. Bu aşamada sorunun ne olduğu, çözüm için hangi bilgilere ihtiyaç duyulduğu, bu bilgilerle neler yapılacağı ve sonunda hangi sonucun elde edilmek istendiği belirlenir.
Örneğin okul kantinindeki sıra sorununda öğrenci sayısı ve alışveriş süreleri incelenir. Daha sonra bekleme süresini azaltacak bir sıra düzeni planlanır.

=== Algoritma ve Tasarım Kriterleri
Algoritma, belirli bir problemi çözmek veya hedeflenen bir amaca ulaşmak için tasarlanan, açık ve sıralı adımlardır. Algoritmadaki adımlar açık olmalı, sırayla uygulanmalı ve bir sonuca ulaşmalıdır.

*Örnek:* İki sayının toplamını bulma;
+ Birinci sayıyı al.
+ İkinci sayıyı al.
+ İki sayıyı topla.
+ Sonucu ekrana yazdır.
Örneğin girilen sayılar 8 ve 5 ise, ekranda 13 sonucu gösterilir.

=== Problemi Bileşenlerine Ayırma
Problemi Bileşenlerine Ayırma, büyük ve karmaşık bir problemi daha küçük ve yönetilebilir parçalara bölme yöntemidir. Her parça ayrı ayrı incelenir ve çözülür. Bu yöntem, hataları bulmayı, sistemi geliştirmeyi ve güncellemeyi kolaylaştırır.

*Örnek: Dijital oyun tasarlama :* Oyunun karakter hareketleri, sesleri ve puan sistemi ayrı bölümler olarak hazırlanır. Bu bölümler daha sonra birleştirilir. Böylece oyunu geliştirmek ve hataları bulmak kolaylaşır.

=== Girdi-İşlem-Çıktı Modeli
Bilgisayarda problemler genellikle Girdi–İşlem–Çıktı modeliyle çözülür.

*#underline[Girdi]:* Sisteme verilen bilgiler veya verilerdir.

*#underline[İşlem]:* Bu bilgiler üzerinde yapılan hesaplama ve kontrollerdir.

*#underline[Çıktı]:* İşlem sonunda elde edilen sonuçtur.

*Örnek:* Bankamatikten para çekme
Kullanıcının kartı, şifresi ve çekmek istediği para miktarı girdidir. Bankamatik şifreyi kontrol eder ve yeterli bakiye olup olmadığına bakar; bu bölüm işlemdir. Para, makbuz ve ekranda gösterilen yeni bakiye ise çıktıdır.

=== Akış Şeması (Flowchart)
Akış şeması, bir algoritmanın kod yazılmadan önce semboller ve çizimler kullanılarak gösterilmesidir. Çözüm adımlarını daha kolay anlamayı, kontrol etmeyi ve hataları kodlamaya başlamadan fark etmeyi sağlar.

=== Sözde Kod ve Elle Çalıştırma
*Sözde kod,* bir algoritmayı herhangi bir programlama dilinin kurallarına bağlı kalmadan, günlük dile yakın ve açık komutlarla yazma yöntemidir. Sözde kodlar, programcının mantık hatalarına odaklanmasını kolaylaştırır.

*Dry run(Elle Çalıştırma),* bir algoritmayı kodlamadan önce kağıt üzerinde adım adım çalıştırma yöntemidir. Bu sırada değişkenlerin değerleri takip edilir ve sonucun doğru olup olmadığı kontrol edilir. Böylece mantık hataları erken fark edilir.

==== Örnek 1: İki Sayının Toplamını Bulma
Kullanıcı tarafından girilen iki sayının toplamını ekrana yazdıran sözde kodu ve elle çalıştırma tablosunu hazırlayın. Birinci ve ikinci sayı için kullanıcıdan alınan değerler için sırasıyla *s1* ve *s2* değişkenlerini, toplam için *toplam* değişkenini kullanın.

*Sözde Kod*
1. Adım: BAŞLA.
2. Adım: Birinci sayıyı (*s1*) kullanıcıdan al.
3. Adım: İkinci sayıyı (*s2*) kullanıcıdan al.
4. Adım: *toplam = s1 + s2* işlemini yap.
5. Adım: toplam *sonucunu ekrana yazdır*.
6. Adım: DUR.

*Elle Çalıştırma Tablosu* \
*Örnek Girdiler:* s1 = 15, s2 = 25  *Beklenen Çıktı:* toplam = 40
#icerik-tablo(
  sutunlar: (1.25cm, 5cm, 1cm, 1cm,2cm, 1fr),
  sutun_basliklari: (
    [Adım],
    [İşlem],
    [s1],
    [s2],
    [toplam],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
  hucre_bosluk: 8.25pt,
  [1], [BAŞLA], [-], [-], [-], [Algoritma başlar],
  [2], [*s1* değerini oku.], [*15*], [-], [-], [Kullanıcı 15 sayısını girer],
  [3], [*s2* değerini oku.], [15], [*25*], [-], [Kullanıcı 25 sayısını girer],
  [4], [*toplam = s1 + s2*], [15], [25], [*40*], [15 + 25 = 40 işlemi gerçekleşir],
  [5], [toplam değerini yazdır], [15], [25], [40], [Ekrana 40 sonucu yazılır],
  [6], [DUR], [15], [25], [40], [Algoritma başarıyla sonlanır],
)

==== Karşılaştırma Operatörleri ve Kullanım Örnekleri

Algoritmalar; günlük hayatta olduğu gibi belirli koşullara göre farklı yollara sapabilir. Yazılımcılar, iki veriyi birbiriyle kıyaslayan ve aralarındaki mantıksal ilişkiyi belirleyen *karşılaştırma operatörlerini* kullanarak *Doğru*(True) veya *Yanlış*(False) mantıksal sonucunu hesaplar.

Aşağıda ki tabloda sık karşılaştırma operatörleri ve kullanımı gösterilmektedir.

#icerik-tablo(
  sutunlar: (2.2cm, 2.6cm, 3.5cm, 1fr),
  sutun_basliklari: (
    [Operatör],
    [Anlamı],
    [Örnek Kullanım],
    [Bilgisayar Dilindeki Karşılığı ve Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, left + horizon),
  hucre_bosluk: 8.25pt,
  [==], [Eşittir], [tahmin == 1234], [*tahmin* değeri, *1234* sayısına eşitse sonuç *Doğru* olur.],
  [!=], [Eşit Değildir], [sifre != "123"], [Şifre, "123" değerine eşit değilse sonuç *Doğru* olur.],
  [>], [Büyüktür], [yas > 18], [Yaş değeri, 18’den büyükse sonuç *Doğru* olur.],
  [<], [Küçüktür], [sicaklik < 0], [Sıcaklık, 0’dan küçükse sonuç *Doğru* olur.],
  [>=], [Büyük Eşittir], [puan >= 50], [Puan, 50 veya 50’den daha büyükse sonuç *Doğru* olur.],
  [<=], [Küçük Eşittir], [hiz <= 90], [Hız, 90 veya 90’dan daha küçükse sonuç *Doğru* olur.],
)

===== Karşılaştırma Operatörleri İle Yapılan İşlem Örnekleri
#icerik-tablo(
  sutunlar: (4cm, 5cm, 1fr),
  sutun_basliklari: (
    [Operatör],
    [Örnek İşlem],
    [Sonuç],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, left + horizon),
  hucre_bosluk: 5pt,
  bolunebilir: true,
  table.cell(rowspan: 5)[*EŞİTTİR (==)*], [*5 == 5*], [true (1)],
  [*12 == 20*], [false (0)],
  [*"Tuna" == "Tuna"*], [true (1)],
  [*"Ahmet" == "ahmet"*], [false (0) (Büyük/küçük harf duyarlılığı)],
  [*-10 == 10*], [false (0)],
  table.cell(rowspan: 5)[*EŞİT DEĞİLDİR (!=)*], [*10 != 5*], [true (1)],
  [*7 != 7*], [false (0)],
  [*"Java" != "Python"*], [true (1)],
  [*"Okul" != "Okul"*], [false (0)],
  [*-4 != 4*], [true (1)],
  table.cell(rowspan: 5)[*BÜYÜKTÜR (>)*], [*15 > 8*], [true (1)],
  [*3 > 10*], [false (0)],
  [*5 > 5*], [false (0)],
  [*-2 > -10*], [true (1)],
  [*0.5 > 0.2*], [true (1)],
  table.cell(rowspan: 5)[*KÜÇÜKTÜR (<)*], [*4 < 9*], [true (1)],
  [*25 < 12*], [false (0)],
  [*7 < 7*], [false (0)],
  [*-15 < -3*], [true (1)],
  [*1.25 < 1.30*], [true (1)],
  table.cell(rowspan: 5)[*BÜYÜK EŞİTTİR (>=)*], [*18 >= 18*], [true (1)],
  [*20 >= 15*], [true (1)],
  [*6 >= 10*], [false (0)],
  [*0 >= 0*], [true (1)],
  [*-5 >= -5*], [true (1)],
  table.cell(rowspan: 5)[*KÜÇÜK EŞİTTİR (<=)*], [*5 <= 5*], [true (1)],
  [*3 <= 8*], [true (1)],
  [*14 <= 9*], [false (0)],
  [*-8 <= -2*], [true (1)],
  [*100 <= 99*], [false (0)],
)

==== Örnek 1 Hatalı Giriş Kontrolü Algoritması

Kullanıcının önceden belirlediği bir şifre ile sisteme girişini kontrol eden programının sözde kodunu ve elle çalıştırma tablosunu hazırlayın. Sistem şifresi için *sistemKey*, kullanıcı şifresi için *kullaniciKey* kullanılacak.

*Sözde Kod*
1. Adım: BAŞLA
2. Adım: *sistemKey = 1234*
3. Adım: kullanıcıdan (*kullaniciKey*) değerini al
4. Adım: *EĞER sistemKey == kullaniciKey*
          \ *EVET* ise "Sisteme Girer"
          \ *HAYIR* ise "Sisteme Giremez!"    
5. Adım: BİTİR

*Elle Çalışma Tablosu* \
*Örnek Girdiler:* sistemKey=1234, kullaniciKey=9876, *Beklenen Çıktı:* Sisteme Giremez

  #icerik-tablo(
    sutunlar: (0.7cm, 3.4cm, 1.4cm, 1.4cm, 2.5cm, 2.2cm, 1fr),
    sutun_basliklari: (
      [Ad],
      [İşlem],
      [sistem Key],
      [kullanici Key],
      [Koşul\ sistemKey == kullaniciKey],
      [Çıktı],
      [Açıklama],
    ),
    sutun_baslik_hizalama: center + horizon,
    icerik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
    hucre_bosluk: 7pt,
    baslik-boyut: 9pt,
    [1], [BAŞLA], [-], [-], [-], [-], [Algoritma başlar.],
    [2], [sistemKey = 1234], [*1234*], [-], [-], [-], [Kodun içinde sistem şifresi *sistemKey=1234* oluşturuldu],
    [3], [kullaniciKey = 9876 Gir], [1234], [*9876*], [-], [-], [Kullanıcıdan *kullaniciKey=9876* değeri alındı.],
    [4], [sistemKey == kullaniciKey], [1234], [9876], [*HAYIR*], [*Giriş yapılamaz!*], [#text(size:9pt)[ Sistemde bulunan şifre ile kullanıcının girdiği şifre karşılaştırılır. Kullanıcı sisteme giremez! ]],
    [5], [DUR], [1234], [9876], [-], [-], [Algoritma başarıyla sonlanır.],
  )

#pagebreak()
*Elle Çalışma Tablosu* \
*Örnek Girdiler:* sistemKey=1234, kullaniciKey=1234, *Beklenen Çıktı:* Sisteme Girer

#icerik-tablo(
  sutunlar: (0.7cm, 4.25cm, 1.4cm, 1.4cm, 2.5cm, 2.4cm, 1fr),
  sutun_basliklari: (
    [Ad],
    [İşlem],
    [sistem Key],
    [kullanici Key],
    [Koşul\ sistemKey == kullaniciKey],
    [Çıktı],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
  hucre_bosluk: 7pt,
  boyut: 9pt,
  baslik-boyut: 8pt,
  [1], [BAŞLA], [-], [-], [-], [-], [Algoritma başlar.],
  [2], [sistemKey = 1234], [*1234*], [-], [-], [-], [Kodun içinde sistem şifresi *sistemKey=1234* oluşturuldu],
  [3], [kullaniciKey = 1234 Gir], [1234], [*1234*], [-], [-], [Kullanıcıdan *kullaniciKey=1234* değeri alındı.],
  [4], [sistemKey == kullaniciKey], [1234], [1234], [*EVET*], [*Giriş yapılır.*], [#text(size:9pt)[ Sistemde bulunan şifre ile kullanıcının girdiği şifre karşılaştırılır. Kullanıcı sisteme girer. ]],
  [5], [DUR], [1234], [1234], [-], [-], [Algoritma başarıyla sonlanır.],
)


==== Örnek 2 Sıcaklık Kontrolü (Sayfa 28 Örnek 3)
Ortam sıcaklığı (*SICAKLIK*) 20 derecenin altına düştüğünde kombiyi çalıştıran, 20 derecenin üzerine çıktığında ise kombiyi durduran bir termostat programının sözde kodunu ve elle çalıştırma tablosunu hazırlayın.

*Sözde Kod*
1. Adım: BAŞLA
2. Adım: Sıcaklık değeri oku *SICAKLIK*
3. Adım: *EĞER SICAKLIK < 20*
          \ *EVET* ise "Kombi Çalıştır"
          \ *HAYIR* ise "Kombi Durdu"    
4. Adım: BİTİR

*Elle Çalışma Tablosu*\
*Örnek Girdiler:* SICAKLIK = 18, *Beklenen Çıktı:* Kombi Çalışır
#icerik-tablo(
  sutunlar: (1.1cm, 3cm, 1.75cm, 2.5cm, 1.75cm, 1fr),
  sutun_basliklari: (
    [Adım],
    [İşlem],
    [SICAKLIK],
    [Koşul\ (SICAKLIK < 20)],
    [Çıktı],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
  baslik-boyut: 8pt,
  hucre_bosluk: 5pt,
  [1], [BAŞLA], [-], [-], [-], [Algoritma başlar.],
  [2], [SICAKLIK oku], [*18*], [-], [-], [Ortamdaki sıcaklık değeri okunur, SICAKLIK değerine atanır],
  [3], [SICAKLIK < 20], [18], [*EVET*], [*Kombi Çalışır!*], [Koşul Evet],
  [4], [DUR], [18], [-], [-], [Algoritma başarıyla sonlanır.],
)

*Örnek Girdiler:* SICAKLIK = 22, *Beklenen Çıktı:* Kombi Durur
#icerik-tablo(
  sutunlar: (1.1cm, 3cm, 2cm, 3.5cm, 2cm, 1fr),
  sutun_basliklari: (
    [Adım],
    [İşlem],
    [SICAKLIK],
    [Koşul\ (SICAKLIK < 20)],
    [Çıktı],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
  hucre_bosluk: 7pt,
  [1], [BAŞLA], [-], [-], [-], [Algoritma başlar.],
  [2], [SICAKLIK oku], [*20*], [-], [-], [Ortamdaki sıcaklık değeri okunur, SICAKLIK değerine atanır],
  [3], [SICAKLIK < 20], [20], [*HAYIR*], [*Kombi Durur!*], [Koşul Hayır],
  [4], [DUR], [18], [-], [-], [Algoritma başarıyla sonlanır.],
)

#pagebreak()
==== Örnek 3: Yaş Kontrolü ve Ehliyet Alabilme
Kullanıcıdan o günün yılını (*sistemYil*) ve kullanıcıdan doğum yılını (*dogumYil*) alarak kullanıcının 18 yaşından büyük olması durumunda "*Ehliyet Alır!*" küçük olması durumunda "*Ehliyet Almaz!*" yazısını ekrana yazdıran programın sözde kodunu ve elle çalışma tablosunu hazırlayınız.

*Sözde Kod*
1. Adım: BAŞLA.
2. Adım: Sistem Tarihi (*sistemYil*) değerini oku.
3. Adım: Kullanıcının Doğum Yılı (*dogumYil*) değerini oku.
4. Adım: *yas = sistemYil - dogumYil* işlemini yap.
5. Adım:  *Eğer yas >= 18* 
 \ *EVET* ise "*Ehliyet Alır!*" mesajını yazdır.   
  \ *HAYIR* ise "*Ehliyet Almaz!*" mesajını yazdır.
6. Adım: DUR.

*Elle Çalışma Tablosu*\
*Örnek Girdiler:* Sistem Tarihi (sistemYil) = 2026, Doğum Yılı (dogumYil) = 2005, *Beklenen Çıktı:* Ehliyet alabilirsiniz.
#icerik-tablo(
  sutunlar: (1.1cm, 3.9cm, 1.3cm, 1.3cm, 1.2cm, 2.4cm, 1.4cm, 1fr),
  sutun_basliklari: (
    [Adım],
    [İşlem],
    [#text(size:7pt)[sistemYil]],
    [#text(size:7pt)[dogumYil]],
    [yas],
    [Koşul\ (yas >= 18)],
    [Çıktı],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
  hucre_bosluk: 6pt,
  boyut: 9pt,
  [1], [BAŞLA], [-], [-], [-], [-], [-], [Algoritma başlar.],
  [2], [sistemYil oku], [*2026*], [-], [-], [-], [-], [Sistem tarihi alınır.],
  [3], [dogumYil oku], [2026], [*2005*], [-], [-], [-], [Kullanıcı 2005 sayısını girer.],
  [4], [#text(size:8pt)[yas =\sistemYil - dogumYil]], [2026], [2005], [*21*], [-], [-], [2026 - 2005 = 21],
  [5], [yas >= 18], [2026], [2005], [21], [*Evet*], [*Ehliyet Alır!*], [Koşul doğru $->$ mesaj yazdırılır.],
  [6], [DUR], [2026], [2005], [21], [-], [-], [Algoritma başarıyla sonlanır.],
)

*Örnek Girdiler: * Sistem Tarihi (sistemYil) = 2026, Doğum Yılı (dogumYil) = 2010, *Beklenen Çıktı: * Ehliyet almak için henüz küçüksünüz.

#icerik-tablo(
  sutunlar: (1.1cm, 3.9cm, 1.3cm, 1.3cm, 1.2cm, 2.4cm, 1.4cm, 1fr),
  sutun_basliklari: (
    [Adım],
    [İşlem],
    [#text(size:7pt)[sistemYil]],
    [#text(size:7pt)[dogumYil]],
    [yas],
    [Koşul\ (yas >= 18)],
    [Çıktı],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
  hucre_bosluk: 6pt,
  boyut: 9pt,
  [1], [BAŞLA], [-], [-], [-], [-], [-], [Algoritma başlar.],
  [2], [sistemYil oku], [*2026*], [-], [-], [-], [-], [Sistem tarihi alınır.],
  [3], [dogumYil oku], [2026], [*2010*], [-], [-], [-], [Kullanıcı 2010 sayısını girer.],
  [4], [#text(size:8pt)[yas =\sistemYil - dogumYil]], [2026], [2010], [*16*], [-], [-], [2026 - 2010 = 16],
  [5], [yas >= 18], [2026], [2010], [16], [*Hayır*], [*Ehliyet Almaz!*], [Koşul yanlış $->$ mesaj yazdırılır.],
  [6], [DUR], [2026], [2010], [16], [-], [-], [Algoritma başarıyla sonlanır.],
)


#let flowgorithmYoutubeEgitim = "https://youtube.com/playlist?list=PL9A3J9niD78dSHTvHwow4QCkQqPmJNTcs"
#let flowgorithm = "http://www.flowgorithm.org"
#let thonny = "https://thonny.org/"
#let githubDersPdf = "https://tunapotur.github.io/2026-2027-9-Sinif-Programlamanin-Temelleri/2026_2027_9_programlamanin_temelleri.pdf"
#let githubDersPdfKisa = "kisa.link/hpYCg"

#v(2em)
==== Flowgorithm ve Thonny Uygulamaları
Derslerimizde kullanacağımız yazılımların kurulum bağlantılarına ve destekleyici eğitim videolarına yan taraftaki karekodları taratarak veya altlarındaki bağlantılara tıklayarak doğrudan erişebilirsiniz.

#link-box(
  url: flowgorithm,
  title: "Flowgorithm Programı",
  desc: [Algoritmik düşünme becerimizi geliştirmek ve tasarladığımız mantıksal adımları görselleştirmek için Flowgorithm yazılımını kullanacağız. Bu program sayesinde yazdığımız akış şemalarını adım adım çalıştırabilir, değişkenlerin değer değişimlerini anlık olarak izleyebilir ve algoritmalarımızı kod yazmadan önce test edebiliriz.],
  gorunen: "flowgorithm.org",
)

#link-box(
  url: flowgorithmYoutubeEgitim,
  title: "Flowgorithm Youtube Eğitimi",
  desc: [Derste işlediğimiz konuları pekiştirmek ve kendi hızınızda pratik yapabilmeniz için Atilla Çetin tarafından hazırlanan Flowgorithm ile Algoritma ve Akış Diyagramları video serisinden yararlanabilirsiniz. Temel kavramlardan uygulamalı örneklere kadar uzanan bu oynatma listesine sağdaki karekodu okutarak veya bağlantıya tıklayarak ulaşabilirsiniz.],
  gorunen: "kisa.link/bHGEg",
)

#link-box(
  url: thonny,
  title: "Thonny IDE",
  desc: [Akış şemalarından kodlamaya geçerken, Python öğrenimi için özel olarak tasarlanmış Thonny IDE'yi kullanacağız. Sade arayüzü ve adım adım kod takibi sunan hata ayıklama (debug) özellikleriyle başlangıç seviyesine son derece uygundur. Dahili Python desteği sayesinde harici bir kurulum gerektirmez; yalnızca Thonny'yi kurarak kodlarınızı çalıştırabilirsiniz.],
  gorunen: "thonny.org",
)

==== Değişkenler ve Veri Tipleri
#not_block(title: "Değişken Nedir?")[
  Programın çalışması sırasında kullanıcıdan alınan, hesaplanan veya geçici olarak hafızada (RAM) tutulması gereken verileri saklayan isimlendirilmiş bellek alanlarıdır.
]

Flowgorithm üzerinde bir değişkeni kullanmadan önce mutlaka *Tanımlama (Declare)* adımıyla bilgisayara tanıtmak gerekir. Aynı türdeki birden fazla değişken aralarına virgül konularak tek seferde tanımlanabilir (Örn: `sistemYil, dogumYil, yas`).

===== Temel Veri Tipleri
Flowgorithm içerisinde en sık kullanılan 4 temel veri tipi bulunur:

#icerik-tablo(
  sutunlar: (2.5cm, 2.75cm, 3.75cm, 1fr),
  sutun_basliklari: (
    [Veri Tipi],
    [Türü],
    [Örnek Değerler],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, left + horizon),
  hucre_bosluk: 4pt,
  [*Tamsayı* \ (Integer)], [Tam Sayı], [`15`, `0`, `-8`, `2026`], text(size:8pt)[Küsüratsız, negatif veya pozitif tam sayı değerlerini tutar. Yaş, adet, sayaç gibi veriler için kullanılır.],
  [*Reel* \ (Real / Float)], [Ondalıklı Sayı], [`3.14`, `18.5`, `-0.75`], text(size:8pt)[Kesirli veya ondalıklı sayıları tutar. Ortalama, boy, sıcaklık veya fiyat gibi hassas hesaplamalarda tercih edilir.],
  [*String*], [Metinsel Veri], [`"Ahmet"`, `"1234"`, `"A"`], text(size:8pt)[Çift tırnak içinde yazılan her türlü yazı, harf, sembol ve rakamı saklar. *Matematiksel işlemlere girmez.*],
  [*Boolean*], [Mantıksal], [`true(1)`, `false(0)`], text(size:8pt)[Yalnızca iki değerden birini alabilir: *Doğru (true(1))* ya da *Yanlış (false(0))*. Karar ve döngü kontrollerinde kullanılır.],
)

===== Değişken İsimlendirme Kuralları
Değişken tanımlarken programların hata vermemesi ve kodun düzenli olması için belirli kurallara uymak şarttır.

*Türkçe Karakter Kullanımı*

Kodlama dillerinin ve yazılım araçlarının küresel standardı gereği, değişken isimlendirirken\ * Türkçe'ye özgü harfleri kullanmaktan kesinlikle kaçınınız!*.\
Aşağıdaki tabloda büyük ve küçük Türkçe karakterlerin yerine İngilizce alfabe karşılıkları tercih edilmelidir:

*Camel Case (Deve Notasyonu) Kuralı*

Değişken adları tanımlanırken kelimeler arasında *boşluk bırakılamaz*. Birden fazla kelimeden oluşan değişkenleri okunaklı kılmak için dünya çapında standart olan *camelCase* yöntemi kullanılır.\
*Kural:* İlk kelimenin tüm harfleri küçük başlar. Sonraki her kelimenin ilk harfi büyük yazılır (kelimelerin ortasındaki hörgüç görünümü gibi).

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 8pt,
  align: top,
  icerik-tablo(
    sutunlar: (1fr, 1fr, 1fr),
    sutun_basliklari: (
      [Türkçe\ Karakter],
      [Doğru\ Kullanım],
      [İngilizce\ Karakter],
    ),
    sutun_baslik_hizalama: center + horizon,
    icerik_hizalama: (center + horizon, center + horizon, center + horizon),
    boyut: 9pt,
    hucre_bosluk: 4pt,
    [*ç / Ç*], [#sym.arrow.r], [*c / C*],
    [*ğ / Ğ*], [#sym.arrow.r], [*g / G*],
  ),
  icerik-tablo(
    sutunlar: (1fr, 1fr, 1fr),
    sutun_basliklari: (
      [Türkçe\ Karakter],
      [Doğru\ Kullanım],
      [İngilizce\ Karakter],
    ),
    sutun_baslik_hizalama: center + horizon,
    icerik_hizalama: (center + horizon, center + horizon, center + horizon),
    boyut: 9pt,
    hucre_bosluk: 4pt,
    [*ı / İ*], [#sym.arrow.r], [*i / I*],
    [*ö / Ö*], [#sym.arrow.r], [*o / O*],
  ),
  icerik-tablo(
    sutunlar: (1fr, 1fr, 1fr),
    sutun_basliklari: (
      [Türkçe\ Karakter],
      [Doğru\ Kullanım],
      [İngilizce\ Karakter],
    ),
    sutun_baslik_hizalama: center + horizon,
    icerik_hizalama: (center + horizon, center + horizon, center + horizon),
    boyut: 9pt,
    hucre_bosluk: 4pt,
    [*ş / Ş*], [#sym.arrow.r], [*s / S*],
    [*ü / Ü*], [#sym.arrow.r], [*u / U*],
  ),
)

#icerik-tablo(
  sutunlar: (4cm, 4cm, 1fr),
  sutun_basliklari: (
    [Yanlış Biçim],
    [camelCase],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, left + horizon),
  hucre_bosluk: 5pt,
  [#text(fill: red)[`sistem yil`]], [#text(fill: green.darken(30%), weight: "extrabold")[`sistemYil`]], [Boşluk yerine birleşik yazılır],
  [#text(fill: red)[`dogumyil`]], [#text(fill: green.darken(30%), weight: "extrabold")[`dogumYil`]], [İkinci kelimenin baş harfi büyük],
  [#text(fill: red)[`ogrencinotortalamasi`]], [#text(fill: green.darken(30%), weight: "extrabold")[`ogrenciNotOrtalamasi`]], [Okunabilirlik artırılır],
)

=== Akış Şeması (Flowchart) Sembolleri ve Görsel Modelleme
*Akış şeması(flowchat)*, bir algoritmanın adımlarını semboller ve oklarla gösteren görsel bir modeldir. Programın çalışma mantığını kolayca anlamayı ve kodlama öncesinde olası hataları fark etmeyi sağlar.

*Tablo 1.2:* Temel Akış Şeması Sembolleri, İşlevleri ve Günlük Hayat Karşılıkları.
#let kucuk-sembol(s) = scale(65%, reflow: true)[#s]
#icerik-tablo(
  sutunlar: (2.2cm, 3.2cm, 1fr, 1fr),
  sutun_basliklari: (
    [Sembol],
    [Adı],
    [İşlevi],
    [Günlük Hayat Karşılığı],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, left + horizon, left + horizon),
  hucre_bosluk: 6pt,
  boyut: 9pt,
  [#kucuk-sembol(terminal-sembolu)], [Oval \ (Terminal)], [Algoritmanın başlangıcını ve bitişini temsil eder.], [Bir işe başlama veya sonlandırma anıdır.],
  [#kucuk-sembol(giris-cikis-sembolu)], [Paralelkenar\ (Giriş / Çıkış)], [[Kullanıcıdan veri alınacağını veya ekrana bilgi yazdırılacağını belirtir.]], [Soru sormak veya cevap vermek içindir.],
  [#kucuk-sembol(islem-sembolu)], [Dikdörtgen\ (İşlem)], [[Matematiksel hesaplamalar ve değişken atamaları için kullanılır.]], [Bir eylemi gerçekleştirmek içindir.],
  [#kucuk-sembol(karar-sembolu)], [Eşkenar Dörtgen \(Karar)], [Bir koşulun kontrol edildiği noktadır. Sonuca göre akış Evet veya Hayır yönünde ilerler.], [Yol ayrımında karar vermek içindir.],
  [#kucuk-sembol(akis-sembolu)], [Oklar\ (Akış Yönü)], [Adımlar arasındaki ilerleme yönünü gösterir.], [İzlenecek yolu gösteren oklardır.],
)


#block(breakable: true)[
  #grid(
    columns: (1fr,1fr),
    gutter: 20pt,
    align: (top,top),
    [

==== Örnek 1: İki Sayının Toplamını Bulma
Kullanıcı tarafından girilen iki sayının toplamını bulan örneğin akış şemasını (flowchart) çiziniz.\
Birinci ve ikinci sayı ve toplam için sırasıyla *s1*, *s2*, *toplam* değişkenleri kullanılacak.

*Akış Şeması(Flowchart)*
#align(center)[
  #diagram(
    spacing: (0pt, 10pt),
    edge-stroke: 1pt,
    mark-scale: 60%,

    baslangic((0, 0), [Ana]),
    islem((0, 1), [Tamsayı s1, s2, toplam]),
    cikti((0, 2), [Çıktı "Birinci Sayıyı Giriniz: "], width: 140pt),
    girdi((0, 3), [Giriş s1]),
    cikti((0, 4), [Çıktı "İkinci Sayıyı Giriniz: "], width: 140pt),
    girdi((0, 5), [Giriş s2]),
    islem((0, 6), [toplam = s1+s2]),
    cikti((0, 7), [Çıktı "İşleminizin Sonucu: "&toplam], width: 180pt),
    baslangic((0, 8), [Son]),

    // Oklar
    ..range(8).map(i => edge((0, i), (0, i + 1), "-|>")),
  )
]
    ],
    [
      ==== Örnek 2: İki Sayının Ortalamasını Bulma
Kullanıcı tarafından girilen iki sayının ortalamasını bulan örneğin akış şemasını(flowchat) çiziniz.\
Birinci ve ikinci sayı ve ortalama için sırasıyla *s1*, *s2*, *ortalama* değişkenleri kullanılacak.\
      
Ortalama hesabı: 
#text(size: 12pt, weight: "semibold")[
  `ortalama = (s1 + s2) / 2`
]

*Akış Şeması(Flowchart)*
#text(8pt)[
#align(center)[
  #diagram(
    spacing: (0pt, 6.5pt),
    edge-stroke: 1pt,
    mark-scale: 60%,

    baslangic((0, 0), [Ana]),
    islem((0, 1), [Tamsayı s1, s2]),
    islem((0, 2), [Reel ortalama]),
    cikti((0, 3), [Çıktı "Birinci Sayıyı Giriniz: "], width: 120pt),
    girdi((0, 4), [Giriş s1]),
    cikti((0, 5), [Çıktı "İkinci Sayıyı Giriniz: "], width: 120pt),
    girdi((0, 6), [Giriş s2]),
    islem((0, 7), [ortalama = (s1+s2) / 2]),
    cikti((0, 8), [Çıktı "İşleminizin Sonucu: "&ortalama], width: 150pt),
    baslangic((0, 9), [Son]),
    // Oklar
    ..range(9).map(i => edge((0, i), (0, i + 1), "-|>")),
  )
]

]
    ]
  )
]

==== Uygulama Soruları
+ Yaş Hesaplama: Kullanıcıdan doğum yılını ve mevcut yılı alıp yaşını hesaplayan ve ekrana yazdıran akış şemasını çiziniz.
+ Kare Alan ve Çevre: Bir kenar uzunluğu kullanıcıdan girilen karenin alanını ve çevresini hesaplayıp ekrana yazdıran akış şemasını çiziniz.
+ KDV Hesaplama: Fiyatı girilen bir ürünün %20 KDV tutarını ve KDV dahil toplam satış fiyatını hesaplayıp ekrana yazdıran akış şemasını çiziniz.
+ Birim Dönüşümü (Sıcaklık): Kullanıcıdan Celsius cinsinden sıcaklık değerini alıp Fahrenheit değerine çeviren (F = C \*1.8 + 32) ve sonucu gösteren akış şemasını çiziniz.
+ Taksi Ücreti Hesaplama: Taksimetre açılış ücreti 30 TL, kilometre başına ücret 20 TL olan bir şehirde; gidilen kilometre bilgisini kullanıcıdan alıp ödenecek toplam tutarı hesaplayıp yazdıran akış şemasını çiziniz.


==== Uygulama Soruları Cevapları

*1. Yaş Hesaplama:* Kullanıcıdan doğum yılını ve mevcut yılı alıp yaşını hesaplayan ve ekrana yazdıran akış şemasını çiziniz.
#align(center)[
  #diagram(
    spacing: (0pt, 16pt),
    edge-stroke: 1pt,
    mark-scale: 75%,

    // Düğümler
    baslangic((0, 0), [Ana]),
    islem((0, 1), [Tamsayı gunumuzYili, dogumYili, yas], width: 190pt),
    cikti((0, 2), [Çıktı "Günümüz Yılını Girin: "], width: 160pt),
    girdi((0, 3), [Giriş gunumuzYili], width: 120pt),
    cikti((0, 4), [Çıktı "Doğum Yılını Girin: "], width: 160pt),
    girdi((0, 5), [Giriş dogumYili], width: 110pt),
    islem((0, 6), [yas = gunumuzYili - dogumYili], width: 170pt),
    cikti((0, 7), [Çıktı "Yaş :" & yas], width: 120pt),
    baslangic((0, 8), [Son]),

    // Bağlantı Okları
    ..range(8).map(i => edge((0, i), (0, i + 1), "-|>")),
  )
]

*2. Kare Alan ve Çevre:* Bir kenar uzunluğu kullanıcıdan girilen karenin alanını ve çevresini hesaplayıp ekrana yazdıran akış şemasını çiziniz.
#align(center)[
  #diagram(
    spacing: (0pt, 16pt),
    edge-stroke: 1pt,
    mark-scale: 75%,

    baslangic((0, 0), [Ana]),
    islem((0, 1), [Reel kenar, alan, cevre], width: 150pt),
    cikti((0, 2), [Çıktı "Karenin Bir Kenar Uzunluğunu Girin: "], width: 220pt),
    girdi((0, 3), [Giriş kenar], width: 90pt),
    islem((0, 4), [alan = kenar \* kenar], width: 130pt),
    islem((0, 5), [cevre = kenar \* 4], width: 120pt),
    cikti((0, 6), [Çıktı "Karenin Alanı: " & alan], width: 160pt),
    cikti((0, 7), [Çıktı "Karenin Çevresi: " & cevre], width: 160pt),
    baslangic((0, 8), [Son]),

    ..range(8).map(i => edge((0, i), (0, i + 1), "-|>")),
  )
]

#pagebreak()
*3. KDV Hesaplama:* Fiyatı girilen bir ürünün %20 KDV tutarını ve KDV dahil toplam satış fiyatını hesaplayıp ekrana yazdıran akış şemasını çiziniz.
#align(center)[
  #diagram(
    spacing: (0pt, 16pt),
    edge-stroke: 1pt,
    mark-scale: 75%,

    baslangic((0, 0), [Ana]),
    islem((0, 1), [Reel urunFiyat, kdvOran, kdvTutar, toplam], width: 220pt),
    islem((0, 2), [kdvOran = 0.20], width: 110pt),
    cikti((0, 3), [Çıktı "Ürün Fiyatını Giriniz: "], width: 160pt),
    girdi((0, 4), [Giriş urunFiyat], width: 100pt),
    islem((0, 5), [kdvTutar = urunFiyat \* kdvOran], width: 180pt),
    cikti((0, 6), [Çıktı "Ürün Kdv Tutar: " & kdvTutar], width: 170pt),
    islem((0, 7), [toplam = urunFiyat + kdvTutar], width: 180pt),
    cikti((0, 8), [Çıktı "Ürün Toplam Fiyat: " & toplam], width: 180pt),
    baslangic((0, 9), [Son]),

    ..range(9).map(i => edge((0, i), (0, i + 1), "-|>")),
  )
]

*4. Birim Dönüşümü (Sıcaklık):* Kullanıcıdan Celsius cinsinden sıcaklık değerini alıp Fahrenheit değerine çeviren ($F = C times 1.8 + 32$) ve sonucu gösteren akış şemasını çiziniz.
#align(center)[
  #diagram(
    spacing: (0pt, 16pt),
    edge-stroke: 1pt,
    mark-scale: 75%,

    baslangic((0, 0), [Ana]),
    islem((0, 1), [Reel c, f], width: 90pt),
    cikti((0, 2), [Çıktı "Celsius :"], width: 110pt),
    girdi((0, 3), [Giriş c], width: 80pt),
    islem((0, 4), [f = c \* 1.8 + 32], width: 130pt),
    cikti((0, 5), [Çıktı "Fahrenheit :" & f], width: 140pt),
    baslangic((0, 6), [Son]),

    ..range(6).map(i => edge((0, i), (0, i + 1), "-|>")),
  )
]

#pagebreak()
*5. Taksi Ücreti Hesaplama:* Taksimetre açılış ücreti 30 TL, kilometre başına ücret 20 TL olan bir şehirde; gidilen kilometre bilgisini kullanıcıdan alıp ödenecek toplam tutarı hesaplayıp yazdıran akış şemasını çiziniz.
#align(center)[
  #diagram(
    spacing: (0pt, 16pt),
    edge-stroke: 1pt,
    mark-scale: 75%,

    baslangic((0, 0), [Ana]),
    islem((0, 1), [Reel taksiMetreAcilisTutar, kilometreBasiTutar, \ kilometreYol, odenecekTutar], width: 230pt),
    islem((0, 2), [taksiMetreAcilisTutar = 30], width: 140pt),
    islem((0, 3), [kilometreBasiTutar = 20], width: 130pt),
    cikti((0, 4), [Çıktı "Gidilen Kilometre :"], width: 140pt),
    girdi((0, 5), [Giriş kilometreYol], width: 110pt),
    islem((0, 6), [odenecekTutar = taksimetreAcilisTutar + \ kilometreYol \* kilometreBasiTutar], width: 220pt),
    cikti((0, 7), [Çıktı "Ödenecek Tutar :" & odenecekTutar], width: 170pt),
    baslangic((0, 8), [Son]),

    ..range(8).map(i => edge((0, i), (0, i + 1), "-|>")),
  )
]


=== Karar Yapıları
Karar yapıları, programın bir koşulu kontrol ederek hangi adımı izleyeceğini belirler. Akış şemasında eşkenar dörtgen ile gösterilir. Koşul doğruysa bir yola, yanlışsa başka bir yola devam edilir. Altta ki şemada görüldüğü gibi eğer işlemi ile yapılan kontrolün sonunda kod doğru ya da yanlış ihtimale doğru hareket edecektir.

#align(center)[
  #diagram(
    spacing: (8pt, 20pt),
    edge-stroke: 1pt,
    mark-scale: 90%,

    // Düğümler (sütun 0: Yanlış, sütun 1: orta, sütun 2: Doğru)
    
    cikti((1, 1), [Karardan önce ki kodlar...], width: 140pt),
    karar((1, 2), [Eğer], height: 30pt, width: 80pt),
    girdi((0, 3), text(size: 9pt)[Koşul işlemi sonucu *YANLIŞ* olursa çalışacak kodlar...], width: 150pt),
    girdi((2, 3), text(size: 9pt)[Koşul işlemi sonucu *DOĞRU* olursa çalışacak kodlar...], width: 150pt),
    birlesim((1, 4)),
    girdi((1, 5), [Programın devam eden kodları...], width: 180pt),
    

    // Oklar
    // edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (0, 2), (0, 3), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((1, 2), (2, 2), (2, 3), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((0, 3), (0, 4), (1, 4), "-|>"),
    edge((2, 3), (2, 4), (1, 4), "-|>"),
    edge((1, 4), (1, 5), "-|>"),
    // edge((1, 5), (1, 6), "-|>"),
  )
]

==== Örnek 3 Sıcaklık Kontrolü

Ortam sıcaklığı (*SICAKLIK*) 20 derecenin altına düştüğünde kombiyi çalıştıran, 20 derecenin üzerine çıktığında ise kombiyi durduran bir termostat programının akış şemasını hazırlayın.

*Sözde Kod*
1. Adım: BAŞLA
2. Adım: Sıcaklık değeri oku *SICAKLIK*
3. Adım: *EĞER SICAKLIK < 20*
          \ *EVET* ise "Kombi Çalıştır"
          \ *HAYIR* ise "Kombi Durdu"    
4. Adım: BİTİR

*Akış Şeması(Flowchart)*
#align(center)[
  #diagram(
    spacing: (10pt, 16pt),
    edge-stroke: 1pt,
    mark-scale: 60%,

    // Düğümler (Sütun 0: Yanlış, Sütun 1: Orta Omurga, Sütun 2: Doğru)
    // baslangic((1, 0), [Ana]),
    islem((1, 1), [Reel SICAKLIK], width: 110pt),
    cikti((1, 2), [Çıktı "Sıcaklık Değerini Giriniz: "], width: 160pt),
    girdi((1, 3), [Giriş SICAKLIK], width: 110pt),
    karar((1, 4), [SICAKLIK < 20], width: 115pt, height: 30pt),
    cikti((0, 5), [Çıktı "Kombi DURDUR!"], width: 135pt),
    cikti((2, 5), [Çıktı "Kombi Çalıştır"], width: 130pt),
    birlesim((1, 6)),
    // baslangic((1, 7), [Son]),

    // Orta omurga iniş okları
    // edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (1, 3), "-|>"),
    edge((1, 3), (1, 4), "-|>"),

    // Karar dalları (Görselde: Sol -> Yanlış, Sağ -> Doğru)
    edge((1, 4), (0, 4), (0, 5), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((1, 4), (2, 4), (2, 5), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),

    // Birleşme noktası ve bitiş
    edge((0, 5), (0, 6), (1, 6), "-|>"),
    edge((2, 5), (2, 6), (1, 6), "-|>"),
    // edge((1, 6), (1, 7), "-|>"),
  )
]

==== Örnek 4 Hatalı Giriş Kontrolü Algoritması
Kullanıcının önceden belirlediği bir şifre ile sisteme girişini kontrol eden programının akış şemasını hazırlayın. Sistem şifresi için *sistemKey*, kullanıcı şifresi için *kullaniciKey* kullanılacak.

*Sözde Kod*
1. Adım: BAŞLA
2. Adım: *sistemKey = 1234*
3. Adım: kullanıcıdan (*kullaniciKey*) değerini al
4. Adım: *EĞER sistemKey == kullaniciKey*
          \ *EVET* ise "Sisteme Girer"
          \ *HAYIR* ise "Sisteme Giremez!"    
5. Adım: BİTİR

*Akış Şeması(Flowchart)*
#align(center)[
  #diagram(
    spacing: (40pt, 32pt),
    edge-stroke: 1pt,
    mark-scale: 90%,

    // Düğümler (sütun 0: Yanlış, sütun 1: orta, sütun 2: Doğru)
    // baslangic((1, 0), [Ana]),
    islem((1, 1), [String sistemKey, kullaniciKey]),
    islem((1, 2), [sistemKey = "1234"]),
    cikti((1, 3), [Çıktı "Şifrenizi Giriniz: "]),
    girdi((1, 4), [Giriş kullaniciKey]),
    karar((1, 5), [sistemKey == kullaniciKey], width:135pt),
    cikti((0, 6), [Çıktı "Sisteme GİREMEZ!"]),
    cikti((2, 6), [Çıktı "Sisteme Girer"]),
    birlesim((1, 7)),
    // baslangic((1, 8), [Son]),

    // Oklar
    // edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (1, 3), "-|>"),
    edge((1, 3), (1, 4), "-|>"),
    edge((1, 4), (1, 5), "-|>"),
    edge((1, 5), (0, 5), (0, 6), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((1, 5), (2, 5), (2, 6), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((0, 6), (0, 7), (1, 7), "-|>"),
    edge((2, 6), (2, 7), (1, 7), "-|>"),
    // edge((1, 7), (1, 8), "-|>"),
  )
]

#pagebreak()
==== Örnek 5: Yaş Kontrolü ve Ehliyet Alabilme
Kullanıcıdan o günün yılını (*sistemYil*) ve kullanıcıdan doğum yılını (*dogumYil*) alarak kullanıcının 18 yaşından büyük olması durumunda "*Ehliyet Alır!*" küçük olması durumunda "*Ehliyet Almaz!*" yazısını ekrana yazdıran programın sözde kodunu ve elle çalışma tablosunu hazırlayınız.

*Sözde Kod*
2. Adım: Sistem Tarihi (*sistemYil*) değerini oku.
3. Adım: Kullanıcının Doğum Yılı (*dogumYil*) değerini oku.
4. Adım: *yas = sistemYil - dogumYil* işlemini yap.
5. Adım:  *Eğer yas >= 18* 
 \ *EVET* ise "*Ehliyet Alır!*" mesajını yazdır.   
  \ *HAYIR* ise "*Ehliyet Almaz!*" mesajını yazdır.

*Akış Şeması(Flowchart)*
#align(center)[
  #diagram(
    spacing: (20pt, 26pt),
    edge-stroke: 1pt,
    mark-scale: 90%,

    // Düğümler (sütun 0: Yanlış, sütun 1: orta, sütun 2: Doğru)
    baslangic((1, 0), [Ana]),
    islem((1, 1), [Tamsayı sistemYil, dogumYil, yas],width:180pt),
    cikti((1, 2), [Çıktı "Şu an ki yılı girin: "], width: 140pt),
    girdi((1, 3), [Giriş sistemYil]),
    cikti((1, 4), [Çıktı "Doğum yılınızı girin: "], width:140pt),
    girdi((1, 5), [Giriş dogumYil]),
    islem((1, 6), [yas = sistemYil-dogumYil], width:140pt),
    cikti((1, 7), [Çıktı "Yaş :"&yas]),
    karar((1, 8), [yas >= 18], width:90pt),
    cikti((0, 9), [Çıktı "Ehliyet ALMAZ!"]),
    cikti((2, 9), [Çıktı "Ehliyet Alır"]),
    birlesim((1, 10)),
    baslangic((1, 11), [Son]),

    // Oklar: Ana'dan karar kutusuna kadar düz aşağı
    ..range(8).map(i => edge((1, i), (1, i + 1), "-|>")),

    // Karar dalları
    edge((1, 8), (0, 8), (0, 9), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((1, 8), (2, 8), (2, 9), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),

    // Birleşim ve son
    edge((0, 9), (0, 10), (1, 10), "-|>"),
    edge((2, 9), (2, 10), (1, 10), "-|>"),
    edge((1, 10), (1, 11), "-|>"),
  )
]

#pagebreak()
==== Karar Yapıları Uygulama Soruları
+ Akıllı Bahçe Sulama Sistemi (Sensör ve Eşik Değeri Mantığı): Bir seradaki toprak nem oranı sensöründen gelen değer *nem* değişkeninde tutulmaktadır.
  - Nem oranı 30'un altına düştüğünde sulama vanasını açan (*"Sulama Başlatıldı"*),
  - 30 veya üzerinde olduğunda ise sulama vanasını kapatan (*"Sulama Durduruldu"*) programın akış şemasını çiziniz.

+ Bakiye ve Ödeme Kontrolü (İki Değişkeni Karşılaştırma): Bir online alışveriş sisteminde kullanıcının mevcut hesap bakiyesi *bakiye*, satın almak istediği sepet tutarı ise *sepet* değişkenidir.
  - Eğer *bakiye* değeri *sepet* tutarına eşit veya büyükse ekrana *"Ödeme Başarılı"* yazdıran ve kalan yeni bakiyeyi ekranda gösteren,
  - Yetersiz ise ekrana *"Yetersiz Bakiye"* uyarısı veren programın akış şemasını çiziniz.

+ Bir öğrencinin vize ve final notunu kullanıcıdan alarak, öğrencinin not ortalamasını hesaplayan programın akış şemasını çizin.
  - Ortalama formülü: ortalama = (vize * 0.4) + (final * 0.6)
  - Eğer ortalama değeri 50 veya üzerinde ise ekrana *"Geçti"*, 50'nin altında ise *"Kaldı"* yazdırılacak

+ Web sitesi kargo ücreti hesaplama;
  - Sipariş tutarı 500 TL veya üzerinde ise kargo ücretsizdir
  - Sipariş tutarı 500 TL'nin altında ise 50 TL kargo ücreti eklenmektedir. 
  Kullanıcıya son ödenecek toplam tutarı ekrana yazdıran programın akış şemasını hazırlayınız.

+ Kullanıcıdan bir tamsayı (*sayi*) girmesini isteyen, girilen sayının 0'dan büyük olması durumunda ekrana *"Pozitif Sayı"*, 0'dan küçük olması durumunda *"Negatif Sayı"* yazdıran programın akış şemasını hazırlayın.

==== Karar Yapıları Uygulama Soruları Cevapları

*1. Akıllı Bahçe Sulama Sistemi (Sensör ve Eşik Değeri Mantığı):* Bir seradaki toprak nem oranı sensöründen gelen değer *nem* değişkeninde tutulmaktadır.
- Nem oranı 30'un altına düştüğünde sulama vanasını açan (*"Sulama Başlatıldı"*),
- 30 veya üzerinde olduğunda ise sulama vanasını kapatan (*"Sulama Durduruldu"*) programın akış şemasını çiziniz.
#align(center)[
  #diagram(
    spacing: (1pt, 24pt),
    edge-stroke: 1pt,
    mark-scale: 85%,

    baslangic((1, 0), [Ana]),
    islem((1, 1), [Reel nem], width: 80pt),
    cikti((1, 2), [Çıktı "Sıcaklık Değerini Giriniz: "], width: 160pt),
    girdi((1, 3), [Giriş nem], width: 80pt),
    karar((1, 4), [nem > 30], width: 90pt),
    cikti((0, 5), [Çıktı "Sulama Başlatıldı"], width: 130pt),
    cikti((2, 5), [Çıktı "Sulama Durduruldu!"], width: 140pt),
    birlesim((1, 6)),
    baslangic((1, 7), [Son]),

    edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (1, 3), "-|>"),
    edge((1, 3), (1, 4), "-|>"),
    edge((1, 4), (0, 4), (0, 5), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((1, 4), (2, 4), (2, 5), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((0, 5), (0, 6), (1, 6), "-|>"),
    edge((2, 5), (2, 6), (1, 6), "-|>"),
    edge((1, 6), (1, 7), "-|>"),
  )
]

#pagebreak()
*2. Bakiye ve Ödeme Kontrolü (İki Değişkeni Karşılaştırma):* Bir online alışveriş sisteminde kullanıcının mevcut hesap bakiyesi *bakiye*, satın almak istediği sepet tutarı ise *sepet* değişkenidir.
- Eğer *bakiye* değeri *sepet* tutarına eşit veya büyükse ekrana *"Ödeme Başarılı"* yazdıran ve kalan yeni bakiyeyi ekranda gösteren,
- Yetersiz ise ekrana *"Yetersiz Bakiye"* uyarısı veren programın akış şemasını çiziniz.
#align(center)[
  #diagram(
    spacing: (15pt, 18pt),
    edge-stroke: 1pt,
    mark-scale: 75%,

    baslangic((1, 0), [Ana]),
    islem((1, 1), [Reel bakiye, sepet, kalanBakiye], width: 170pt),
    islem((1, 2), [kalanBakiye = 0], width: 100pt),
    cikti((1, 3), [Çıktı "Bakiye Değerini Girin: "], width: 150pt),
    girdi((1, 4), [Giriş bakiye], width: 90pt),
    cikti((1, 5), [Çıktı "Sepet Tutarını Girin: "], width: 150pt),
    girdi((1, 6), [Giriş sepet], width: 90pt),
    karar((1, 7), [bakiye >= sepet], width: 110pt),

    // Yanlış kolu (Sol)
    cikti((0, 8), [Çıktı "Yetersiz Bakiye"], width: 80pt),

    // Doğru kolu (Sağ)
    islem((2, 8), [kalanBakiye = bakiye - sepet], width: 155pt),
    cikti((2, 9), [Çıktı "Ödeme Başarılı. Kalan Bakiye :" & kalanBakiye], width: 150pt),

    birlesim((1, 10)),
    baslangic((1, 11), [Son]),

    edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (1, 3), "-|>"),
    edge((1, 3), (1, 4), "-|>"),
    edge((1, 4), (1, 5), "-|>"),
    edge((1, 5), (1, 6), "-|>"),
    edge((1, 6), (1, 7), "-|>"),

    edge((1, 7), (0, 7), (0, 8), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((0, 8), (0, 10), (1, 10), "-|>"),

    edge((1, 7), (2, 7), (2, 8), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((2, 8), (2, 9), "-|>"),
    edge((2, 9), (2, 10), (1, 10), "-|>"),

    edge((1, 10), (1, 11), "-|>"),
  )
]

#pagebreak()
*3. Vize ve Final Notu ile Ortalama Hesaplama:* Bir öğrencinin vize ve final notunu kullanıcıdan alarak, öğrencinin not ortalamasını hesaplayan programın akış şemasını çiziniz.
- Ortalama formülü: `ortalama = (vize * 0.4) + (final * 0.6)`
- Eğer ortalama değeri 50 veya üzerinde ise ekrana *"Geçti"*, 50'nin altında ise *"Kaldı"* yazdırılacaktır.
#align(center)[
  #diagram(
    spacing: (1pt, 22pt),
    edge-stroke: 1pt,
    mark-scale: 85%,

    baslangic((1, 0), [Ana]),
    islem((1, 1), [Reel vize, final, ortalama], width: 150pt),
    cikti((1, 2), [Çıktı "Vize Notunu Girin: "], width: 140pt),
    girdi((1, 3), [Giriş vize], width: 85pt),
    cikti((1, 4), [Çıktı "Final Notunu Girin :"], width: 140pt),
    girdi((1, 5), [Giriş final], width: 85pt),
    islem((1, 6), [ortalama = vize \* 0.4 + final \* 0.6], width: 160pt),
    karar((1, 7), [ortalama >= 50], width: 110pt),
    cikti((0, 8), [Çıktı "Kaldınız! Ortalamanız: " & ortalama], width: 150pt),
    cikti((2, 8), [Çıktı "Geçtiniz Tebrikler! Ortalamanız: " & ortalama], width: 150pt),
    birlesim((1, 9)),
    baslangic((1, 10), [Son]),

    edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (1, 3), "-|>"),
    edge((1, 3), (1, 4), "-|>"),
    edge((1, 4), (1, 5), "-|>"),
    edge((1, 5), (1, 6), "-|>"),
    edge((1, 6), (1, 7), "-|>"),
    edge((1, 7), (0, 7), (0, 8), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((1, 7), (2, 7), (2, 8), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((0, 8), (0, 9), (1, 9), "-|>"),
    edge((2, 8), (2, 9), (1, 9), "-|>"),
    edge((1, 9), (1, 10), "-|>"),
  )
]

#pagebreak()
*4. Web Sitesi Kargo Ücreti Hesaplama:*
- Sipariş tutarı 500 TL veya üzerinde ise kargo ücretsizdir.
- Sipariş tutarı 500 TL'nin altında ise 50 TL kargo ücreti eklenmektedir.
Kullanıcıya son ödenecek toplam tutarı ekrana yazdıran programın akış şemasını hazırlayınız.
#align(center)[
  #diagram(
    spacing: (40pt, 22pt),
    edge-stroke: 1pt,
    mark-scale: 85%,

    baslangic((1, 0), [Ana]),
    islem((1, 1), [Reel siparisTutar, kargoTutar, toplam], width: 195pt),
    cikti((1, 2), [Çıktı "Sipariş Tutarınızı Giriniz: "], width: 165pt),
    girdi((1, 3), [Giriş siparisTutar], width: 115pt),
    islem((1, 4), [kargoTutar = 50], width: 105pt),
    karar((1, 5), [siparisTutar >= 500], width: 130pt),
    islem((2, 6), [kargoTutar = 0], width: 100pt),
    birlesim((1, 7)),
    islem((1, 8), [toplam = siparisTutar + kargoTutar], width: 185pt),
    cikti((1, 9), [Çıktı "Sipariş Bedeli: " & toplam], width: 155pt),
    baslangic((1, 10), [Son]),

    edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (1, 3), "-|>"),
    edge((1, 3), (1, 4), "-|>"),
    edge((1, 4), (1, 5), "-|>"),
    edge((1, 5), (0, 5), (0, 7), (1, 7), "-|>", label: [Yanlış], label-pos: 0.25, label-side: right),
    edge((1, 5), (2, 5), (2, 6), "-|>", label: [Doğru], label-pos: 0.25, label-side: left),
    edge((2, 6), (2, 7), (1, 7), "-|>"),
    edge((1, 7), (1, 8), "-|>"),
    edge((1, 8), (1, 9), "-|>"),
    edge((1, 9), (1, 10), "-|>"),
  )
]

#pagebreak()
*5. Pozitif ve Negatif Sayı Kontrolü:* Kullanıcıdan bir tamsayı (*sayi*) girmesini isteyen, girilen sayının 0'dan büyük olması durumunda ekrana *"Pozitif Sayı"*, 0'dan küçük olması durumunda *"Negatif Sayı"* yazdıran programın akış şemasını hazırlayınız.
#align(center)[
  #diagram(
    spacing: (1pt, 22pt),
    edge-stroke: 1pt,
    mark-scale: 85%,

    // baslangic((1, 0), [Ana]),
    islem((1, 1), [Tamsayı sayi], width: 90pt),
    cikti((1, 2), [Çıktı "Bir Tamsayı Giriniz"], width: 140pt),
    girdi((1, 3), [Giriş sayi], width: 85pt),
    karar((1, 4), [sayi == 0], width: 90pt),

    // sayi == 0 Doğru
    cikti((2, 5), [Çıktı sayi & " Sayısı Girildi!"], width: 140pt),

    // sayi == 0 Yanlış -> İç Karar
    karar((0, 5), [sayi > 0], width: 85pt),
    cikti((-1, 6), [Çıktı sayi & " Sayısı Negatif Bir Sayıdır"], width: 150pt),
    cikti((1, 6), [Çıktı sayi & " Sayısı Pozitif Bir Sayıdır"], width: 150pt),
    birlesim((0, 7)),

    birlesim((1, 8)),
    // baslangic((1, 9), [Son]),

    // edge((1, 0), (1, 1), "-|>"),
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (1, 3), "-|>"),
    edge((1, 3), (1, 4), "-|>"),

    // Dış Karar
    edge((1, 4), (2, 4), (2, 5), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((2, 5), (2, 8), (1, 8), "-|>"),

    edge((1, 4), (0, 4), (0, 5), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),

    // İç Karar
    edge((0, 5), (-1, 5), (-1, 6), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((0, 5), (1, 5), (1, 6), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((-1, 6), (-1, 7), (0, 7), "-|>"),
    edge((1, 6), (1, 7), (0, 7), "-|>"),

    edge((0, 7), (0, 8), (1, 8), "-|>"),
    // edge((1, 8), (1, 9), "-|>"),
  )
]


#v(1em)
=== Döngü(Loop)
Bazı işlemlerin belirli bir koşul sağlanana kadar tekrar edilmesi gerekir. Bu tür işlemler için döngüler kullanılır.

Bir sayaç kontrollü döngü üç temel bölümden oluşur:

- *Başlangıç değeri:* Sayacın başlayacağı değerdir.
- *Döngü koşulu:* Döngünün devam edip etmeyeceğini belirler.
- *Sayaç:* Her tur sonunda değeri artırır veya azaltır.

Koşul doğru olduğu sürece döngü devam eder. Koşul yanlış olduğunda döngü sona erer. Sayaç değerinin değiştirilmesi, döngünün sonsuza kadar sürmesini önler.

==== Örnek 6 Döngüsel Ekran Yazımı
Döngü kullanarak ekrana üç kez "Merhaba Geliştirici!" mesajını yazdırınız.

*Sözde Kod*
+ Adım: *sayac* tam sayı değişkenini tanımla
+ Adım: sayac = 1 ile sayac değişkenine ilk değeri olan biri ata.
+ Adım: Eğer *sayac <= 3* sayac küçük eşit 
  \ *EVET* ise 
    #pad(left: 1.5em)[
      *"Merhaba Geliştirici!"* yazdız \
      *sayac = sayac + 1 * => sayac değerini bir arttır
    ]
  *HAYIR* ise
  #pad(left: 1.5em)[*Döngüden çık*]

*Elle Çalışma Tablosu*\
*Örnek Girdiler:* sayac = 3 , *Beklenen Çıktı:* ekrana üç kere "Merhaba Geliştirici" yazdırılacak
#icerik-tablo(
  sutunlar: (1.1cm, 8em, 4em, 8em, 6em, 1fr),
  sutun_basliklari: (
    [Adım],
    [İşlem],
    [sayac],
    [Döngü Koşul \ (sayac <= 3)],
    [Çıktı],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  hucre_bosluk: 6pt,
  boyut: 9pt,
  [1], [Tam sayı *sayac*], [-], [-], [-], [sayac değişkeni tanımlanır],
  [2], [sayac = 1], [1], [-], [-], [sayac değişkenine 1 değeri atanır],
  [3], [sayac <=  3], [1], [1 <= 3 *EVET*], [Merhaba Geliştirici], [*1<= 3* sonucu *EVET* ekrana yazdırılır sayac 1 arttırılır],
  [4], [sayac <=  3], [2], [2<= 3 *EVET*], [Merhaba Geliştirici], [*2<= 3* sonucu *EVET* ekrana yazdırılır sayac 1 arttırılır],
  [5], [sayac <=  3], [3], [3<= 3 *EVET*], [Merhaba Geliştirici], [*3<= 3* sonucu *EVET* ekrana yazdırılır sayac 1 arttırılır],
  [6], [sayac <=  3], [4], [4<= 3 *HAYIR*], [-], [*4<= 3* sonucu *HAYIR* *Döngü Sonlanır*],
)


#block(breakable: false)[
  #grid(
    columns: (2fr, 1fr),
    gutter: 1pt,
    align: (top, top),
    [
      *Akış Şeması (Flowchart)*

      #diagram(
        spacing: (30pt, 24pt),
        edge-stroke: 1.2pt,
        mark-scale: 90%,

        // Ana omurga düğümleri (Sütun 0)
        baslangic((0, 0), [Ana]),
        islem((0, 1), [Tamsayı sayac], width: 90pt),
        islem((0, 2), [sayac = 1], width: 60pt),
        dongu-altigen((0, 3), [sayac <= 3], width: 75pt),

        // Döngü gövdesi düğümleri (Sütun 2)
        cikti((2, 4), [Çıktı "Merhaba Geliştirici! "\& sayac], width: 175pt),
        islem((2, 5), [sayac = sayac + 1], width: 100pt),

        // Bitiş düğümü (Sütun 0)
        baslangic((0, 6), [Son]),

        // İniş okları (Giriş adımları)
        edge((0, 0), (0, 1), "-|>"),
        edge((0, 1), (0, 2), "-|>"),
        edge((0, 2), (0, 3), "-|>"),

        // Doğru (Döngü Gövdesine Giriş)
        edge((0, 3), (2, 3), (2, 4), "-|>", label: [Doğru], label-pos: 0.25, label-side: left),
        edge((2, 4), (2, 5), "-|>"),

        // Döngü Başına Geri Dönüş (sayac = sayac + 1 -> sayac <= 3 altı)
        edge(
          (2, 5),
          (2, 5.6),
          (0.3, 5.6),
          (0.3, 3),
          "-|>",
        ),

        // Yanlış (Döngüden Çıkış ve Bitiş)
        edge((0, 3), (0, 6), "-|>", label: [Yanlış], label-pos: 0.15, label-side: right),
      )
    ],
    [
      *Ekran Çıktısı*

      #flow-konsol-ciktilari(
        [Merhaba Geliştirici! 1],
        [Merhaba Geliştirici! 2],
        [Merhaba Geliştirici! 3],
      )
    ],
  )
]

==== Örnek 7 Ardışık Sayıların Toplamı
Birden başlayarak kullanıcının belirlediği değere kadar belirlenen dahil tüm sayıların toplamını alan kodun akış şemasını hazırlayın.
*Örnek Hesap :* #text(size: 14pt, weight: "semibold")[
  `n = 3 için toplam = 1 + 2 + 3 = 6`
]

*Sözde Kod*
+ Adım: *sayac, toplam ve n * tam sayı değişkenini tanımla
+ Adım: *sayac = 1* ile sayac değişkenine ilk değeri olan biri ata.
+ Adım: *toplam = 0* başlangıç değerini ata
+ Adım: kullanıcıdan *n* değişkenin değerini al
+ Adım: Eğer *sayac <= n* sayac küçük eşit n
  \ *EVET* ise 
    #pad(left: 1.5em)[
      *toplam = toplam + sayac * => toplama işlemini yap\
      *sayac = sayac + 1 * => sayac değerini bir arttır
    ]
  *HAYIR* ise
  #pad(left: 1.5em)[*Döngüden çık*]
+ Adım: *"Toplam = "&toplam* toplam değerini yazdır.

*Elle Çalışma Tablosu*\
*Örnek Girdiler:* n = 3 için, *Beklenen Çıktı:* toplam = 6
#icerik-tablo(
  sutunlar: (0.75cm, 9em, 1.5cm, 1.5cm, 1.5cm, 7.7em, 6em, 1fr),
  boyut: 9pt,
  sutun_basliklari: (
    [Ad],
    [İşlem],
    [sayac],
    [toplam],
    [n],
    [Döngü Koşul \ (sayac <= n)],
    [Çıktı],
    [Açıklama],
  ),
  sutun_baslik_hizalama: center + horizon,
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  hucre_bosluk: 6pt,
  [1], [Tam sayı \ sayac, toplam, n], [-], [-], [-], [-], [-], [Kullanılacak değişkenler tanımlanır],
  [2], [sayac = 1,\ toplam = 0], [1], [0], [-], [-], [-], [sayac ve toplam değişkenleri ilk değerlerini alır],
  [3], [n = 3], [1], [0], [3], [1 <= 3 *evet*], [-], [koşul doğru sayac = 2, toplam = 0 + 1 = 1],
  [4], [n = 3], [2], [1], [3], [2 <= 3 *evet*], [-], [koşul doğru sayac = 3, toplam =1 + 2 = 3],
  [5], [n = 3], [3], [3], [3], [2 <= 3 *evet*], [-], [koşul doğru sayac = 4, toplam = 3 + 3 = 6],
  [6], [n = 3], [4], [6], [3], [4 <= 3 *HAYIR*], ["Toplam :" 6], [koşul yanlış sayac = 4, toplam = 6],
)

*Akış Şeması (Flowchart)*
#align(center)[
  #diagram(
    spacing: (30pt, 20pt),
    edge-stroke: 1.2pt,
    mark-scale: 90%,

    // Ana omurga düğümleri (Sütun 0)
    // baslangic((0, 0), [Ana]),
    islem((0, 1), [Tamsayı sayac, toplam, n], width: 140pt),
    islem((0, 2), [sayac = 1], width: 75pt),
    islem((0, 3), [toplam = 0], width: 75pt),
    cikti((0, 4), [Çıktı "n değerini girin: "], width: 135pt),
    girdi((0, 5), [Giriş n], width: 85pt),
    dongu-altigen((0, 6), [sayac <= n], width: 95pt),

    // Döngü gövdesi düğümleri (Sütun 2)
    islem((2, 7), [toplam = toplam + sayac], width: 135pt),
    islem((2, 8), [sayac = sayac + 1], width: 100pt),

    // Çıkış ve Bitiş düğümleri (Sütun 0)
    cikti((0, 9), [Çıktı "Toplam : "\&toplam], width: 140pt),
    // baslangic((0, 10), [Son]),

    // İniş okları (Giriş bölümü)
    // edge((0, 0), (0, 1), "-|>"),
    edge((0, 1), (0, 2), "-|>"),
    edge((0, 2), (0, 3), "-|>"),
    edge((0, 3), (0, 4), "-|>"),
    edge((0, 4), (0, 5), "-|>"),
    edge((0, 5), (0, 6), "-|>"),

    // Doğru (Döngü Gövdesine Giriş)
    edge((0, 6), (2, 6), (2, 7), "-|>", label: [Doğru], label-pos: 0.25, label-side: left),
    edge((2, 7), (2, 8), "-|>"),

    // Döngü Başına Geri Dönüş
    edge(
      (2, 8),
      (2, 8.6),
      (0.35, 8.6),
      (0.35, 6),
      "-|>",
    ),

    // Yanlış (Döngüden Çıkış -> Sonuç Çıktısı -> Son)
    edge((0, 6), (0, 9), "-|>", label: [Yanlış], label-pos: 0.12, label-side: right),
    // edge((0, 9), (0, 10), "-|>"),
  )
]

==== Döngü Konusu Uygulama Soruları
+ Geri Sayım ve Fırlatma (Geriye Doğru Sayıcı Mantığı): Bir roket fırlatma simülasyonu için 10'dan başlayıp 1'e kadar birer birer geriye doğru sayan ve her sayıyı ekrana yazdıran, döngü bittiğinde ise ekrana "Fırlatma Başarılı!" mesajı veren programın akış şemasını çiziniz. \ İpucu: Döngü sayacını her adımda 1 azaltınız (SAYAC = SAYAC - 1).

+ Çift Sayıların Çarpımı (Faktöriyel / Kümülatif Çarpım Mantığı): Kullanıcıdan pozitif bir çift sayı (N) alarak, 2'den başlayıp N değerine kadar olan (N dahil) tüm çift sayıların çarpımını hesaplayan programın akış şemasını ve sözde kodunu hazırlayınız. \ Örnek Hesap: N = 6 için Carpim = 2 \* 4 \* 6 = 48 \ Öğrenci Notu: Çarpım için başlangıç etkisiz elemanını (CARPIM = 1) ve adım artışını (SAYAC = SAYAC + 2) doğru belirleyiniz.

+ Sınıf Not Ortalaması Hesaplama (Döngü İçinde Girdi Alma ve Ortalama): Kullanıcıdan önce sınıfta kaç öğrenci olduğu bilgisini (ogrenciAdet) alan, ardından döngü yardımıyla bu adet kadar öğrenci notunu (ogrenciNot) teker teker kullanıcıdan isteyip toplayan, döngü sonunda ise sınıfın genel not ortalamasını hesaplayıp ekrana yazdıran programın akış şemasını çiziniz. \ Elle Çalışma: ogrenciAdet = 3 ve girilen notlar 70, 80, 90 olacak şekilde elle çalışma (izleme) tablosunu oluşturunuz.

+ PIN Kodu ile Telefon Kilidi Açma (3 Hak Sınırlı): Telefonun kayıtlı PIN kodu dogruPin = 1234 olarak belirlenmiştir. Kullanıcıya en fazla 3 deneme hakkı tanınacaktır. \ Kullanıcı doğru PIN'i girerse ekrana "Kilit Açıldı" yazıp döngü derhal sonlanmalıdır.\ Kullanıcı 3 hakkında da hatalı giriş yaparsa ekrana "Telefon Kilitlendi!" uyarısı verilmelidir. \ Bu senaryoyu gerçekleştiren programın akış şemasını çiziniz.

+ Sıfır Girilene Kadar Pozitif Sayıları Sayma: Kullanıcı klavyeden 0 (sıfır) girene kadar sürekli sayı girişi kabul eden bir program tasarlayınız.\ Girilen sayılar arasından yalnızca pozitif olanların kaç adet olduğunu saymalıdır (pozitifAdet).\ Kullanıcı 0 girdiğinde döngüden çıkılmalı ve toplamda kaç adet pozitif sayı girildiği ekrana yazdırılmalıdır.

+ 1 ile 100 arasında belirlenen gizli bir sayının (örneğin 33) kullanıcının tahminleriyle bulunmaya çalışıldığı bir tahmin oyununun akış şemasını çiziniz. Döngü kontrolü için boolean tipinde dongu değişkenini kullanınız. Girilen tahmin gizli sayıdan farklı olduğu sürece kullanıcıyı "Sayı Küçük!" veya "Sayı Büyük!" şeklinde yönlendiriniz. Her tahmini sayarak doğru sonuca ulaşıldığında toplam deneme sayısını ekrana yazdırınız.

==== Döngü Konusu Uygulama Soruları Cevapları

*1. Geri Sayım ve Fırlatma (Geriye Doğru Sayıcı Mantığı):* Bir roket fırlatma simülasyonu için 10'dan başlayıp 1'e kadar birer birer geriye doğru sayan ve her sayıyı ekrana yazdıran, döngü bittiğinde ise ekrana *"Fırlatma Başarılı!"* mesajı veren programın akış şemasını çiziniz. \
_İpucu:_ Döngü sayacını her adımda 1 azaltınız (`SAYAC = SAYAC - 1`).
#align(center)[
  #diagram(
    spacing: (32pt, 22pt),
    edge-stroke: 1.1pt,
    mark-scale: 85%,

    baslangic((0, 0), [Ana]),
    islem((0, 1), [Tamsayı sayac], width: 95pt),
    islem((0, 2), [sayac = 10], width: 75pt),
    dongu-altigen((0, 3), [sayac >= 0], width: 85pt),

    cikti((2, 4), [Çıktı "Sayac :" & sayac], width: 125pt),
    islem((2, 5), [sayac = sayac - 1], width: 105pt),

    cikti((0, 6), [Çıktı "Fırlatma Başarılı!"], width: 130pt),
    baslangic((0, 7), [Son]),

    edge((0, 0), (0, 1), "-|>"),
    edge((0, 1), (0, 2), "-|>"),
    edge((0, 2), (0, 3), "-|>"),

    edge((0, 3), (2, 3), (2, 4), "-|>", label: [Doğru], label-pos: 0.25, label-side: left),
    edge((2, 4), (2, 5), "-|>"),
    edge((2, 5), (2, 5.6), (0.3, 5.6), (0.3, 3), "-|>"),

    edge((0, 3), (0, 6), "-|>", label: [Yanlış], label-pos: 0.15, label-side: right),
    edge((0, 6), (0, 7), "-|>"),
  )
]

#pagebreak()
*2. Çift Sayıların Çarpımı (Faktöriyel / Kümülatif Çarpım Mantığı):* Kullanıcıdan pozitif bir çift sayı (`N`) alarak, 2'den başlayıp `N` değerine kadar olan (`N` dahil) tüm çift sayıların çarpımını hesaplayan programın akış şemasını ve sözde kodunu hazırlayınız. \
_Örnek Hesap:_ `N = 6` için `Carpim = 2 * 4 * 6 = 48` \
_Öğrenci Notu:_ Çarpım için başlangıç etkisiz elemanını (`CARPIM = 1`) ve adım artışını (`SAYAC = SAYAC + 2`) doğru belirleyiniz.
#align(center)[
  #diagram(
    spacing: (32pt, 20pt),
    edge-stroke: 1.1pt,
    mark-scale: 85%,

    baslangic((0, 0), [Ana]),
    islem((0, 1), [Tamsayı N, carpim, sayac], width: 155pt),
    islem((0, 2), [sayac = 2], width: 75pt),
    islem((0, 3), [carpim = 1], width: 75pt),
    cikti((0, 4), [Çıktı "N degerini Girin: "], width: 140pt),
    girdi((0, 5), [Giriş N], width: 85pt),
    dongu-altigen((0, 6), [sayac <= N], width: 95pt),

    cikti((2, 7), [Çıktı "İslem :" & sayac & " \* " & carpim], width: 170pt),
    islem((2, 8), [carpim = carpim \* sayac], width: 140pt),
    cikti((2, 9), [Çıktı "Carpma Sonuc :" & carpim], width: 160pt),
    cikti((2, 10), [Çıktı "----"], width: 75pt),
    islem((2, 11), [sayac = sayac + 2], width: 110pt),

    cikti((0, 12), [Çıktı "Sonuc :" & carpim], width: 130pt),
    baslangic((0, 13), [Son]),

    edge((0, 0), (0, 1), "-|>"),
    edge((0, 1), (0, 2), "-|>"),
    edge((0, 2), (0, 3), "-|>"),
    edge((0, 3), (0, 4), "-|>"),
    edge((0, 4), (0, 5), "-|>"),
    edge((0, 5), (0, 6), "-|>"),

    edge((0, 6), (2, 6), (2, 7), "-|>", label: [Doğru], label-pos: 0.25, label-side: left),
    edge((2, 7), (2, 8), "-|>"),
    edge((2, 8), (2, 9), "-|>"),
    edge((2, 9), (2, 10), "-|>"),
    edge((2, 10), (2, 11), "-|>"),
    edge((2, 11), (2, 11.6), (0.35, 11.6), (0.35, 6), "-|>"),

    edge((0, 6), (0, 12), "-|>", label: [Yanlış], label-pos: 0.12, label-side: right),
    edge((0, 12), (0, 13), "-|>"),
  )
]

#pagebreak()
*3. Sınıf Not Ortalaması Hesaplama (Döngü İçinde Girdi Alma ve Ortalama):* Kullanıcıdan önce sınıfta kaç öğrenci olduğu bilgisini (`ogrenciAdet`) alan, ardından döngü yardımıyla bu adet kadar öğrenci notunu (`ogrenciNot`) teker teker kullanıcıdan isteyip toplayan, döngü sonunda ise sınıfın genel not ortalamasını hesaplayıp ekrana yazdıran programın akış şemasını çiziniz. \
_Elle Çalışma:_ `ogrenciAdet = 3` ve girilen notlar `70, 80, 90` olacak şekilde elle çalışma (izleme) tablosunu oluşturunuz.
#align(center)[
  #diagram(
    spacing: (32pt, 20pt),
    edge-stroke: 1.1pt,
    mark-scale: 85%,

    baslangic((0, 0), [Ana]),
    islem((0, 1), [Tamsayı ogrenciAdet, ogrenciNot, \ notToplami, sayac, ortalama], width: 200pt),
    cikti((0, 2), [Çıktı "Öğrenci Adedini Girin:"], width: 155pt),
    girdi((0, 3), [Giriş ogrenciAdet], width: 115pt),
    islem((0, 4), [ogrenciNot = 0], width: 100pt),
    islem((0, 5), [notToplami = 0], width: 100pt),
    islem((0, 6), [sayac = ogrenciAdet], width: 120pt),
    dongu-altigen((0, 7), [sayac >= 1], width: 85pt),

    cikti((2, 8), [Çıktı "Ogrenci Notu Giriniz"], width: 145pt),
    girdi((2, 9), [Giriş ogrenciNot], width: 110pt),
    islem((2, 10), [notToplami = ogrenciNot + notToplami], width: 190pt),
    islem((2, 11), [sayac = sayac - 1], width: 105pt),

    islem((0, 12), [ortalama = notToplami / ogrenciAdet], width: 190pt),
    cikti((0, 13), [Çıktı "Ortalama Sonuc: " & ortalama], width: 180pt),
    baslangic((0, 14), [Son]),

    edge((0, 0), (0, 1), "-|>"),
    edge((0, 1), (0, 2), "-|>"),
    edge((0, 2), (0, 3), "-|>"),
    edge((0, 3), (0, 4), "-|>"),
    edge((0, 4), (0, 5), "-|>"),
    edge((0, 5), (0, 6), "-|>"),
    edge((0, 6), (0, 7), "-|>"),

    edge((0, 7), (2, 7), (2, 8), "-|>", label: [Doğru], label-pos: 0.25, label-side: left),
    edge((2, 8), (2, 9), "-|>"),
    edge((2, 9), (2, 10), "-|>"),
    edge((2, 10), (2, 11), "-|>"),
    edge((2, 11), (2, 11.6), (0.35, 11.6), (0.35, 7), "-|>"),

    edge((0, 7), (0, 12), "-|>", label: [Yanlış], label-pos: 0.12, label-side: right),
    edge((0, 12), (0, 13), "-|>"),
    edge((0, 13), (0, 14), "-|>"),
  )
]

#pagebreak()
*4. PIN Kodu ile Telefon Kilidi Açma (3 Hak Sınırlı):* Telefonun kayıtlı PIN kodu `dogruPin = 1234` olarak belirlenmiştir. Kullanıcıya en fazla 3 deneme hakkı tanınacaktır.
- Kullanıcı doğru PIN'i girerse ekrana *"Kilit Açıldı"* yazıp döngü derhal sonlanmalıdır.
- Kullanıcı 3 hakkında da hatalı giriş yaparsa ekrana *"Telefon Kilitlendi!"* uyarısı verilmelidir.
Bu senaryoyu gerçekleştiren programın akış şemasını çiziniz.
#image("01_Files/FlowgorithmSorular/flowgorithm_1_2_2_12_soru_5_PIN - Ana.svg")

#pagebreak()
*5. Sıfır Girilene Kadar Pozitif Sayıları Sayma:* Kullanıcı klavyeden 0 (sıfır) girene kadar sürekli sayı girişi kabul eden bir program tasarlayınız. Girilen sayılar arasından yalnızca pozitif olanların kaç adet olduğunu saymalıdır (`pozitifAdet`). Kullanıcı 0 girdiğinde döngüden çıkılmalı ve toplamda kaç adet pozitif sayı girildiği ekrana yazdırılmalıdır.
#image("01_Files/FlowgorithmSorular/flowgorithm_1_2_2_12_soru_5_PotitifSayiAdet - Ana.svg", width: 90%)

#pagebreak()
*6. Gizli Sayı Tahmin Oyunu:* 1 ile 100 arasında belirlenen gizli bir sayının (örneğin 33) kullanıcının tahminleriyle bulunmaya çalışıldığı bir tahmin oyununun akış şemasını çiziniz. Döngü kontrolü için boolean tipinde `dongu` değişkenini kullanınız. Girilen tahmin gizli sayıdan farklı olduğu sürece kullanıcıyı *"Sayı Küçük!"* veya *"Sayı Büyük!"* şeklinde yönlendiriniz. Her tahmini sayarak doğru sonuca ulaşıldığında toplam deneme sayısını ekrana yazdırınız.
#image("01_Files/FlowgorithmSorular/flowgorithm_1_2_2_12_soru_1_Sayi_Bulma - Ana.svg")

#pagebreak()
=== Algoritmalarda Metinsel Veriler ve İşlemler
Bilgisayarlar, sayılar dışında isim ve şifre gibi metinsel verileri de işler. Çift tırnak içinde yazılan metinlere
#text(size: 14pt, weight: "semibold")[`string`] (*karakter dizisi*) denir. Metinsel veriler doğrudan matematiksel işlemlerde kullanılamaz.

==== Örnek Metin Birleştirme
Kullanıcıdan aldığı isim bilgisiyle ekrana "Hoş Geldiniz Sayın :" + isim şeklinde yazı yazdıran kodun akış şemasını çiziniz?

#align(center)[
  #diagram(
    spacing: (0pt, 14pt),
    edge-stroke: 1.2pt,
    mark-scale: 70%,

    // Düğümler
    baslangic((0, 0), [Ana]),
    islem((0, 1), [String isim, mesaj], width: 135pt),
    cikti((0, 2), [Çıktı "Kullanıcı Adını Giriniz :"], width: 175pt),
    girdi((0, 3), [Giriş isim], width: 95pt),
    islem((0, 4), [mesaj = "Hoş Geldiniz Sayın "\&isim], width: 180pt),
    cikti((0, 5), [Çıktı mesaj], width: 105pt),
    baslangic((0, 6), [Son]),

    // Bağlantı Okları
    ..range(6).map(i => edge((0, i), (0, i + 1), "-|>")),
  )
]


=== Dijital Depo
Yazılım geliştirme sürecinde kaynak kodların güvenle saklandığı, sürümlerinin takip edildiği alanlara dijital depo (repository) denir. Günümüzde GitHub ve GitLab gibi platformlar; projelerin sürümler halinde yönetilmesini, dağıtılmasını ve ekiplerce ortak geliştirilmesini sağlar. Her deponun vitrini sayılan README.md dosyası ise projenin amacını ve kullanımını özetleyen teknik imzasıdır.

Sizlerin yapacağı yazılım projeleri de ilerleyen derslerimizde GitHub üzerinde yayımlanarak paylaşıma açılacaktır.

#let githubATP = "https://github.com/tunapotur"
#let githubProgTem = "https://github.com/tunapotur/2026-2027-9-Sinif-Programlamanin-Temelleri"
#let githubProgTemKisa = "kisa.link/WeLYU"


#link-box(
  url: githubATP,
  title: "Ahmet Tuna POTUR GitHub Hesabı",
  desc: [Geliştirdiğim açık kaynaklı yazılımları, eğitim materyallerini ve projelerin sürüm geçmişlerini incelemek için kişisel GitHub profilimi ziyaret edebilirsiniz.],
  gorunen: "github.com/tunapotur",
)

#link-box(
  url: githubProgTem,
  title: "Programlamanın Temelleri 9 GitHub Projesi",
  desc: [Ders notlarımızın kaynak kodlarını barındıran örnek dijital depoyu buradan inceleyebilirsiniz. Projenin amacını öğrenmek için vitrin belgesi olan README.md dosyasını ve geliştirme sürecindeki sürüm adımlarını gözlemleyebilirsiniz.],
  gorunen: githubProgTemKisa,
)
