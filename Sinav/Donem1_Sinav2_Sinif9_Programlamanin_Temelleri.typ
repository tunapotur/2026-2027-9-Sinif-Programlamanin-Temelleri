#import "../lib/flowchart.typ": *
#import "../lib/qr_code.typ": *
#import "../lib/icerik-tablo.typ": *
#import "../lib/akis-sembolleri.typ": *
#import "../lib/not-block.typ": *
#import "../lib/kod-bloklari.typ": *
#import "../lib/ram-goster.typ": *
#import "../lib/islem-aciklama.typ": *
#import "/lib/sorular.typ": *


#let conf(
  doc,
  sayfa-ayari: true,
) = [
 #set page(
  paper: "a4",
  margin:(top:1cm, left:1.5cm, bottom: 1cm, right: 1.5cm),
  number-align: right
  ) if sayfa-ayari
  
  #set text(
  font: "Noto Sans", 
  size: 10pt,
  lang:"tr",
  )

  #set par(
  leading: 0.6em,  // satır aralığına eklenecek boşluk
  spacing: 1em,   // paragraflar arası boşluk
  justify:true,
)

  #set heading(numbering: "1.1.1.")

  #doc
]

// Ortalı, büyük ve altında boşluk bırakılan içindekiler başlığı
#let icindekiler(
  title: "İçindekiler",
  indent: 12pt,
) = outline(
  title: align(center)[
    #text(size: 26pt, weight: "bold", title)
    #v(1em)
  ],
  indent: indent,
)


#show: conf

#outline(title: "İçindekiler", indent: 12pt)
// #pagebreak(to: "odd")
#counter(page).update(1)
#set page(numbering: "1") 

= 2026-27 9. Sınıf Programlamanın Temelleri 1.Dönem 2.Sınav Ders Notları

== Bilgisayar Nedir?
*Bilgisayar*, kendisine verilen bilgiler üzerinden aritmetiksel, mantıksal ve karşılaştırma işlemleri yaparak sonuçları çıktı birimlerine gönderen elektronik bir cihazdır. Bilgisayarlar çok yüksek hızlarda, bıkıp usanmadan ve tekrarlı olarak aynı işlemleri hatasız yerine getirebilen aygıtlardır.

Bilgisayarda temel olarak giriş, veri işleme, veri saklama ve çıkış işlemleri gerçekleştirilir. Kullanıcı tarafından girilen işlenmemiş ham veriler bilgisayar tarafından *"girdi"* olarak algılanır ve bu girdiler programlar tarafından işlenir. İşlem sonucunda elde edilen ve kullanıcıya geri dönen anlamlı değer ise işlenmiş veridir; bu veri de *"çıktı"* olarak adlandırılır.

=== Bilgisayarın Temel Çalışma Mimarisi
// =====================================
// BİLGİSAYARIN ÇALIŞMA MİMARİSİ ÇİZİMİ 
// =====================================
#include "../02_Files/Unite_01_Bilgisayar_Nedir/diagrams/bilgisayarin_calisma_mimarisi.typ"


Yukarıdaki şema, günümüz bilgisayarlarının büyük çoğunluğunda kullanılan mimarisini özetler. Bu mimarinin en ayırt edici özelliği, *komutların da verilerin de aynı bellekte* saklanmasıdır. İşlemci, çalıştıracağı komutu da işleyeceği veriyi de bellekten okur. Bu nedenle giriş biriminden gelen bir veri, işlemciye ulaşmadan önce mutlaka *bellekte (RAM)* bir alana yazılır. Dört temel birim arasındaki görev paylaşımı şöyledir:

+ *Giriş Birimi:* Dış dünyadan gelen verileri ve kullanıcı komutlarını, bilgisayarın anlayacağı elektrik sinyallerine dönüştürür.
+ *Bellek Birimi:* Gelen verileri, çalıştırılacak programın komutlarını ve ara sonuçları geçici olarak saklar.
+ *İşlemci (CPU):* Bellekten okuduğu komutları yorumlar; aritmetiksel ve mantıksal işlemleri yaparak yeni sonuçlar üretir.
+ *Çıkış Birimi:* İşlenmiş sonuçları ekran, yazıcı veya hoparlör gibi araçlarla insanın algılayabileceği biçime çevirir.

Birimler arasındaki bu alışveriş, şemadaki *VERİ YOLU (BUS)* üzerinden gerçekleşir. Veri yolu, birimler arasında veri ve komut taşıyan ortak bir otoyol gibidir. Aynı anda yalnızca sınırlı miktarda veri taşıyabildiği için bilgisayarın hızını belirleyen önemli etkenlerden biridir.

=== Bilgisayar Veriyi Nasıl Saklar?
Bilgisayar verileri bellekte saklar. Her bir veri için bellekte belirli bir alan ayrılır ve bu alan her seferinde tek bir değer saklayabilir. Kullanıcı var olan değer yerine yeni bir değer atadığında eski değer silinir. Programın çalışması bittiğinde ya da bilgisayar kapatıldığında bu geçici veriler silinir.

Verilerin daha sonra tekrar kullanılabilmesi gerekiyorsa sabit diske kaydedilmesi gerekir. Bu şekilde kalıcı olarak kaydedilen verilere *"dosya"* adı verilir. Temel anlamda program dosyaları ve veri dosyaları olmak üzere iki dosya türü vardır:
- *Program Dosyaları:* Bilgisayarın yapması istenen komutları ve işlem adımlarını içerir.
- *Veri Dosyaları:* Programlar çalışırken kullanılan ve işlenen verileri kapsar.


=== Donanımın Temeli: Transistör ve İkili Sistem (Binary)
*Transistör* elektrik akımını geçirerek ya da keserek *$1$* veya *$0$* değerini üreten bilgisayarın en temel donanım birimidir. İşlemci, hafıza gibi bilgisayar donanımlarında milyarlarca transistör bulunur.

#align(center)[
#v(0.25em)
*Bir Transistör Elektrik Akını Geçirir veya Keser*
#v(-0.75em)
#grid(
  columns: (auto, auto),
  gutter: 5pt,
  align: (top),
  [
    #image("/02_Files/Unite_01_Bilgisayar_Nedir/images/transistor-acik.svg",width: 98%)
    #grid(columns: (auto, auto, auto),gutter: 5pt,align: (top),[- Elektrik Akımı Var (Açık)],[:],[1 (Bit)])
  ],
  [
    #image("/02_Files/Unite_01_Bilgisayar_Nedir/images/transistor-kapali.svg",width: 98%)
    #grid(columns: (auto, auto, auto),gutter: 5pt,align: (top),[- Elektrik Akımı Yok (Kapalı)],[:],[0 (Bit)])
  ]
)

]

*$1$* ve *$0$* durumunu oluşturan en küçük bilgi birimine *Bit (Binary Digit)* denir. Bilgisayar dünyasındaki tüm yazılımlar, videolar, oyunlar ve metinler fiziksel temelde sadece *$1$* ve *$0$*'lardan ibarettir.

Yazılım tarihinin en başında, bilgisayarlara bir iş yaptırmak için işlemcinin tek doğal dili olan Makine Dili (*İkilik Sistem / Binary*) kullanılıyordu. Programcılar, komutları *`1011 0000`* gibi *$0$* ve *$1$* dizileri halinde delikli kartlara veya anahtarlara işliyordu. Ancak bu yöntem insan gözü için son derece yorucuydu ve tek bir rakamın yanlış yazılması tüm programı bozuyordu.


=== Metin Temsili: 8 Bit = 1 Byte ve ASCII Tablosu
Bir harfi veya sembolü sayılarla temsil etmek için standart referans tablosu #text(weight: "semibold")[ASCII (American Standard Code for Information Interchange)] geliştirilmiştir. Böylelikle en temel düzeyde gerekli olan karakterlere için *ASCII* tablosundaki karakterin sayısal bir karşılığı oluşturuldu.

- Bilgisayar mimarisinin temelinde $1$ karakter *$1$ Byte ($8$ bit)* yer kaplar. ASCII tablosunda *$256$* karakter bulunmasının sebebi *$8$* bit'in yan yana getirilerek *$1$ Byte* oluşturmasıdır. *$1$ Byte* aynı zamanda iki hexadecimal karakterle de kolaylıkla ifade edilebilir.


=== Bit'ten Terabayt'a Veri Büyüklükleri

- *Bit (Binary Digit):* Bilgisayardaki en küçük mantıksal veri birimidir. Sadece *0* veya *1* değerini alabilir. Devredeki tek bir transistör lamba anahtarı gibi düşünülebilir: ya kapalıdır (0) ya da açıktır (1).
- *Byte:* 8 adet bitin yan yana gelmesiyle oluşan veri kümesidir. $8 "Bit" = 1 "Byte"$\ 
Örneğin *"A"* harfi bellekte *1 Byte* yer kaplar gibi düşünebiliriz.
- Günlük hayatta metrik sistemde birimler onluk sisteme ($10^3$) göre biner biner büyür (1 kg = 1000 g,\ 1 km = 1000 m). Ancak bilgisayarlar *2'lik sayı sistemine (Binary)* göre çalışır. Bilgisayar mimarisinde bellek adreslemesi 2'nin üsleri şeklinde katlanarak ilerler. Onluk sistemdeki 1000 sayısına ikili tabanda en yakın kuvvet: 1024 sayısıdır ($2^(10) = 2 times 2 times 2 times 2 times 2 times 2 times 2 times 2 times 2 times 2 = 1024$).\
  Bu nedenle bilişim mimarisinde her bir büyüklük basamağı bir öncekinin *1024 katı* ($2^(10)$) kabul edilir.


#icerik-tablo(boyut: 9pt, tablo_baslik: "Veri Büyüklüğü Basamakları", sutunlar: (auto,auto,auto,auto),
dikey-bosluk: 6.4pt,
icerik_hizalama: (left+horizon,left+horizon,center+horizon,left+horizon),
sutun_baslik_hizalama: (center),
sutun_basliklari: ([Birim], [Kapasite], [Kısaltma], [Somut Karşılığı]),
[Bit], [$0$ veya $1$], [*b*], [Tek bir transistör / elektrik sinyali],
  [Byte], [$8 " Bit"$], [*B*], [Tek bir karakter (harf, rakam, sembol)],
  [Kilobyte], [$1024 " Byte"$], [*KB*], [Düz metinden oluşan 1 sayfalık belge],
  [Megabyte], [$1024 " KB"$], [*MB*], [1 dakikalık MP3 ses kaydı veya telefon fotoğrafı],
  [Gigabyte], [$1024 " MB"$], [*GB*], [Yaklaşık 1 saatlik HD kalitede film],
  [Terabyte], [$1024 " GB"$], [*TB*], [Geniş harici yedekleme diski, çok sayıda büyük oyun],
  [Petabyte], [$1024 " TB"$], [*PB*], [Büyük veri merkezleri veya bulut sunucu havuzları],
  [Exabyte], [$1024 " PB"$], [*EB*], [Küresel internet trafiğinin aylık ölçekteki hacmi],)

=== Programlama Dilleri

Donanım bağımlılığı sorununu çözmek için *Fortran*, *COBOL* ve *C* gibi programlama dilleri ortaya çıktı. Artık #text(weight: "bold")[`sonuc = a + b`] gibi ifadeler kullanılabilir hale gelmişti. Programlama dilleri ile yazılan kodlar, *Derleyici (Compiler)* veya *Yorumlayıcı (Interpreter)* adı verilen araçlarla makine koduna çevrilerek işlemci üzerinde çalıştırılmaktadır. Ayrıca programlama dili ile yazılan tek bir kodun hedef bilgisayarda derlenmesiyle #text(weight: "semibold")[donanım bağımlılığı] sorunu çözüldü ve aynı kodların farklı işlemci mimarilerinde çalışabilmesi sağlandı.

*Derleyici (Compiler):* Programcının yazdığı kodun tamamını önce baştan sona okur, yazım hatalarını kontrol eder ve tüm kodu bir bütün olarak makine diline çevirir. Kodun yazımında (sözdiziminde) bir hata varsa derleme işlemi tamamlanmaz.

*Yorumlayıcı (Interpreter):* Kodu satır satır okuyarak anında çalıştırır. Bir satır çevrilip çalıştırıldıktan sonra sıradaki satıra geçilir. Hata tespiti açısından yorumlayıcı, çalışma zamanı hatası oluştuğunda hatanın bulunduğu satıra kadar ilerler ve o noktada durur. Bu yaklaşım tıpkı bir tercümanın, konuşmacının cümlelerini anlık olarak çevirmesine benzer. Python ve Ruby, bu yaklaşımı kullanan dillere örnek gösterilebilir.


== Değişkenler ve Bellek(RAM)

=== Programlama Dillerinde Değişken
Değişken; programın çalışması sırasında verilerin bilgisayarın geçici belleğinde (RAM) saklandığı alanlara verilen isimdir (etikettir). Bilgisayarlar karmaşık bellek adresleriyle çalışırken programcılar bu adresleri ezberlemek yerine verilerine anlamlı değişken isimleriyle kolayca ulaşır.

Kullanıcıdan alınan bilgiler veya dış kaynaklardan gelen veriler, değişkenler aracılığıyla belleğe kaydedilir. Program çalıştığı sürece bu verilere değişken isimleri çağrılarak erişilir; veriler üzerinde matematiksel veya mantıksal işlemler yapılır ve süreç içerisinde değişkenlerin taşıdığı değerler yeni verilerle güncellenebilir.

Aşağıda *`puan`* değişkeninin oluşturulmasına, çağrılmasına ve güncellenmesine bir örnek verilmiştir.

#kod-cikti(baslik: [Örnek Python Kodu])[
  ```Python
puan = int(input("Puan Giriniz: "))
print("Puanı:", puan)
puan = puan + 25
print("Güncellenmiş Puan:", puan)
```
][
```
Puan Giriniz: 50
Puanı: 50
Güncellenmiş Puan: 75
```
]


#let image_width = 92%

#let atama1 = block(
  breakable: false,
   inset: 10pt,
    radius: 4pt,
    stroke: 1pt + rgb("#d0d7de"),
    width: 100%
)[
  #align(center)[
  #image("../02_Files/Unite_02_Degiskenler_ve_Bellek/images/01-Deger-Atama-RAM.jpg",width: image_width)
  ]
  #grid(
    columns: (8em, auto),
    gutter: 5pt,
    align: (left + horizon),
    [#not_block(title: "",boyut: 8pt)[Puan Giriniz: 50]],
    [#text(size:8pt)[Giriş yapılan *50* değeri, RAM'de *puan* ismiyle bir adrese kaydedilir.]]
  )
]

#let atama2 = block(
  breakable: false,
   inset: 10pt,
    radius: 4pt,
    stroke: 1pt + rgb("#d0d7de"),
    width: 100%
)[
  #align(center)[#image("../02_Files/Unite_02_Degiskenler_ve_Bellek/images/02-Hafizadan-Cagirma-RAM.jpg",width: image_width)]
  #grid(
    columns: (5em, auto),
    gutter: 5pt,
    align: (left + horizon),
    [#not_block(title: "",boyut: 8pt)[Puanı: 50]],
    [#text(size:8pt)[*puan* değişkeni RAM'deki adresinden çağırılarak *50* değeri ekrana yazdırılır.]]
  )
]

#let atama3 = block(
  breakable: false,
   inset: 10pt,
    radius: 4pt,
    stroke: 1pt + rgb("#d0d7de"),
    width: 100%
)[
  #align(center)[#image("../02_Files/Unite_02_Degiskenler_ve_Bellek/images/03-Deger-Guncelleme-RAM.jpg",width: image_width)]
  #grid(
    columns: (4em, auto),
    gutter: 5pt,
    align: (left + horizon),
    [#not_block(title: "",boyut: 8pt)[İşlem]],
    text(size:8pt)[Mevcut *50* değeri hafızadan alınır, *25* eklenir ve elde edilen *75* değeri tekrar *puan* değişkenine atanır.]
  )
]

#let atama4 = block(
  breakable: false,
   inset: 10pt,
    radius: 4pt,
    stroke: 1pt + rgb("#d0d7de"),
    width: 100%
)[
  #align(center)[#image("../02_Files/Unite_02_Degiskenler_ve_Bellek/images/04-Guncel-Hali-Cagirma-RAM.jpg",width: image_width)]
  #grid(
    columns: (10.1em, auto),
    gutter: 5pt,
    align: (left + horizon),
    [#not_block(title: "",boyut: 8pt)[Güncellenmiş Puan: 75]],
    text(size:8pt)[Güncellenen *puan* değişkeni hafızadan çağırılarak ekrana yazdırılır.]
  )
]

#grid(
  columns: (auto,auto),
  gutter: 5pt,
  align: (left + horizon),
  atama1, atama2
)

#grid(
  columns: (auto,auto),
  gutter: 5pt,
  align: (left + horizon),
  atama3, atama4
)

#not_block(title:"Özet",boyut: 10pt, width: 100%)[Değişkenler, değerleri geçici olarak RAM'de tutan etiketlerdir. Program çalıştığı sürece bu değerler kullanılabilir ve güncellenebilir.]


=== Değişken Tanımlama Kuralları
Yazılan kaynak kodların Python yorumlayıcısı tarafından doğru şekilde işlenebilmesi için değişken adları belirlenirken Python’un söz dizimi (*syntax*) kurallarına uyulması zorunludur.

- *Karakter Kısıtlaması:* Değişken isimleri sadece alfabetik karakterler (*A-Z, a-z*), rakamlar (*0-9*) ve alt çizgi (*\_*) karakterini barındırabilir. Bunların dışındaki hiçbir özel sembol (nokta, virgül, soru işareti, tire, boşluk vb.) değişken isminde yer alamaz.
- *Başlangıç Kriteri:* Bir değişken ismi kesinlikle bir rakam ile başlayamaz. İsimler ya alfabetik bir karakterle ya da alt çizgi (*\_*) işaretiyle başlamak zorundadır. Örneğin #text(weight: "semibold", red)[3etap_skor] hatalı bir söz dizimi iken, *etap_skor_3* veya *\_etap3* kurallara uygundur.
- *Büyük-Küçük Harf Duyarlılığı (Case-Sensitivity):* Python dili, büyük ve küçük harfleri farklı karakterler olarak değerlendirir. Bu nedenle aynı harflerden oluşsa bile yazımında büyük-küçük harf farkı bulunan kelimeler, bellekte tutulan verilere erişmek için kullanılan farklı değişken adları olarak kabul edilir.\ Örneğin *asistan_adi*, *Asistan_Adi* ve *ASISTAN_ADI* ifadeleri Python yorumlayıcısı tarafından birbirinden bağımsız üç farklı değişken adı olarak değerlendirilir.
- *Resmî Dil Anahtarları (Reserved Words):* Python dilinin kendi iç mekanizmasını yönetmek ve komutları işletmek adına kendine ayırdığı bazı özel kelimeler (keywords) değişken adı olarak kullanılamaz.\ Örneğin *if*, *else*, *True*, *False*, *while*, *for* gibi kelimeler Python için özel bir anlam ifade ettiğinden doğrudan değişken ismi yapılamaz.
- *Türkçe Karakter Kullanımı: * Kodlama dillerinin ve yazılım araçlarının küresel standardı gereği, değişken isimlendirirken * Türkçe'ye özgü harfleri kullanmaktan kesinlikle kaçınınız!*.

#align(center)[
  #block(breakable: false, width: 100%)[
    #grid(
      columns: (1fr, 1.2fr),
      gutter: 14pt,
      align: (top, top),
icerik-tablo(
  sutunlar:(auto, auto, auto),
  tablo_baslik:[Türkçe Karakterlerin İngilizce Karşılıkları],
  sutun-baslik-bosluk: (x:6pt, y:7pt),
  hucre-bosluk: (x:8pt, y:5.5pt),
  sutun_basliklari: ([Türkçe], [Dönüşüm], [İngilizce]),
  [ç / Ç], [#text(weight: "bold",size: 12pt)[$-->$]], [*c / C*],
  [ğ / Ğ], [#text(weight: "bold",size: 12pt)[$-->$]], [*g / G*],
  [ı / İ], [#text(weight: "bold",size: 12pt)[$-->$]], [*i / I*],
  [ö / Ö], [#text(weight: "bold",size: 12pt)[$-->$]], [*o / O*],
  [ş / Ş], [#text(weight: "bold",size: 12pt)[$-->$]], [*s / S*],
  [ü / Ü], [#text(weight: "bold",size: 12pt)[$-->$]], [*u / U*],
),
icerik-tablo(
  sutunlar:(auto, auto, auto),
  tablo_baslik:[Değişken Kullanım Örnekleri],
  sutun-baslik-bosluk: (x:6pt, y:7pt),
  hucre-bosluk: (x:8pt, y:3.6pt),
  sutun_basliklari: ([Hatalı Kullanım],[Dönüşüm],[Doğru Kullanım]),
  [`doğumTarihi`],  [$-->$], [*`dogumTarihi`*],
  [`ürünFiyatı`],    [$-->$], [*`urunFiyati`*],
  [`şubeKodu`],      [$-->$], [*`subeKodu`*],
  [`kayıtDurumu`],   [$-->$], [*`kayitDurumu`*],
  [`şifresi`],       [$-->$], [*`sifresi`*],
  [`öğrenci_yaşı`],  [$-->$], [*`ogrenci_yasi`*],
  [`ücret_miktarı`], [$-->$], [*`ucret_miktari`*],
  [`ilk_değer`],     [$-->$], [*`ilk_deger`*],
))]]

=== Değişken Adlandırma Standartları (Notasyonlar)
==== Yılan Gösterimi (snake_case)
Tüm harflerin küçük yazıldığı ve kelimelerin birbirine alt çizgi (\_) karakteriyle bağlandığı yöntemdir. Python literatüründe değişken ve fonksiyon isimleri için bu standardın kullanılması (örneğin *kullanici_giris_tarihi, asistan_bellek_kapasitesi* vb.) kurumsal olarak tavsiye edilir.

==== Camel Case (Deve Notasyonu) Kuralı
Değişken adları tanımlanırken kelimeler arasında *boşluk bırakılamaz*. Birden fazla kelimeden oluşan değişkenleri okunaklı kılmak için dünya çapında standart olan *camelCase* yöntemi kullanılır.\
İlk kelimenin tüm harfleri küçük başlar. Sonraki her kelimenin ilk harfi büyük yazılır (kelimelerin ortasındaki hörgüç görünümü gibi).

#icerik-tablo(
  tablo_baslik: "Değişken Adlandırma Kuralları (Naming Conventions)",
  sutunlar: (auto, auto, auto),
  sutun_basliklari: ([Yanlış / Zor Okunan Biçim],[snake_case (Python)],[camelCase]),
  dikey-bosluk: 5pt,
    text(fill: rgb("#dc2626"))[`personelsayisi`],
    text(fill: rgb("#2563eb"), weight: "bold")[`personel_sayisi`],
    text(fill: rgb("#16a34a"), weight: "bold")[`personelSayisi`],

    text(fill: rgb("#dc2626"))[`dogumyil`],
    text(fill: rgb("#2563eb"), weight: "bold")[`dogum_yil`],
    text(fill: rgb("#16a34a"), weight: "bold")[`dogumYil`],

    text(fill: rgb("#dc2626"))[`ogrencinotortalamasi`],
    text(fill: rgb("#2563eb"), weight: "bold")[`ogrenci_not_ortalamasi`],
    text(fill: rgb("#16a34a"), weight: "bold")[`ogrenciNotOrtalamasi`],

    text(fill: rgb("#dc2626"))[`toplamfiyat`],
    text(fill: rgb("#2563eb"), weight: "bold")[`toplam_fiyat`],
    text(fill: rgb("#16a34a"), weight: "bold")[`toplamFiyat`],

    text(fill: rgb("#dc2626"))[`kullaniciadi`],
    text(fill: rgb("#2563eb"), weight: "bold")[`kullanici_adi`],
    text(fill: rgb("#16a34a"), weight: "bold")[`kullaniciAdi`],

    text(fill: rgb("#dc2626"))[`maksimumhizsiniri`],
    text(fill: rgb("#2563eb"), weight: "bold")[`maksimum_hiz_siniri`],
    text(fill: rgb("#16a34a"), weight: "bold")[`maksimumHizSiniri`],

    text(fill: rgb("#dc2626"))[`sonodemetarihi`],
    text(fill: rgb("#2563eb"), weight: "bold")[`son_odeme_tarihi`],
    text(fill: rgb("#16a34a"), weight: "bold")[`sonOdemeTarihi`],
)


=== Veri Türleri ve RAM Kullanımı
Bilgisayar programları verileri RAM (bellek) üzerinde saklar. RAM’i, üst üste dizilmiş çok sayıda küçük kutu gibi düşünebiliriz. Her kutunun boyutu 1 bayt’tır (1 bayt = 8 bit; bit yalnızca 0 ya da 1 tutabilir).

Veri türü kavramı ise değişkenlerin RAM üzerinde kaç bayt yer kaplayacağını belirler.


#not_block()[Temel veri türleri konusunu anlatmak için C++ dili ve 16-bit sistemler (Arduino Uno, Turbo C) esas alınmıştır. Bu tercih, veri türlerinin donanımsal mantığının rahat anlaşılması amacıyla yapılmıştır.\ Derslerimizde ise Python programlama dili kullanılacak olup, Python'da veri türleri ve bellek yapısı farklı şekilde işlemektedir.
]

==== Boolean (bool): doğru / yanlış
#align(center)[
  #block(breakable: false, above: 4pt, below: 4pt)[
    #grid(
      columns: (auto, auto),
      gutter: 10pt,
      align: (horizon + left, horizon + left),
      [
        - RAM’de en az yer kaplayan veri türüdür: *1 bayt*.
        - Yalnızca iki değer alabilir: *true* (doğru, 1) veya *false* (yanlış, 0).
        - Karar verme (if, while) işlemlerinde kullanılır.
      ],
      [
        #kod-blok[```cpp
        bool kapiAcik = true;
        bool sinavGecti = false;
        bool girisYapti = true;
        ```]
      ]
    )
  ]
]

#block(breakable: false)[
  #grid(
    columns: (auto, auto),
    gutter: 5pt,
    align: (horizon),
    [
      #ram-goster(
  "bool",
  "bool kapiAcik = true;",
  "00000001",
  aciklama: "true değeri 1, olarak saklanır.",
)
    ],
    [
      #ram-goster(
  "bool",
  "bool sinavGecti = false;",
  "00000000",
  aciklama: "false değeri 0 olarak saklanır.",
)
    ]
  )
]

#not_block(title: "",boyut: 10pt)[RAM’e ulaşım bayt bayt yapıldığı için bilgisayar boolean veriler için de 1 tam bayt ayırır.
]

==== Karakter (char)
- RAM’de 1 bayt yer kaplar.
- Tek bir karakter tutar: harf, rakam karakteri, noktalama işareti. 
- Tek tırnak içinde yazılır: 'A'.
- Bilgisayar karakterleri ASCII tablosundaki sayı karşılığı ile saklar (örneğin 'A' karakteri 65). 
- 1 bayt (`8bit` $=2^16=256$), ASCII tablosundaki 256 karakter için yeterlidir.
- Karakterler metin için kullanılır, matematiksel işlemlere girmez. '5' karakteri ile 5 sayısı aynı şey değildir.

#kod-blok(width: 100%)[
  ```cpp
char harf = 'A';            // Karakter
char rakamKarakteri = '5';  // bu bir sayı değil, karakterdir
char cinsiyet = 'E';        // 'E' (Erkek) veya 'K' (Kadın) gibi tek harfli kısaltmalar
char paraBirimi = '$';      // Özel semboller ve işaretler
char islemTuru = '+';       // Matematiksel operatör sembolleri
char cevapSikki = 'C';      // Çoktan seçmeli testlerde işaretlenen şık
  ```
]

#grid(
    columns: (auto, auto),
    gutter: 5pt,
    align: (horizon),
ram-goster(
  "char",
  "char harf = 'A';",
  "01000001",
  aciklama: "'A' karakterinin ASCII kodu 65'tir.",
),
ram-goster(
  "char",
  "char karakter = '5';",
  "00110101",
  aciklama: "'5' karakterinin ASCII kodu 53'tür Bellekte 1 byte kaplar.",
)
  )

==== Tam Sayı (int)
#block(breakable: false)[
  #grid(
    columns: (25em, auto),
    gutter: 10pt,
    align: (horizon),
    [
- RAM’de *2 bayt* (16 bit) yer kaplar.
- $16$ bit ile $2^{16}=65536$ farklı değer saklanabilir.
- Yalnızca tam sayıları tutar.
- İşlemcinin (ALU) aritmetik işlemlerde doğrudan kullanabildiği temel bir veri türüdür.
- Toplama, çıkarma, çarpma, bölme ve mod (kalan) işlemlerinde kullanılır.
      ],
    [
#kod-blok(width: 100%)[
    ```cpp
int a = 7;
int b = 2;

int toplam = a + b  // toplam = 9
int sonuc = a / b;  // sonuc = 3 (3.5 değil!)
int kalan = a % b;  // kalan = 1
  ```
]
      ]
  )
]

#grid(
    columns: (auto, auto),
    gutter: 5pt,
    align: (horizon),
ram-goster(
  "int",
  "int puan = 50;",
  "00000000 00110010",
  aciklama: "50 = 32 + 16 + 2 olduğu için son byte 00110010 olur. İlk byte'ın tamamı 0'dır.",
),
ram-goster(
  "int",
  "int sayi = 12377;",
  "00110000 01011001",
  aciklama: "12377 = 8192 + 4096 + 64 + 16 + 8 + 1 olduğu için ilk byte 00110000 (12288), son byte ise 01011001 (89) olur.",
))

==== Ondalıklı Sayı (float)
#block(breakable: false)[
  #grid(
    columns: (29em, auto),
    gutter: 10pt,
    align: (horizon),
    [
- RAM'de `int` türüne göre 2 kat fazla olarak *4 bayt* yer kaplar.
- Virgüllü sayıları tutar; nokta ondalık ayırıcı olarak kullanılır.
- İşaret, üs ve kesir (küsurat) bileşenlerini ayrı temsil eder.
- Hesaplamalarda `int` türüne göre daha fazla işlem adımı ve gerektiğinde tür çevrimi (*type conversion*) işlemleri içerir.
- Küsuratlı ve geniş aralıklı sayıların temsilinde ve matematiksel hesaplamalarda kullanılır.
      ],
    [
      #kod-blok(width: 100%)[
  ```cpp
float a = 7;
float b = 2;

float sonuc = a / b;      // => 3.5
float pi = 3.14;
float alan = pi * b * b;  // => 12.56
  ```
]

      ]
  )
]

#ram-goster(
  "float",
  "float pi = 3.14;",
  "01000000 01001000 11110101 11000011",
  aciklama: "Ondalıklı sayılar IEEE 754 biçiminde saklanır ve 4 byte yer kaplar.",
)

#ram-goster(
  "float",
  "float e = 2.72;",
  "01000000 00101110 00010100 01111010",
  aciklama: "Euler sayısı IEEE 754 biçiminde saklanır ve 4 byte yer kaplar.",
)


#not_block(title: "Ne zaman int, ne zaman float?")[
  float her işlemde kullanılabilir; ancak hem daha fazla RAM kaplar hem de işlemciyi daha çok yorar. Bu yüzden *gerekmedikçe* *int* yerine *float* kullanılmamalıdır. Küsurat gerekiyorsa (ortalama, not, fiiyat, sıcaklık gibi) float tercih edilir.
]

=== Karakterden Metne (Karakter Dizisi)
Tek bir *char* verisi bellekte yalnızca *1 Bayt* yer kaplar ve tek başına sadece bir karakteri tutabilir. Birden fazla karakterden oluşan bir kelimeyi veya metni bellekte saklamak istediğimizde ise tekil karakterler yan yana getirilerek bir *karakter dizisi* oluşturulur. Programlamada aynı türdeki verilerin bellekte peş peşe sıralanarak tek bir grup halinde tutulmasına *dizi (array)* adı verilir. Metinler de aslında karakterlerin yan yana dizildiği birer dizidir; bu nedenle aşağıdaki yapı ile her bir harf için RAM üzerinde art arda gelen (bitişik) 1 baytlık çekmeceler tahsis edilir.

#align(center)[
#text(size: 12pt, weight: "semibold")[
  #not_block(title: "", width: auto)[
      Toplam Bellek Alanı = Karakter Sayısı x 1 Byte
  ]
]
]

// #v(0.65em)
#align(center)[*MUSTAFA* Metni RAM üzerinde nasıl saklanır?]
#v(-0.5em)
#ram-goster(
  "char",
  "char isim[7] = {'M', 'U', 'S', 'T', 'A', 'F', 'A'};",
  "01001101 01010101 01010011 01010100 01000001 01000110 01000001",
  aciklama: "Her bir harf ASCII karşılığı ile bellekte 1 byte yer kaplar (M:77, U:85, S:83, T:84, A:65, F:70, A:65). Toplam 7 karakter = 7 byte.",
)

// #v(0.65em)
#align(center)[*ADA LOVELACE* Metni RAM üzerinde nasıl saklanır?]
#v(-0.5em)
#ram-goster(
  "char",
  "char isim[12] = {'A', 'D', 'A', ' ', 'L', 'O', 'V', 'E', 'L', 'A', 'C', 'E'};",
  "01000001 01000100 01000001 00100000 01001100 01001111 01010110 01000101 01001100 01000001 01000011 01000101",
  aciklama: "Her bir karakter ASCII karşılığı ile bellekte 1 byte yer kaplar (A:65, D:68, A:65, Boşluk:32, L:76, O:79, V:86, E:69, L:76, A:65, C:67, E:69). Toplam 12 karakter = 12 byte.",
)

// ============================================================
// YENİ YARDIMCI: Eşit yükseklikli grid
// (Bunu belgenin başına, diğer #let tanımlarının yanına taşıyabilirsin.)
//
// Kullanım: esit-grid(columns: (...), gutter: ..., h => block(height: h, ...), h => ...)
// Her hücre, yüksekliği parametre olarak alan bir fonksiyondur.
// Satırdaki en uzun hücre ölçülür ve tüm kutular o yüksekliğe getirilir.
// Sütunlar `fr` veya sabit uzunluk (pt) olabilir.
// ============================================================
#let esit-grid(columns: (1fr, 1fr), gutter: 8pt, ..hucreler) = layout(size => {
  let n = columns.len()
  let bosluk = gutter * (n - 1)
  let sabit = columns.map(c => if type(c) == length { c } else { 0pt }).sum()
  let fr-toplam = columns.map(c => if type(c) == fraction { c / 1fr } else { 0 }).sum()
  let genislikler = columns.map(c => if type(c) == length {
    c
  } else {
    (size.width - bosluk - sabit) * (c / 1fr) / fr-toplam
  })
  let fnler = hucreler.pos()
  let yukseklik = calc.max(..fnler.zip(genislikler).map(((f, w)) => measure(block(width: w, f(auto))).height))
  grid(columns: columns, gutter: gutter, ..fnler.map(f => f(yukseklik)))
})


// ============================================================
// ÖZET RESİM: Veri türü seçimi RAM, veri yolu ve işlemciyi nasıl etkiler?
// Belgenin sonuna (özet kutusundan sonra) yapıştırın. Ek paket gerekmez.
// ============================================================
#let ozet-bayt(renk, dolu: true) = rect(
  width: 7pt, height: 7pt, radius: 1pt,
  fill: if dolu { renk } else { rgb("#dcfce7") },
  stroke: if dolu { 0.5pt + renk.darken(25%) } else { 0.6pt + rgb("#86efac") },
)

#let ozet-paket(renk, boy, metin) = rect(
  width: boy.at(0), height: boy.at(1), radius: 2pt,
  fill: renk, stroke: 0.6pt + renk.darken(30%), inset: 0pt,
  align(center + horizon, text(size: 5.8pt, weight: "bold", fill: white, metin)),
)

#let ozet-seritli(renk, acik, baslik, alt, ram, yol, cpu) = block(
  width: 100%, fill: acik, stroke: 1pt + renk, radius: 6pt, inset: 8pt, breakable: false,
)[
  #grid(
    columns: (1.05fr, 1.2fr, 1.5fr, 1.2fr),
    gutter: 9pt,
    align: horizon,
    [
      #text(weight: "bold", size: 9.2pt, fill: renk.darken(35%))[#baslik] \
      #v(2pt)
      #text(size: 7.4pt, fill: luma(90))[#alt]
    ],
    ram, yol, cpu,
  )
]

#let ozet-yol(renk, paketler, etiket, etiket-renk) = block(width: 100%)[
  #block(width: 100%, height: 30pt)[
    #place(horizon + left, line(length: 100% - 8pt, stroke: 2.2pt + luma(170)))
    #place(horizon + right, text(size: 9pt, fill: luma(130))[▶])
    #align(horizon + center, stack(dir: ltr, spacing: paketler.at(0), ..paketler.slice(1)))
  ]
  #align(center, text(size: 7pt, weight: "bold", fill: etiket-renk)[#etiket])
]

#let ozet-olcer(renk, oran, ust, alt) = block(width: 100%)[
  #align(center, text(size: 7.4pt, weight: "bold", fill: renk.darken(25%))[#ust])
  #v(3pt)
  #block(width: 100%, radius: 3pt, clip: true, stroke: 0.6pt + luma(190))[
    #grid(
      columns: (oran, 1fr),
      rect(width: 100%, height: 8pt, fill: renk, stroke: none),
      rect(width: 100%, height: 8pt, fill: luma(232), stroke: none),
    )
  ]
  #v(2pt)
  #align(center, text(size: 6.8pt, fill: luma(100))[#alt])
]

#let ozet-ram(renk, dolu, bos, yazi) = block(width: 100%)[
  #align(center)[
    #grid(
      columns: (7pt,) * 6, gutter: 2pt,
      ..range(dolu).map(_ => ozet-bayt(renk)),
      ..range(bos).map(_ => ozet-bayt(rgb("#16a34a"), dolu: false)),
    )
  ]
  #v(3pt)
  #align(center, text(size: 7.2pt, weight: "bold", fill: renk.darken(25%))[#yazi])
]


=== Bellek Yönetimi, RAM ve İşlemcinin İlişkisi

#align(center)[
#image("/02_Files/Unite_02_Degiskenler_ve_Bellek/images/bellek-yönetimi-ve-CPU-Performansi.jpg", width: 92%)
]

Program yazmaya başlarken aklımıza şu soru gelebilir: _"Bilgisayarımızda gigabaytlarca (GB) RAM varken, bir değişkenin bellekte 1 bayt mı yoksa 4 bayt mı yer kapladığını neden dert edelim? Her şeyi en geniş veri türüyle tanımlasak ne fark eder?"_\
Bu sorunun cevabı, bilgisayar donanımının çalışma biçiminde gizlidir. Bilgisayar yalnızca verilerin saklandığı pasif bir depo değildir; verileri sürekli taşıyan ve işleyen dinamik bir fabrikadır. Tanımladığımız her değişken üzerinde işlem yapılacağı zaman *RAM (Ana Bellek)*, *Veri Yolu (Data Bus)* ve *İşlemci (CPU)* arasında yoğun bir bilgi trafiği başlar.

#not_block(title: "Altın Kural:", width: 100%, boyut: 9.4pt)[
  Doğru veri türüyle yapılan bellek yönetimi hem RAM’de tasarruf sağlar hem de işlemcinin hızını artırır!
]

==== Donanım Üçlüsü: RAM, Veri Yolu ve İşlemci

Bilgisayarda bir hesaplama yapılırken üç temel donanım birimi birlikte çalışır:
- *RAM (Ana Bellek):* Verilerin ve değişkenlerin elektrik kesilene kadar geçici olarak saklandığı alandır. RAM tek başına hesaplama yapamaz; yalnızca değerleri muhafaza eder.
- *Veri Yolu (Data Bus):* RAM ile işlemciyi birbirine bağlayan fiziksel iletken hatlardır (dijital bilgi otoyolu). Veriler bitler ve baytlar halinde bu hatlardan akar.
- *İşlemci (CPU):* Bilgisayarın beynidir. İçindeki *Aritmetik ve Mantık Birimi (ALU)* ile hesaplamaları yapar. Ancak işlemcinin içinde büyük miktarda veriyi saklayacak alan (yazmaçlar dışında) yoktur; bu yüzden her veriyi RAM'den çağırmak zorundadır.


#block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: 1pt + rgb("#cbd5e1"),
  radius: 6pt,
  inset: 10pt,
  breakable: false,
)[
  #align(center)[#text(weight: "bold", size: 10pt, fill: rgb("#16325c"))[Donanım Mimarisi: RAM, Veri Yolu ve İşlemci Arasındaki Veri Akışı]]
  #esit-grid(
    columns: (1.3fr, 1.4fr, 1.3fr),
    gutter: 8pt,
    // SOL: RAM KUTUSU
    h => block(
      width: 100%,
      height: h,
      fill: white,
      stroke: 1pt + rgb("#15803d"),
      radius: 4pt,
      clip: true,
      inset: 0pt,
    )[
      #block(width: 100%, fill: rgb("#15803d"), inset: (y: 5pt), below: 0pt, align(center, text(fill: white, weight: "bold", size: 9pt)[RAM (Ana Bellek)]))
      #pad(x: 6pt, top: 11pt, bottom: 6pt)[
        #set text(size: 7.8pt)
        #rect(width: 100%, fill: rgb("#f0fdf4"), stroke: 0.5pt + rgb("#86efac"), radius: 2pt, inset: 5pt)[
          #grid(columns: (auto, 1fr), gutter: 4pt, [0x1000:], [*a = 7* (2 Bayt)])
        ]
        #v(3pt)
        #rect(width: 100%, fill: rgb("#f0fdf4"), stroke: 0.5pt + rgb("#86efac"), radius: 2pt, inset: 5pt)[
          #grid(columns: (auto, 1fr), gutter: 4pt, [0x1002:], [*b = 2* (2 Bayt)])
        ]
        #v(3pt)
        #rect(width: 100%, fill: rgb("#ecfdf5"), stroke: 0.5pt + rgb("#a7f3d0"), radius: 2pt, inset: 5pt)[
          #grid(columns: (auto, 1fr), gutter: 4pt, [0x1004:], [*sonuc = 9* (2 Bayt)])
        ]
        #v(6pt)
        #v(1fr)
        #align(center, text(size: 6.8pt, fill: luma(120))[Verilerin Saklandığı Adresler])
      ]
    ],
    // ORTA: VERİ YOLU
    h => block(
      width: 100%,
      height: h,
      fill: rgb("#f1f5f9"),
      stroke: 1pt + rgb("#94a3b8"),
      radius: 4pt,
      inset: 6pt,
    )[
      #align(center)[
        #text(weight: "bold", size: 8.2pt, fill: rgb("#334155"))[VERİ YOLU (Data Bus)] \
        #text(size: 6.8pt, fill: luma(100))[Bilgi İletim Otoyolu]
        #v(5pt)
      ]
      #v(1fr)
      #block(
        width: 100%,
        fill: rgb("#dbeafe"),
        stroke: 0.8pt + rgb("#3b82f6"),
        radius: 3pt,
        inset: 4pt,
      )[
        #align(center)[
          #text(size: 7.4pt, weight: "bold", fill: rgb("#1d4ed8"))[1.Oku: Değerleri Al $stretch(arrow.r.long, size: #30pt)$] \
          #text(size: 6.5pt, fill: rgb("#1e40af"))[a ve b İşlemciye Taşınır]
        ]
      ]
      #v(2pt)
      #block(
        width: 100%,
        fill: rgb("#dcfce7"),
        stroke: 0.8pt + rgb("#22c55e"),
        radius: 3pt,
        inset: 4pt,
      )[
        #align(center)[
          #text(size: 7.4pt, weight: "bold", fill: rgb("#15803d"))[$stretch(arrow.l.long, size: #30pt)$ 3.Yaz: Sonucu Kaydet] \
          #text(size: 6.5pt, fill: rgb("#166534"))[sonuc RAM'e Geri Yazılır]
        ]
      ]
      #v(1fr)
    ],
    // SAĞ: İŞLEMCİ KUTUSU
    h => block(
      width: 100%,
      height: h,
      fill: white,
      stroke: 1pt + rgb("#1e3a8a"),
      radius: 4pt,
      clip: true,
      inset: 0pt,
    )[
      #block(width: 100%, fill: rgb("#1e3a8a"), inset: (y: 5pt), below: 0pt, align(center, text(fill: white, weight: "bold", size: 9pt)[İŞLEMCİ (CPU)]))
      #pad(x: 6pt, top: 11pt, bottom: 6pt)[
        #set text(size: 7.8pt)
        #block(
          width: 100%,
          fill: rgb("#eff6ff"),
          stroke: 0.5pt + rgb("#93c5fd"),
          radius: 2pt,
          inset: 4pt,
        )[
          #align(center)[
            #text(weight: "bold", size: 7.8pt, fill: rgb("#1e40af"))[ALU (Aritmetik Birim)] \
            #v(2pt)
            #text(size: 8pt, weight: "bold", fill: rgb("#dc2626"))[2.İşle: 7 + 2 = 9]
          ]
        ]
        #v(4pt)
        #block(
          width: 100%,
          fill: rgb("#f8fafc"),
          stroke: 0.5pt + rgb("#cbd5e1"),
          radius: 2pt,
          inset: 5pt,
        )[
          #align(center, text(size: 6.8pt, fill: luma(100))[Yazmaçlar (Hızlı Kayıtçılar)])
        ]
        #v(1fr)
        #align(center, text(size: 6.8pt, fill: luma(120))[Hesaplamanın Yapıldığı Beyin])
      ]
    ],
  )
]

==== Somut Örnek ve Kanıt: Aynı İşlem, İki Farklı Veri Türü!

Aşağıda iki farklı programcının yazdığı kodu inceleyelim. İki program da aynı iki tam sayıyı ($7$ ve $2$) toplayıp $9$ sonucunu bulmaktadır:

#esit-grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  // SOL KART: INT
  h => block(
    width: 100%,
    height: h,
    fill: white,
    stroke: 1pt + rgb("#93c5fd"),
    radius: 6pt,
    clip: true,
    inset: 0pt,
    breakable: false,
  )[
    #block(
      width: 100%,
      fill: rgb("#dbeafe"),
      inset: (x: 8pt, y: 5pt),
      below: 0pt,
      grid(
        columns: (1fr, auto),
        text(weight: "bold", size: 9.5pt, fill: rgb("#1e40af"))[Doğru Seçim: int (2 Bayt)],
        text(size: 8pt, weight: "bold", fill: rgb("#15803d"))[✓ Verimli],
      )
    )
    #pad(x: 8pt, top: 14pt, bottom: 8pt)[
      #kod-blok(width: 100%, satir-no: false)[```cpp
int a = 7;
int b = 2;
int sonuc = a + b;
```]
      #v(4pt)
      #set text(size: 8.2pt)
      - *RAM Tüketimi:* 3 değişken $times$ 2 Bayt = *Toplam 6 Bayt*.
      - *Veri Yolu Trafiği:* 4 bayt okunur (a, b) + 2 bayt yazılır (sonuc) = *6 Bayt taşınır*.
      - *İşlemci Eforu:* Tam sayı toplama işlemi ALU biriminin ana işidir. Donanımsal olarak *1 saat vuruşunda (çevrim)* hesaplanır.
      #v(8pt)
      #v(1fr)
      #block(width: 100%, fill: rgb("#f0fdf4"), stroke: 0.5pt + rgb("#86efac"), radius: 3pt, inset: 5pt)[
        #text(weight: "bold", size: 8pt, fill: rgb("#166534"))[Sonuç:] Az bellek, açık veri yolu, maksimum işlemci hızı!
      ]
    ]
  ],
  // SAĞ KART: FLOAT
  h => block(
    width: 100%,
    height: h,
    fill: white,
    stroke: 1pt + rgb("#fed7aa"),
    radius: 6pt,
    clip: true,
    inset: 0pt,
    breakable: false,
  )[
    #block(
      width: 100%,
      fill: rgb("#ffedd5"),
      inset: (x: 8pt, y: 5pt),
      below: 0pt,
      grid(
        columns: (1fr, auto),
        text(weight: "bold", size: 9.5pt, fill: rgb("#9a3412"))[Gereksiz Seçim: float (4 Bayt)],
        text(size: 8pt, weight: "bold", fill: rgb("#b91c1c"))[✗ İsraf ve Yavaşlık],
      )
    )
    #pad(x: 8pt, top: 14pt, bottom: 8pt)[
      #kod-blok(width: 100%, satir-no: false)[```cpp
float a = 7;
float b = 2;
float sonuc = a + b;
```]
      #v(4pt)
      #set text(size: 8.2pt)
      - *RAM Tüketimi:* 3 değişken $times$ 4 Bayt = *Toplam 12 Bayt* (Tam 2 katı!).
      - *Veri Yolu Trafiği:* 8 bayt okunur + 4 bayt yazılır = *12 Bayt taşınır* (2 kat trafik!).
      - *İşlemci Eforu:* Ondalıklı sayılarda işlemci basamakları hesaplamak için *onlarca çevrim* harcar.
      #v(8pt)
      #v(1fr)
      #block(width: 100%, fill: rgb("#fef2f2"), stroke: 0.5pt + rgb("#fca5a5"), radius: 3pt, inset: 5pt)[
        #text(weight: "bold", size: 8pt, fill: rgb("#991b1b"))[Sonuç:] RAM israfı, veri yolu tıkanıklığı, geciken işlem!
      ]
    ]
  ],
)


==== Karşılaştırma ve Donanım Etkisi

#[
  #set par(
    justify: false
  )
#icerik-tablo(
  tablo_baslik: [Aynı Toplama İşleminde "int" ve "float" Türlerinin Donanım Etkisi],
  sutunlar: (9em, 10em, 9em, auto),
  sutun_basliklari: ([İncelenen Kriter], [`int` (Doğru Tercih)], [`float` (Gereksiz Tercih)], [Sisteme ve Performansa Etkisi]),
  hucre_bosluk: (x: 6pt, y: 6.5pt),
  boyut: 9.2pt,
  sutun_baslik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon),
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, left + horizon),
  [*RAM Alanı*], [6 Bayt], [12 Bayt], [*%50 Bellek Tasarrufu:* RAM'de diğer programlara ve değişkenlere daha fazla yer kalır.],
  [*Veri Yolu Trafiği*], [6 Bayt taşınır], [12 Bayt taşınır], [*2 Kat Daha Az Trafik:* Veri yollarındaki yoğunluk ve bekleme süresi yarıya iner.],  
)
]

#not_block(title: "", boyut: 9.8pt, width: 100%)[
  *Doğru veri türüyle yapılan bellek yönetimi hem RAM’de tasarruf sağlar hem de işlemcinin hızını artırır!*\
  İyi bir programcı, yazdığı kodun yalnızca ekranda doğru sonuç vermesini değil; arka planda bilgisayar donanımını en verimli şekilde kullanmasını da sağlar. İhtiyaçtan büyük seçilen her veri türü, RAM ile işlemci arasındaki veri yollarında gereksiz bilgi trafiği yaratır ve işlem süresini uzatır. Doğru bellek yönetimi ise taşınan veri boyutunu küçülterek işlemcinin veriyi çok daha hızlı okuyup işlemesini sağlar.
]


=== Tür Dönüşümü (Type Conversion / Type Casting)
Bilgisayarların bellekteki verileri türlerine göre farklı formatlarda sakladığını gördük. Bir verinin türünü başka bir türe çevirme işlemine *tür dönüşümü* denir. Bir veri tipi farklı bir veri tipine dönüştürüldüğünde bu verinin RAM'de kapladığı alan da değişebilir.

==== Kullanıcı Girişlerinin Sayıya Dönüştürülmesi (Metin $->$ Sayı)
Klavyeden girilen tüm veriler, sisteme ilk olarak karakter dizisi (metin / `str`) biçiminde alınır. Kullanıcı klavyeden *`25`* girdiğinde sisteme *`"25"`* metni gelir. Karakter tabanlı bir veriyle doğrudan aritmetik işlem yapılamaz; bu değerlerin matematiksel işlemlerde kullanılabilmesi için *`int`* veya *`float`* gibi uygun bir sayısal veri tipine dönüştürülmesi gerekir.



#kod-cikti(baslik: [Tam Sayı Girişi Örneği])[
  ```python
puan = int(input("Puan Giriniz: "))

print(puan)
print(type(puan))
```
][
```
Puan Giriniz: 50
50
<class 'int'>
```
]

Python'da *`input()`* fonksiyonu klavyeden veri almak için kullanılır. *`input()`* fonksiyonu girilen veriyi metin (*`string`*) olarak döndürür. Bu metinsel değerin matematiksel hesaplamalarda veya karşılaştırmalarda kullanılabilmesi için *`int()`* fonksiyonu ile tam sayıya dönüştürülmesi şarttır.

#align(center)[
#kod-satiri(no:0, size:12pt,weight: "semibold")[
           ```Python
          puan = int(input("Puan Giriniz: "))
          ```
]
]

Bu satır *içten dışa* doğru: önce en içteki *`input()`*, sonra onu saran *`int()`*, en son da atama (`=`) operatörü çalışır.

#align(center)[
#block(
  inset: 10pt,
  radius: 4pt,
  stroke: 1pt + rgb("#d0d7de"),
  width: 75%
)[
  #align(center)[
  #islem-aciklama(
    on: "puan = ",
    degisken: "int",
    ara: "(",
    ifade: "input(\"Puan Giriniz: \")",
    son: ")",
    deger: "\"50\"",
    boyut: 15pt,
  )
  ]
]
]
      
#text(size: 10pt, weight: "semibold")[Adım 1: `input()` çalışır ve `int()` fonksiyonuna değer döner]\
Kullanıcı klavyeden *`50`* yazıp Enter'a basar. *`input()`* fonksiyonu bu değeri *metin* olarak döndürür; *`"50"`* olur.\ Bu değer, dıştaki *`int()`* fonksiyonuna gider.

#align(center)[
#block(
  inset: 10pt,
  radius: 4pt,
  stroke: 1pt + rgb("#d0d7de"),
  width: 75%
)[
  #align(center)[
  #islem-aciklama(
    degisken: "puan",
    ifade: "int(\"50\")",
    deger: "50",
    boyut: 15pt,
  )
  ]
]
]

#text(size: 10pt, weight: "semibold")[Adım 2: `int()` çalışır ve sonuç `puan` değişkenine atanır]\
*`input()`* fonksiyonu metin *`"50"`* değerini döndürür. *`int()`* fonksiyonu *`"50"`* metnini tam sayıya çevirir ve *`50`* değeri *`puan`* değişkenine atanır.

Dileyenler bu işlemi tek satırda iç içe yapmak yerine, önce veriyi bir değişkene metin olarak alıp ardından ikinci bir satırda *`int()`* veya *`float()`* fonksiyonuyla sayıya dönüştürerek iki aşamada da gerçekleştirebilir. Fakat bu tek satır kod yazmaya göre daha uzundur.

#kod-blok(width: 100%)[
    ```Python
veri = input("Puan Giriniz: ")  # 1. Aşama: Metin olarak alındı ("50")
puan = int(veri)                # 2. Aşama: Tam sayıya dönüştürüldü (50)
    ```
]

#kod-cikti(
  columns: (30em,auto), 
  baslik: [Kullanıcı girişlerinin #underline(stroke: 1.25pt, offset: 2pt)[metin] türünden \ #underline(stroke: 1.25pt, offset: 2pt)[float] tipine dönüşümü yapılır #v(1.5em)], baslik-yeri: "sag")[
```Python
# Kullanıcı girişleri metin olarak alınır
birinci_sayi = input("Birinci Sayıyı Girin: ")
ikinci_sayi = input("İkinci Sayıyı Girin: ")

# Girilen 2 değişken float türüne dönüştürülür
birinci_sayi = float(birinci_sayi)
ikinci_sayi = float(ikinci_sayi)


bolum = birinci_sayi / ikinci_sayi
print("Bölüm:", bolum)
```
][
```text
Birinci Sayıyı Girin: 1.2
İkinci Sayıyı Girin: 1.8
Bölüm: 1.2
```
]

==== Otomatik (Örtük / Implicit) Dönüşüm:
Farklı türler aynı matematiksel işleme girdiğinde, veri kaybını önlemek için küçük tür otomatik olarak daha geniş ve kapsayıcı olan türe yükseltilir:

// #v(1em)

#let renk-int = rgb("#2b6cb0")
#let renk-float = rgb("#c05621")
#let mono-font = "DejaVu Sans Mono" // Kod bloğunuzda kullandığınız monospace fontu yazın

// Tip adını renkli rozet olarak gösterir
#let rozet(metin, renk) = box(
  fill: renk.lighten(85%),
  stroke: 0.7pt + renk,
  radius: 3pt,
  inset: (x: 5pt, y: 3pt),
  text(font: mono-font, size: 0.9em, fill: renk.darken(20%), metin),
)

// Tek bir satır: int <op> float -> float
#let donusum-satiri(op) = (
  rozet("int", renk-int),
  text(font: mono-font, weight: "bold", size: 1.1em, op),
  rozet("float", renk-float),
  $->$,
  rozet("float", renk-float),
)

// Dört işlemi tek kartta toplar
#let donusum-karti = block(
  fill: luma(250),
  stroke: 0.7pt + luma(200),
  radius: 5pt,
  inset: 10pt,
  grid(
    columns: 5,
    column-gutter: 6pt,
    row-gutter: 9pt,
    align: horizon + center,
    ..("+", "-", "*", "/").map(donusum-satiri).flatten(),
  ),
)

#grid(
  columns: (auto, auto),
  gutter: 5pt,
  align: horizon + center,
    donusum-karti,
  kod-blok(width: 100%)[
  ```Python
adet = 5            # int türünde

birim_fiyat = 2.5   # float türünde

# Python arka planda 'adet' değerini 5.0 yapar
toplam_tutar = adet * birim_fiyat # 5.0 * 2.5 = 12.5(float)

print(toplam_tutar) # Çıktı: 12.5
  ```]
)

#not_block()[Tam bölünen sayılarda bile sonuç `float` türüne dönüşür]
#kod-blok(width: 100%)[
  ```python
  print(10 / 4)           # 2.5
  print(10 / 5)           # 2.0   (2 değil!)
  ```
]


#import "/02_Files/Unite_03_Operatorler/diagrams/bolme-islemi.typ": *
#import "/02_Files/Unite_03_Operatorler/diagrams/degisken_guncelleme_satir_1.typ": degisken_guncelleme_satir_1
#import "/02_Files/Unite_03_Operatorler/diagrams/degisken_guncelleme_satir_2.typ": degisken_guncelleme_satir_2

// #show: conf

== Operatörler
*Operatör*, bir veya birden fazla değer üzerinde *matematiksel*, *karşılaştırma* veya *mantıksal* işlemler yürüterek sonuç üreten *sembol* ya da *anahtar kelimelerdir*. Operatörün üzerinde işlem yaptığı değerlere veya değişkenlere *operand* (işlenen) denir.

#align(center)[
#grid(
    columns: (auto, auto, auto),
    gutter: 20pt,
    align: horizon,
    [#text(size:11pt, weight: "semibold")[
      #kod-blok()[
  ```python
  sonuc = 5 + 3
  ```]
    ]
  ],      
  align(left)[
- *`5`* ve *`3`* → *operand* (işlenen değerler)
- *`+`* → *operatör* (işlemi yapan sembol)
]
,
  align(left)[
- *`=`* → *atama operatörü* (sonucu `sonuc` değişkenine yerleştirir)]
)]

#icerik-tablo(
  tablo_baslik: "Python'daki operatörleri dört ana grupta inceleyeceğiz",
  sutunlar: (auto, auto, auto),
  sutun_basliklari: ("Grup", "Ne işe yarar?", "Operatörler"),
  sutun_baslik_hizalama: (center + horizon),
  icerik_hizalama: (center + horizon, left + horizon, left + horizon),
  dikey-bosluk: 6pt,
  baslik-boyut: 9pt,
  [*Atama*], [Bir değişkene değer yerleştirir.], [`= += -= *= /= //= %= **=`],
  [*Aritmetik*], [Matematiksel hesap yapar.], [`+ - * / // % **`],
  [*Karşılaştırma*], [İki değeri kıyaslar; sonuç `True` veya `False` olur.], [`== != > < >= <=`],
  [*Mantıksal*], [Koşulları birleştirir veya tersine çevirir.], [`and or not`],
)

=== Atama Operatörleri: Değişken Oluşturma ve Güncelleme
Atama operatörü, sağ tarafındaki değeri veya işlemin sonucunu sol tarafındaki değişkene aktarır. Değişken daha önce tanımlanmamışsa bellekte yeni bir alan açar ve ilk değeri buraya yerleştirir.

#kod-blok(width: 100%)[
  ```python
  yas = 15          # yas değişkeni oluştu, bellekte 15 değeri saklandı
  isim = "Ayşe"     # isim değişkeni oluştu, bellekte "Ayşe" saklandı
  pi_sayisi = 3.14  # pi_sayisi değişkeni oluştu, bellekte 3.14 saklandı
  ```
]

Var olan bir değişkene yeniden değer atandığında, bellekteki eski değerin üzerine yeni değer yazılır.

#kod-cikti(columns: (auto, 9.8em))[
 ```python
puan = 50 # puan oluşturuldu, bellekte 50 değeri saklandı
print("Puan:", puan) # puan'ın gösterdiği 50 değeri bellekten çağrıldı
puan = 75 # puan'ın gösterdiği alana 75 değeri yazıldı (güncellendi)
print("Güncel puan:", puan) # puan'ın gösterdiği 75 değeri bellekten çağrıldı
        ```
][
  ```
  Puan: 50 
  Güncel puan: 75
  ```
]

#grid(
    columns: (19em,auto),
    gutter: 16pt,
    align: horizon,
    [Güncelleme yaparken sağ tarafta değişkenin önceki değeri ile hesaplama yapılır, sonra sonuç değişkene atanır.
    ],
    [
      #kod-blok(width: 100%)[
  ```python
  puan = 50
  puan = puan + 25 # 50 + 25 = 75 hesaplanır, puan'a atanır
  print(sayac)  # 75
  ```
]
    ]
)

  #grid(
    columns: (19em,auto),
    gutter: 16pt,
    align: horizon,
    [Python'da tür bilgisi değere bağlı olduğu için, değişken yeni atanan değerin türünü alır:],
    [
      #kod-blok(width: 100%)[
  ```python
  puan = 50     # int
  puan = 55.43  # artık float
  puan = "elli" # artık str
  ```
]
      ]
    
)
#not_block(title: "Atama Her Zaman Sağdan Sola Çalışır:")[
  Eğer bir hesaplama işlemi yapılıyorsa, önce operatörün sağ tarafı hesaplanır; ardından elde edilen sonuç soldaki değişkene atanır.
]

#align(center)[
*Bellekte Değerin Güncellenmesi*
// #v(0.5em)
]

#degisken_guncelleme_satir_1
#v(6pt)
#degisken_guncelleme_satir_2


=== Aritmetik Operatörler

#icerik-tablo(
  tablo_baslik: "Python Aritmetik Operatörleri: Matematiksel İşlemleri Yapar",
  sutunlar: (auto, auto, auto, auto, auto),
  sutun_basliklari: ("Operatör", "Adı", "Örnek", "Sonuç", "Açıklama"),
  icerik_hizalama: (center + horizon, left + horizon, center + horizon, center + horizon, left + horizon),
  sutun_baslik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  boyut: 10pt,
  dikey-bosluk: 6pt,
  bolunebilir: true,
  [`+`], [Toplama], [`10 + 3`], [`13`], [İki sayıyı toplar.],
  [`-`], [Çıkarma], [`10 - 3`], [`7`], [Soldakinden sağdakini çıkarır.],
  [`*`], [Çarpma], [`10 * 3`], [`30`], [İki sayıyı çarpar.],
  [`/`], [Bölme], [`10 / 4`], [`2.5`], [Sonuç her zaman `float` olur.],
  [`//`], [Tam bölme], [`10 // 4`], [`2`], [Bölümün tam sayı kısmını verir (küsuratı atar).],
  [`%`], [Mod (kalan)], [`10 % 4`], [`2`], [Bölmeden kalanı verir.],
  [`**`], [Üs alma], [`2 ** 3`], [`8`], [Soldaki sayının sağdaki kuvvetini alır.],
)

#kod-cikti(baslik: [Aritmetik operatörlerin sonuçları], baslik-yeri: "sag")[
        ```python
        a = 17
        b = 5

        print("Toplam:", a + b)
        print("Fark:", a - b)
        print("Çarpım:", a * b)
        print("Bölüm:", a / b)
        print("Tam bölüm:", a // b)
        print("Kalan:", a % b)
        ```
][
  ```
  Toplam: 22
  Fark: 12
  Çarpım: 85
  Bölüm: 3.4
  Tam bölüm: 3
  Kalan: 2
  ```
]

==== Tam Bölme, Mod Alma(` // % `)

#block(
    width: 100%,
    stroke: 1pt + rgb("#cbd5e1"),
    radius: 8pt,
    fill: rgb("#ffffff"),
    clip: true,
    breakable: true,
  )[
    // 1) Üst Başlık Bandı
    #block(
      width: 100%,
      fill: rgb("#16325c"),
      inset: (x: 14pt, y: 8pt),
    )[
      #align(center)[
        #text(weight: "bold", size: 11pt, fill: white)[Bölme İşleminin Temel Elemanları (Bölünen, Bölen, Bölüm, Kalan)]
      ]
    ]

    #pad(x: 20pt, top: 10pt, bottom: 5pt)[

      #align(center)[
      #bolme-sekli(17, 5, 3, 2)
      ]

      // Alt Bilgi Bandı: Matematiksel Denklem ve Altın Kural (17 ve 5 ile)
      #block(
        width: 100%,
        fill: rgb("#f1f5f9"),
        stroke: 1pt + rgb("#cbd5e1"),
        radius: 6pt,
        inset: (x: 12pt, y: 3pt),
      )[
        #grid(
          columns: (1.2fr, 1fr),
          gutter: 14pt,
          align: horizon,
          [
            #align(center)[
              #text(size: 8.5pt, weight: "bold", fill: rgb("#475569"))[Bölme İşleminin Matematiksel Sağlaması:]
              // #v(3pt)
              #text(size: 12pt, weight: "bold", fill: rgb("#0f172a"))[
                $ "Bölünen" = ("Bölen" times "Bölüm") + "Kalan" $
              ]
              // #v(2pt)
              #text(size: 10.5pt, fill: rgb("#1d4ed8"), weight: "bold")[
                $ 17 = (5 times 3) + 2 $
              ]
            ]
          ],
          [
            #block(
              fill: white,
              stroke: 1pt + rgb("#e2e8f0"),
              radius: 5pt,
              inset: (x: 10pt, y: 8pt),
            )[
              #text(size: 8pt, weight: "bold", fill: rgb("#0f172a"))[💡 Unutmayınız (Altın Kural):]
              // #v(2pt)
              #text(size: 7.5pt, fill: rgb("#334155"))[
                Bir bölme işleminde *kalan* daima sıfır veya sıfırdan büyük, ancak *bölenden kesinlikle küçük* olmak zorundadır:
              ]
              // #v(3pt)
              #align(center)[
                #text(size: 9.5pt, weight: "bold", fill: rgb("#d97706"))[
                  $ 0 <= "Kalan" < "Bölen" quad (0 <= 2 < 5) $
                ]
              ]
            ]
          ]
        )
      ]
    ]
  ]


#align(center)[
#grid(
  columns: (auto, auto),
  gutter: 3em,
  align: horizon,
  [
    
    #kod-blok()[
      ```Python
      bolum = 17 // 5
      kalan = 17 % 5
      print(f"{bolum=}") # bolum=3
      print(f"{kalan=}") # kalan=2
      ```
    ]
    
  ],
  [
    #python-aciklama(17, 5)
    
  ]
)

]

#icerik-tablo(
  tablo_baslik: "Tam Bölme ve Mod Örnekleri",
  sutunlar: (auto, auto, auto, auto),
  sutun_basliklari: ("Bölünen ve Bölen", [`//` (bölüm)], [`%` (kalan)], "Kontrol"),
  dikey-bosluk: 6pt,
  [`17` ve `5`], [`3`], [`2`], [`3 * 5 + 2 = 17`],
  [`20` ve `4`], [`5`], [`0`], [`5 * 4 + 0 = 20`],
  [`100` ve `30`], [`3`], [`10`], [`3 * 30 + 10 = 100`],
)

#kod-blok(width: 100%)[
  ```python
  # 1) Tek mi çift mi?
  sayi = 7
  print(sayi % 2)    # 1  -> kalan 1 ise sayı tektir
  print(10 % 2)      # 0  -> kalan 0 ise sayı çifttir

  # 2) Bir sayı diğerine tam bölünüyor mu?
  print(15 % 5)      # 0  -> 15, 5'e tam bölünür
  print(15 % 4)      # 3  -> tam bölünmez
  ```
]

#kod-cikti(baslik: [Dakikayı saat ve dakikayı çevirme], baslik-yeri: "sag",columns: (30em,auto))[
```python
toplam_dakika = 135
saat = toplam_dakika // 60
dakika = toplam_dakika % 60
print(saat, "saat", dakika, "dakika")
```
][
```
2 saat 15 dakika
```   
]

==== Üs Alma (`**`)

#kod-blok(width: 100%)[
  ```python
  print(2 ** 3)     # 8       (2 × 2 × 2)
  print(5 ** 2)     # 25
  print(9 ** 0.5)   # 3.0     (karekök almak: 0.5 kuvveti)
  ```


#not_block(title:"Metinlerle `+` ve `*`:")[\ `+` operatörü metinleri birleştirir, `*` operatörü bir metni belirtilen sayı kadar tekrarlar]

#kod-cikti()[
  
        ```python
        ad = "Ali"
        soyad = "Yılmaz"

        print(ad + " " + soyad)
        print("Ha" * 3)
        print("-" * 20)
        ```
][
Ali Yılmaz\
HaHaHa\
#("-" * 20)
]
]



=== Matematik İşleminin Sonucunu Değişkene Atama (Önce İşlem, Sonra Atama)

Programlamada `=` işareti, matematikteki "eşittir" anlamından farklı olarak *atama* anlamında kullanılır. Eşittir operatörünün sağındaki ifade önce hesaplanır; elde edilen sonuç, sol taraftaki değişkene atanır. Yani önce işlem yapılır, sonra sonuç değişkene atanır.

#v(0.5em)
#grid(
  columns: (auto, auto, auto, auto),
  gutter: 8pt,
  align: horizon + left,
  islem-aciklama-cerceve(degisken: "x", ifade: "3 + 5 * 2", deger: "13", boyut: 12pt),
  islem-aciklama-cerceve(degisken: "x", ifade: "3 + 10", deger: "13", boyut: 12pt),
  islem-aciklama-cerceve(degisken: "x", ifade: "13", deger: "13", boyut: 12pt),
  [
    *Örnek 1: x = 3 + 5 \* 2* \
    `x = 3 + 5 * 2` örneğinde\
    `5 * 2 = 10` önce çarpma işlemi yapılır\ 
    `3 + 10 = 13` Ardından toplama yapılır:\
    `x = 13` Son olarak `13` değeri `x` değişkenine atanır.
  ]
)

#v(0.5em)
#grid(
  columns: (auto, auto, auto),
  gutter: 8pt,
  align: horizon + left,
  [
    *Örnek 2: ozkutle = kutle / hacim*
    #kod-blok(width: auto)[
  ```python
  kutle = 100
  hacim = 25

  ozkutle = kutle / hacim
  ```]
  ],
  islem-aciklama-cerceve(degisken: "ozkutle", ifade: "kutle / hacim", deger: "4.0", boyut: 10pt),
  [
    `kutle = 100` ve `hacim = 25` satırlarında değişkenlere değerleri atanır.\ 
    `ozkutle = kutle / hacim` satırında `kutle` ve `hacim` değişkenlerinin değerleri çağrılarak `100 / 25 = 4.0` işlemi yapılır ve sonuç `ozkutle`değişkenine atanır.
  ]
)

#v(0.5em)
#grid(
  columns: (auto, auto, auto),
  gutter: 8pt,
  align: horizon + left,
  [
    *Örnek 3: x = x \* 2 + 3*
    #v(0.5em)
    #align(center)[
    #kod-blok(width: auto)[
  ```python
  x = 5

  x = x * 2 + 3
  ```
]
	]
  ],
  islem-aciklama-cerceve(degisken: "x", ifade: "x * 2 + 3", deger: "13", boyut: 12pt),
  [
    `x = 5` satırıyla `x` değişkenine `5` değeri atanır.\
     `x = x * 2 + 3` satırı ise bir denklem değil, bir atama komutudur. Eşittir operatörünün sağındaki ifade önce hesaplanır; buradaki `x`, değişkenin o anki değeri olan `5`'tir.\
     `5 * 2 + 3 = 13` olduğundan yeni değer `13` olur ve bu değer yine `x` değişkenine atanır.
  ]
)


=== Karşılaştırma Operatörleri
Karşılaştırma operatörleri iki değeri kıyaslar ve sonuç olarak her zaman `True` (doğru) veya `False` (yanlış) üretir. Bu iki değer `bool` (mantıksal) veri türündedir.

#icerik-tablo(
  tablo_baslik: "Python Karşılaştırma Operatörleri",
  sutunlar: (auto, auto, auto, auto, auto),
  sutun_basliklari: ("Operatör", "Anlamı", "Örnek", "Sonuç", "Açıklama"),
  sutun_baslik_hizalama: center,
  icerik_hizalama: (center + horizon, left + horizon, center + horizon, center + horizon, left + horizon),
  dikey-bosluk: 9pt,
  [`==`], [Eşittir], [`5 == 5`], [`True`], [İki değer eşitse `True` olur.],
  [`!=`], [Eşit değildir], [`5 != 3`], [`True`], [İki değer farklıysa `True` olur.],
  [`>`], [Büyüktür], [`7 > 3`], [`True`], [Soldaki, sağdakinden büyükse `True` olur.],
  [`<`], [Küçüktür], [`7 < 3`], [`False`], [Soldaki, sağdakinden küçükse `True` olur.],
  [`>=`], [Büyük eşittir], [`5 >= 5`], [`True`], [Soldaki büyük *veya* eşitse `True` olur.],
  [`<=`], [Küçük eşittir], [`4 <= 3`], [`False`], [Soldaki küçük *veya* eşitse `True` olur.],
)

#kod-cikti(baslik:"Bir sayının çeşitli karşılaştırma sonuçları" )[
        ```python
        sayi = 15

        print(sayi > 10)
        print(sayi == 15)
        print(sayi != 15)
        print(sayi <= 14)
        print(sayi % 2 == 0)
        ```
][
        ```
        True
        True
        False
        False
        False
        ```
]

#not_block()[Karşılaştırmanın sonucu da bir değerdir; bir değişkende saklanabilir:]

#kod-blok(width: 100%)[
  ```python
  yas = 16
  resit_mi = yas >= 18

  print(resit_mi)   # False
  ```
]

#grid(
  columns: (1.25fr, 5fr),
  gutter: 10pt,
  align: horizon,
  not_block(title: "Dikkat: ")[
  `=` ve `==` aynı şey değildir.
],
kod-blok(width: 100%)[
    ```python
    x = 5 # ATAMA: x'e 5 değerini yerleştir
    x == 5  # KARŞILAŞTIRMA: x, 5'e eşit mi? -> True
    ```
  ]

)

*Metinleri Karşılaştırma*
Metinler de karşılaştırılabilir. `==` operatörü büyük/küçük harfe duyarlıdır:

#kod-blok(width: 100%)[
  ```python
  print("elma" == "elma")    # True
  print("elma" == "Elma")    # False  (büyük/küçük harf farklı)
  print("a" < "b")           # True   (alfabetik sıra / karakter kodu)
  print("Z" < "a")           # True   (büyük harf kodları küçük harflerden önce gelir)
  ```
]

*Farklı Türlerin Karşılaştırılması*
#kod-blok(width: 100%)[
  ```python
  print(3 == 3.0)        # True   (int ile float değer olarak eşit)
  print("5" == 5)        # False  (metin ile sayı aynı şey değildir)
  print(True == 1)       # True   (bool türü sayısal olarak 1'e eşittir)
  print("10" > 5)        # TypeError (metin ile sayı büyüklük olarak karşılaştırılamaz)
  ```
]

#not_block(title: "Ondalıklı sayılarda == kullanırken dikkat: ")[
  Bilgisayar ondalıklı sayıları tam kesinlikle saklayamaz. Bu yüzden `float` değerlerin `==` ile karşılaştırılması güvenilir değildir.
]

#kod-blok(width: 100%)[
    ```python
    print(0.1 + 0.2)           # 0.30000000000000004
    print(0.1 + 0.2 == 0.3)    # False
    ```
  ]


=== Mantıksal Operatörler
Mantıksal operatörler, `True` / `False` değerlerini ve karşılaştırma sonuçlarını birleştirmek veya tersine çevirmek için kullanılır. Üç tanedir: `and` (ve), `or` (veya), `not` (değil).

#icerik-tablo(
  tablo_baslik: "Python Mantıksal Operatörleri",
  sutunlar: (auto, auto, auto, 1fr),
  sutun_basliklari: ("Operatör", "Anlamı", "Ne zaman True olur?", "Günlük Hayattan Örnek"),
  icerik_hizalama: (center + horizon, center + horizon, left + horizon, left + horizon),
  dikey-bosluk: 6.6pt,
  boyut: 10pt,
  [`and`], [Ve], [İki koşul da `True` ise.], ["Hava güzel *ve* ödevim bitti ise parka giderim."],
  [`or`], [Veya], [En az bir koşul `True` ise.], ["Param *veya* kartım varsa alışveriş yapabilirim."],
  [`not`], [Değil], [Koşul `False` ise (tersine çevirir).], ["Yağmur yağmıyorsa dışarı çıkarım."],
)

#align(center)[
#block(breakable: false)[
  #align(center)[*Doğruluk Tabloları*#v(-0.5em)]
  #grid(
    columns: (auto, auto, auto, auto),
    gutter: 10pt,
    align: top,
      icerik-tablo(
        tablo_baslik: "and: Hepsi doğru olmalı",
        tablo_baslik_boyut: 8pt,
        sutunlar: (auto, auto, auto),
        dikey-bosluk: 6.5pt,
        boyut: 9pt,
        sutun_basliklari: ("A", "B", [`A and B`]),
        [`True`], [`True`], [*`True`*],
        [`True`], [`False`], [`False`],
        [`False`], [`True`], [`False`],
        [`False`], [`False`], [`False`],
      )
    ,
    icerik-tablo(
        tablo_baslik: "or: Biri doğru olsa yeter",
        tablo_baslik_boyut: 8pt,
        sutunlar: (auto, auto, auto),
        dikey-bosluk: 6.5pt,
        boyut: 9pt,
        sutun_basliklari: ("A", "B", [`A or B`]),
        [`True`], [`True`], [`True`],
        [`True`], [`False`], [`True`],
        [`False`], [`True`], [`True`],
        [`False`], [`False`], [*`False`*],
      )
    ,
    icerik-tablo(
        tablo_baslik: "not:Tersine çevirir",
        tablo_baslik_boyut: 8pt,
        sutunlar: (auto, auto),
        dikey-bosluk: 6.5pt,
        boyut: 9pt,
        sutun_basliklari: ("A", [`not A`]),
        [`True`], [`False`],
        [`False`], [`True`],
      ),
      align(center)[
        
        #text(size:8pt)[*Örnek Kod*]
        #v(-0.5em)
        
        #text(size:8.5pt)[      
        #kod-blok()[
  ```python
  print(True and True)  #True
  print(True and False) #False

  print(False or True) #True
  print(False or False) #False

  print(not True) #False
  print(not False) #True
  ```]
        ]
      ]
  )
]
]

#kod-cikti(baslik: [Karşılaştırma operatörleriyle birlikte kullanım], baslik-yeri: "sag")[
        ```python
        yas = 20
        ehliyet = True

        print(yas >= 18 and ehliyet)
        print(yas < 18 or yas > 60)
        print(not ehliyet)
        ```
][
        ```
        True
        False
        False
        ```
]

*Örnek: Aritmetik ve Mantıksal Koşulların Birlikte Kullanımı*
#v(-0.5em)
#kod-blok(width: 100%)[
  ```python
  sayi = 15
  print(sayi % 3 == 0 and sayi % 5 == 0)   # True  (hem 3'e hem 5'e bölünüyor)
  print(sayi % 2 == 0 or sayi > 10)        # True  (çift değil ama 10'dan büyük)
  ```
]

*Örnek: Adım adım mantıksal ifade*
#v(-0.5em)
#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  align: horizon,
 [
  #kod-blok(width: 100%)[
  ```python
  not_degeri = 65 
  devam = 20
  gecti = not_degeri >= 50 and devam <= 30

  print(gecti)   # True
  ```
]
 ],[
    #kod-blok(width: 100%, satir-no:false)[
  ```python
  # 1) not_degeri >= 50  ->  65 >= 50  ->  True

  # 2) devam <= 30       ->  20 <= 30  ->  True

  # 3) True and True     ->  True
  ```
]
 ]   
)


== Fonksiyonların Kullanımı
"Kod tekrarı; aynı kodun farklı yerlerde yeniden yazılmasıdır. Hata vermez fakat kodun bakımını ve okunmasını zorlaştırır. Bu durumdan kaçınma ilkesine *DRY* (*Don't Repeat Yourself* - Kendini Tekrar Etme) denir."\

Fonksiyonlar kod tekrarını önleyen en temel araçlardandır. Belirli bir görevi yerine getiren kod blokları bir fonksiyon çatısı altında toplanır ve ihtiyaç duyuldukça yalnızca fonksiyonun adı çağrılır. Fonksiyonlar, kendilerine verilen argümanları (girdi değerlerini) işleyerek bir sonuç üretir veya belirli bir görevi yerine getirir.

Aşağıda, kesirli bir sayının virgülden sonraki iki basamağını elde etmek için kullanılan manuel bir mantık gösterilmiştir. Bu işlem için her defasında 5 satır kod yazdığımızı varsayalım. Programın farklı yerlerinde bu işlemi yalnızca üç kez tekrar etmemiz bile 15 satırlık gereksiz bir kod kalabalığı yaratacaktır. Oysa bunun yerine Python'ın hazır `round()` fonksiyonunu kullandığımızda aynı işlem tek bir satıra iner.


// --------------------------------------------

#let ok-asagi = box(text(top-edge: "bounds", bottom-edge: "bounds", sym.arrow.b))

// Üstte kod, ortada ok, altta kod; aralarındaki boşluğu bosluk belirler
#let adim(ust, alt, bosluk: 3pt) = stack(
  dir: ttb,
  spacing: bosluk,
  kod-blok(width: 100%, ust),
  align(center, ok-asagi),
  kod-blok(width: 100%, alt),
)

#block()[
  #set block(spacing: 6pt)
  
=== Fonksiyonları Kullanmanın Yarattığı Fark
#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 10pt,
    align: center,
    adim(
      ```python
sayi = 3.14159
sayi2 = sayi*100
sayi3 = sayi2//1
sayi4 = sayi3/100
print(sayi4)  #3.14
      ```,
      ```python
round(3.14159, 2) #3.14
      ```,
    ),
    adim(
      ```python
sayi = 5.03123
sayi2 = sayi*100
sayi3 = sayi2//1
sayi4 = sayi3/100
print(sayi4)  #5.03
      ```,
      ```python
round(5.03123, 2) #5.03
      ```,
    ),
    adim(
      ```python
sayi = 7.21013
sayi2 = sayi*100
sayi3 = sayi2//1
sayi4 = sayi3/100
print(sayi4)  #7.21
      ```,
      ```python
round(7.21013, 2) #7.21
      ```,
    ),
  )
]


#grid(
  columns: (20em, auto),
  gutter: 5pt,
  align: top,
  [
// *`round()` Fonksiyonunun Kullanımı*
  #block(   
    inset: 10pt,
    radius: 4pt,
    stroke: 1pt + rgb("#d0d7de"),
    width: auto
    )[
#islem-aciklama(degisken: "sonuc", ifade: "round(3.14159, 2)", deger: "3.14", boyut: 12pt)
  ]

  ],
  [
    Yandaki örnekte *`round()`* fonksiyonunun kullanımı gösterilmektedir. Bir fonksiyonu çalıştırmak (*çağırmak*) için fonksiyonun adından hemen sonra parantez açılıp kapatılır: *`round()`*.\ Fonksiyon çağrılırken parantez içerisine yazılan değerlere *argüman* denir. *(`3.14159`):* İşlem yapılacak olan ondalıklı sayıyı, *(`2`):* Bu sayının virgülden sonra kaç basamağa yuvarlanacağını belirtir.
  ]
)
Fonksiyonun kendi içinde hesapladığı sonucu çağrıldığı yere iletmesine *değer döndürme (return)* denir. Yukarıdaki örnekte *`round()`* fonksiyonunun döndürdüğü sonuç, `=` atama operatörü kullanılarak *`sonuc`* isimli değişkene aktarılmıştır.

#icerik-tablo(
  tablo_baslik: "Fonksiyon Kavramları",
  sutunlar: (auto, auto, auto),
  sutun_basliklari: ("Kavram", "Açıklama", "Örnek"),
  icerik_hizalama: (center + horizon, left + horizon, left + horizon),
  sutun_baslik_hizalama: (center + horizon, center + horizon, left + horizon),
  // boyut: 8.5pt,
  dikey-bosluk: 7.2pt,
  [*Fonksiyon çağırma*], text(size:9pt)[Fonksiyonun adını yazıp yanına parantez koyarak çalıştırmak.], [`print()`],
  [*Argüman*], text(size:7.8pt)[Fonksiyonun parantezi içine verilen değer. Birden fazlaysa virgülle ayrılır.], [`round(3.14159, 2)`],
  [*Dönüş değeri*], text(size:8pt)[Fonksiyonun işini bitirince geri verdiği sonuç. Bir değişkene atanabilir.], [`sonuc = round(3.14159, 2)`],
)


#kod-blok(width: 100%)[
  ```python
  sonuc = round(3.14159, 2)   # round fonksiyonu çağrıldı; 3.14159 ve 2 birer argüman
  print(sonuc)                # 3.14
  ```
]

#not_block(title: "Dikkat: ")[
  Parantez olmadan yazılan `print` gibi bir fonksiyon ifadesi fonksiyonu çalıştırmaz.\ Fonksiyonun *çalışması* için `print()` biçiminde parantezle çağrılması gerekir.
]
]


=== Yerleşik (Built-in) Fonksiyonlar
Python'la birlikte hazır gelen fonksiyonlara *yerleşik fonksiyon* denir. Bu konuda göreceğimiz `print()` ve `input()` ile tür dönüşümünde kullandığımız `int()`, `float()` ve `str()` yerleşik fonksiyonlardır.

#icerik-tablo(
  tablo_baslik: "Sık Kullanılan Yerleşik Fonksiyonlar",
  sutunlar: (auto, auto, auto, auto),
  sutun_basliklari: ("Fonksiyon", "Ne yapar?", "Örnek", "Sonuç"),
  icerik_hizalama: (center + horizon, left + horizon, left + horizon, left + horizon),
  sutun_baslik_hizalama: center,
  bolunebilir: true,
  dikey-bosluk: 7pt,
  [`print()`], [Değerleri ekrana yazdırır.], [`print("Merhaba")`], [Ekrana `Merhaba` yazar],
  [`input()`], [Kullanıcıdan klavyeyle veri alır.], [`input("Adınız: ")`], [Yazılan metin],
  [`int()`], [Değeri tam sayıya çevirir.], [`int("25")`], [`25`],
  [`float()`], [Değeri ondalıklı sayıya çevirir.], [`float("2.5")`], [`2.5`],
)

=== input(): Kullanıcıdan Veri Alma
#kod-cikti(baslik: [Kullanıcının adını alıp selamlama])[
  ```python
        ad = input("Adınız nedir? ")

        print("Merhaba", ad)
        print("Tanıştığımıza memnun oldum!")
        ```
][
        ```
        Adınız nedir? Ayşe 
        Merhaba Ayşe
        Tanıştığımıza memnun oldum!
        ```
]

`input()` fonksiyonu program çalışırken klavyeden veri almamızı sağlar. Arka planda üç aşama gerçekleşir:

+ Python `input()` satırına gelince programın akışı *durur*.
+ Kullanıcı klavyeden bir şey yazıp *Enter* tuşuna basana kadar program bekler.
+ Enter'a basılınca yazılan her şey bir *metin (str)* olarak geri verilir ve sol taraftaki değişkene atanır. Program bir alt satırdan devam eder.

Parantez içine yazdığımız metin (`"Adınız nedir? "`) kullanıcıya gösterilen *yönlendirme mesajıdır*. Sonuna bir boşluk bırakmak, kullanıcının yazdığı cevabın mesaja yapışmamasını sağlar.

==== input() Her Zaman Metin Verir
#kod-cikti(baslik: [input Her Zaman Metin Verir])[
  ```python
        yas = input("Yaşınız: ")

        print(type(yas))
        print(yas + yas)
        ```
][
        ```
        Yaşınız: 15
        `<class 'str'>`
        1515
        ```
]

Kullanıcı `15` yazsa bile `input()` bunu sayı olarak değil, `"15"` *metni* olarak verir. Bu, tür dönüşümü konusunda gördüğümüz önemli bir kuraldır:

Metinlerde `+` toplama değil *birleştirme* yaptığı için `"15" + "15"` sonucu `1515` olur. Sayısal işlem yapacaksak `int()` veya `float()` ile dönüştürmemiz gerekir:

#kod-cikti(baslik: "Doğum yılından yaş hesaplama")[
        ```python
        dogum_yili = int(input("Doğum yılınız: "))
        yas = 2026 - dogum_yili

        print("Yaşınız:", yas)
        ```
][
        ```
        Doğum yılınız: 2010
        Yaşınız: 16
        ```
]

#icerik-tablo(
  tablo_baslik: "Girilen Veriye Göre Dönüştürme",
  sutunlar: (auto, auto, auto),
  sutun_basliklari: ("Beklenen veri", "Kullanılacak yazım", "Örnek"),
  icerik_hizalama: (left + horizon, left + horizon, left + horizon),
  sutun_baslik_hizalama: (center + horizon, left + horizon, center + horizon),
  dikey-bosluk: 10pt,
  [Metin (ad, şehir, mesaj)], [`input("...")`], [`sehir = input("Şehir: ")`],
  [Tam sayı (yaş, adet)], [`int(input("..."))`], [`adet = int(input("Adet: "))`],
  [Ondalıklı sayı (not, fiyat, boy)], [`float(input("..."))`], [`boy = float(input("Boy (m): "))`],
)

#not_block(title: "Dikkat: ")[
  Kullanıcı `abc` gibi sayıya çevrilemeyecek bir şey yazarsa `int()` veya `float()` hata verir (`ValueError`) ve program durur. Hata yönetimini ileride göreceğiz; şimdilik kullanıcıdan doğru türde veri girildiğini varsayıyoruz.
]

=== print(): Ekrana Yazdırma
`print()` fonksiyonu, parantez içine verilen değerleri ekrana yazar ve ardından bir alt satıra geçer. Metinler tırnak içinde yazılır; sayılar ve değişkenler tırnaksız yazılır.

#kod-cikti(baslik: [Metin, sayı ve değişken yazdırma], baslik-yeri: "sol")[
   ```python
        print("Merhaba Dünya")
        print(2026)
        print(7 + 3)

        isim = "Ayşe"
        print(isim)
        print("isim")
        ```
][
        ```
        Merhaba Dünya
        2026
        10
        Ayşe
        isim
        ```
]

#not_block(title: "Dikkat: ")[
  `print(isim)` değişkenin içindeki değeri (`Ayşe`) yazdırır. `print("isim")` ise tırnak içindeki metni (`isim`) olduğu gibi yazdırır.
]

#grid(
  columns: (auto,auto),
      gutter: 5pt,
    align: (horizon),
  [Boş `print()` çağrısı ekrana hiçbir şey yazmaz, yalnızca bir satır boşluk bırakır:],
kod-blok(width: 100%)[
  ```python
  print("Birinci satır") # Birinci satır
  print()                #
  print("Üçüncü satır")  # Üçüncü satır
  ```
]
)

=== print() ile Metin ve Değişkenleri Birlikte Yazdırma
Gerçek programlarda çoğu zaman sabit metin ile değişken değerlerini aynı satırda göstermek isteriz. Örneğin `Merhaba Ayşe, 16 yaşındasın.` Bunu yapmanın üç yolu vardır.

==== Virgül (,) ile Yazdırma
`print()` içindeki argümanlar virgülle ayrılır. Python aralarına *otomatik bir boşluk* koyar ve her değeri kendi türüne dokunmadan yazar. Bu yüzden sayı ile metni karıştırmak sorun çıkarmaz.

#kod-cikti(baslik: "Virgül İle Yazdırma", baslik-yeri: "sag")[
        ```python
  ad = "Ayşe"
  yas = 16

  print("Merhaba", ad, "yaşın", yas)
        ```
][
        ```
        Merhaba Ayşe yaşın 16
        ```
]

==== f-string (Formatlı Metin)
Modern ve en okunaklı yöntemdir. Metnin tırnağının hemen önüne *`f`* harfi yazılır; metnin içinde değişkenler *süslü parantez `{ }`* arasına konur. Python çalışırken süslü parantezin içindeki değişkeni değeriyle değiştirir.

#kod-cikti(baslik: [Aynı çıktının f-string ile yazılışı])[
```python
        ad = "Ayşe"
        yas = 16
        print(f"Merhaba {ad}, {yas} yaşındasın.")
        ```
][
        ```
        Merhaba Ayşe, 16 yaşındasın.
        ```
]

f-string'in avantajları:
- Boşlukları ve tırnakları tek tek düşünmeyiz; cümle nasıl görünecekse öyle yazarız.
- Kod, okunduğunda yazdığımız cümleye çok benzer.

#kod-blok(width: 100%)[
  ```python
  # Aynı iş, üç farklı yazım
  ad = "Ayşe"
  yas = 16

  print("Merhaba", ad + ",", yas, "yaşındasın.")        # virgül ve + karışık
  print(f"Merhaba {ad}, {yas} yaşındasın.")             # f-string
  ```
]

#pagebreak()
== Çalışma Soruları

=== Bilgisayar Nedir?

#soru(1, [Bilgisayarlarda elektrik akımını geçirerek veya keserek $1$ ve $0$ değerlerinin oluşmasını sağlayan temel donanım birimi aşağıdakilerden hangisidir?])
#siklar5([Transistör], [Transformatör], [Direnç], [Kondansatör], [Diyot])

#soru(2, [Bir Byte tam olarak kaç bitten oluşur?])
#siklar5([2 bit], [8 bit], [4 bit], [16 bit], [32 bit])

#soru(3, [ASCII tablosunun temel amacı aşağıdakilerden hangisidir?])
#siklar2(
  [Görüntü dosyalarını bellekte sıkıştırmak],
  [İşlemci komutlarının çalışmasını hızlandırmak],
  [Harf ve sembollere sayısal kodlar karşılık getirmek],
  [RAM alanındaki adresleri yönetmek],
  [Python programlama kodlarını makine diline derlemek],
)

#soru(4, [Yazdığımız kaynak kodun tamamını baştan sona okuyup bir bütün halinde makine diline çeviren yazılımlara ne ad verilir?])
#siklar5([Derleyici], [Yorumlayıcı], [Assembler], [Editör], [İşletim Sistemi])

#soru(5, [Bilgisayarın temel görevi aşağıdakilerden hangisidir?])
#siklar2(
  [Verileri depolamak, işlemek ve sonuçları çıktı olarak sunmak],
  [Yalnızca metin yazmak],
  [İnternete bağlanmak],
  [Yalnızca oyun oynamak],
  [Elektrik üretmek],
)

#soru(6, [Kullanıcı tarafından girilen işlenmemiş ham verilere ne ad verilir?])
#siklar5([Çıktı], [Bellek], [Girdi], [Algoritma], [Dosya])

#soru(7, [İşlem sonucunda elde edilen ve kullanıcıya sunulan anlamlı değere ne denir?])
#siklar5([Girdi], [Komut], [Veri yolu], [Program], [Çıktı])

#soru(8, [Aşağıdakilerden hangisi bilgisayarda gerçekleştirilen temel işlemlerden biri değildir?])
#siklar2(
  [Giriş],
  [Programlama],
  [Veri işleme],
  [Veri saklama],
  [Çıkış],
)

#soru(9, [Dış dünyadan gelen verileri elektrik sinyaline çeviren birim hangisidir?])
#siklar5([İşlemci], [Bellek], [Çıkış birimi], [Giriş birimi], [Veri yolu])

#soru(10, [Bellek biriminin görevi aşağıdakilerden hangisidir?])
#siklar2(
  [Verileri, komutları ve ara sonuçları geçici olarak saklamak],
  [Verileri işlemek],
  [Sonuçları ekrana yazmak],
  [Dış dünyadan veri almak],
  [Programları derlemek],
)

#soru(11, [Aritmetiksel ve mantıksal işlemleri yapan birim hangisidir?])
#siklar5([RAM], [Giriş birimi], [İşlemci (CPU)], [Çıkış birimi], [Sabit disk])

#soru(12, [İşlenmiş sonuçları ekran, yazıcı veya hoparlörle kullanıcıya sunan birim hangisidir?])
#siklar5([Giriş birimi], [Bellek], [İşlemci], [Veri yolu], [Çıkış birimi])

#soru(13, [Veri yolu (BUS) ile ilgili aşağıdakilerden hangisi doğrudur?])
#siklar2(
  [Yalnızca elektrik üretir],
  [Birimler arasında veri ve komut taşır],
  [Yalnızca ses iletir],
  [Kalıcı dosyaları saklar],
  [İşlemcinin yerini alır],
)

#soru(14, [`5 + 3` işlemi sırasında giriş biriminden gelen veriler, işlemciye ulaşmadan önce nereye yazılır?])
#siklar5([Sabit diske], [Ekrana], [Yazıcıya], [RAM'e], [Klavyeye])

#soru(15, [RAM ile ilgili aşağıdakilerden hangisi doğrudur?])
#siklar2(
  [Geçicidir, bilgisayar kapanınca içeriği silinir],
  [Kalıcıdır, bilgisayar kapanınca silinmez],
  [Yalnızca program dosyalarını saklar],
  [İşlemciye veri taşır],
  [Ekran çıktısını üretir],
)

#soru(16, [Bilgisayar kapatıldığında kaybolmaması gereken veriler nerede saklanmalıdır?])
#siklar5([RAM'de], [İşlemcide], [Sabit diskte], [Önbellekte], [Veri yolunda])

#soru(17, [Bilgisayarda bilginin en küçük temel veri birimine ............... denir.])

#soru(18, [8 bitin yan yana gelmesiyle oluşan veri birimine ............... adı verilir.])

#soru(19, [Harf ve sembolleri sayısal kodlarla temsil etmek için kullanılan standart tablonun adı ...............'dir.])

#soru(20, [Bir Byte, bilgisayardaki en küçük veri birimidir. #sik_D_Y])

#soru(21, [8 bit bir araya gelerek 1 Byte oluşturur. #sik_D_Y])

=== Değişkenler ve Bellek (RAM)

#soru(22, [Programlamada değişken kullanmanın temel amacı nedir?])
#siklar2(
  [Bilgisayarın ekran çözünürlüğünü dinamik olarak değiştirmek],
  [Yazılan kaynak kod dosyasının boyutunu küçültmek],
  [İnternet bağlantısını otomatik yönetmek],
  [İşlemcinin saat frekansını artırmak],
  [Program çalışırken kullanılacak verileri bellekte bir isimle tutmak],
)

#soru(23, [Programlama dillerinde değişkenlerle ilgili verilen aşağıdaki ifadelerden hangisi *yanlıştır*?])
#siklar2(
  [Değişkenler verileri RAM'de geçici olarak saklar.],
  [Bir değişkene yeni değer atandığında eski değer silinir.],
  [Değişken tanımlanırken veri türüne uygun bellek alanı ayrılır.],
  [Değişken adları bellekteki fiziksel adrese kolay erişim sağlar.],
  [Değişkenler elektrik kesilse dahi veriyi kalıcı olarak korur.],
)

#soru(24, [Temel veri türleri düşünüldüğünde, yalnızca `True` veya `False` değerlerini saklayan ve RAM'de 1 bayt yer kaplayan mantıksal veri türü hangisidir?])
#siklar5([int], [float], [char], [bool], [str])

#soru(25, [İşlemcinin RAM'deki veriye erişmesiyle ilgili aşağıdaki ifadelerden hangisi *doğrudur*?])
#siklar2(
  [RAM, işlemcinin yapacağı tüm hesaplamaları tek başına tamamlar.],
  [İşlemci, RAM'den veriyi veri yoluyla alıp işledikten sonra sonucu belleğe yazar.],
  [Veri yolu yalnızca görüntü verilerini ekrana taşır.],
  [ALU, bilgisayarın kalıcı depolama birimidir.],
  [İşlemci ile RAM arasında veri iletimi olmadan programlar doğrudan çalışır.],
)

#soru(26, [Python'da klavyeden veri almak için kullanılan `input()` fonksiyonu, kullanıcı rakam girse dahi veriyi hangi türde döndürür?])
#siklar5([int], [float], [None], [bool], [str])

#soru(27, [Aşağıdaki değişken adlarından hangisi Python değişken tanımlama kurallarına *aykırıdır*?])
#siklar5([`okul_no`], [`_toplam`], [`ogrenciNotu`], [`1yazili`], [`yas`])

#soru(28, [Aşağıdakilerden hangisi Python'da değişken adı olarak kullanılmaya *uygundur*?])
#siklar5([`ogrenci_no`], [`ogrenci-no`], [`ogrenci no`], [`2ogrenci`], [`class`])

#soru(29, [Python'da bir tam sayı (`int`) ile bir ondalıklı sayı (`float`) aritmetik işleme girdiğinde sonuç hangi veri türünde olur?])
#siklar5([`float`], [`str`], [`int`], [`bool`], [`char`])

#soru(30, [Bilgisayar çalışırken programların ve verilerin geçici olarak tutulduğu ana belleğe ............... adı verilir.])

#soru(31, [Python'da ondalıklı sayıları temsil etmek için kullanılan temel veri türü ...............'tır.])

#soru(32, [Python'da doğru ve yanlış değerlerini temsil eden mantıksal veri türü ...............'tur.])

#soru(33, [Kullanıcıdan metin biçiminde alınan sayısal bir girdiyi tam sayıya çevirmek için ............... fonksiyonu kullanılır.])

#soru(34, [RAM'de tutulan veriler bilgisayar kapatıldığında dahi kalıcı olarak korunur. #box(stroke: 0.5pt + gray, radius: 2pt, inset: (x: 6pt, y: 1.5pt))[ D / Y ]])

#soru(35, [İşlemci, RAM'deki verilere veri yolu üzerinden doğrudan erişebilir. #box(stroke: 0.5pt + gray, radius: 2pt, inset: (x: 6pt, y: 1.5pt))[ D / Y ]])

#soru(36, [Python'da `input()` fonksiyonu kullanıcıdan aldığı veriyi her zaman `int` türünde döndürür. #box(stroke: 0.5pt + gray, radius: 2pt, inset: (x: 6pt, y: 1.5pt))[ D / Y ]])

#soru(37, [`bool` veri türü yalnızca `True` veya `False` mantıksal değerlerinden birini alır. #box(stroke: 0.5pt + gray, radius: 2pt, inset: (x: 6pt, y: 1.5pt))[ D / Y ]])

#soru(38, [`float` veri türü bellekte yalnızca tam sayı değerlerini saklamak için kullanılır. #box(stroke: 0.5pt + gray, radius: 2pt, inset: (x: 6pt, y: 1.5pt))[ D / Y ]])

#soru(39, [Python'da aynı değişkene programın farklı satırlarında farklı türlerde değerler atanabilir. #box(stroke: 0.5pt + gray, radius: 2pt, inset: (x: 6pt, y: 1.5pt))[ D / Y ]])

#soru(40, [Programlamada değişken nedir? Kısaca açıklayınız.])
#cevap-cizgisi(1)

#soru(41, [Bir değişkene yeni bir değer atandığında bellekteki (RAM) eski değere ne olur?])
#cevap-cizgisi(1)

#soru(42, [Python'da `int` ve `float` veri türleri arasındaki temel fark nedir?])
#cevap-cizgisi(1)

#soru(43, [Tüm sayısal verileri `float` olarak saklamak bellek ve işlemci açısından neden uygun değildir?])
#cevap-cizgisi(1)

#soru(44, [Python'da `input()` fonksiyonuyla alınan sayısal bir veri neden doğrudan matematiksel işlemlerde kullanılamaz?])
#cevap-cizgisi(1)

#soru(45, [Metin olarak alınan bir sayıyı matematiksel işleme sokabilmek için hangi fonksiyonlar kullanılır?])
#cevap-cizgisi(1)

#soru(46, [Python'da *`rakam = '5'`* ile *`sayi = 5`* ifadeleri arasındaki temel fark nedir?])
#cevap-cizgisi(2)

#soru(47, [Python'da yazılan *`yas = int(input("Yaşınız: "))`* kod satırında işlemlerin içten dışa çalışma sırasını kısaca açıklayınız.])
#cevap-cizgisi(1)

=== Operatörler

#soru(48, [Python'da iki değerin birbirine eşit olup olmadığını denetlemek (karşılaştırmak) için hangi operatör kullanılır?])
#siklar5([`=`], [`:=`], [`=>`], [`==`], [`!=`])

#soru(49, [Python'da `2 ** 6` üs alma işleminin sonucu kaçtır?])
#siklar5([36], [512], [64], [18], [12])

#soru(50, [Aşağıdakilerden hangisi bir aritmetik operatör *değildir*?])
#siklar5([`+`], [`>=`], [`*`], [`/`], [`-`])

#soru(51, [Python'da `=` atama operatörü, `==` ise eşitlik karşılaştırma operatörüdür. #box(stroke: 0.5pt + gray, radius: 2pt, inset: (x: 6pt, y: 1.5pt))[ D / Y ]])

#soru(52, [Python'da atama operatörü (`=`) ile eşitlik karşılaştırma operatörü (`==`) arasındaki fark nedir?])
#cevap-cizgisi(1)

=== Fonksiyonların Kullanımı

#soru(53, [Python'da bir değişkenin veri türünü öğrenmek için aşağıdaki fonksiyonlardan hangisi kullanılır?])
#siklar5([`len()`], [`print()`], [`round()`], [`input()`], [`type()`])

#soru(54, [Python'da f-string (`f"..."`) kullanımının temel amacı aşağıdakilerden hangisidir?])
#siklar2(
  [Kullanıcıdan parola gibi gizli verileri güvenle almak],
  [Yazılan kodların çalışma süresini ölçmek],
  [Kullanılmayan değişkenleri bellekten otomatik silmek],
  [Sayıları arka planda ikilik sisteme dönüştürmek],
  [Metin içinde değişken değerlerini ve ifadeleri `{}` ile doğrudan biçimlendirmek],
)

#soru(55, [Python'da klavyeden kullanıcı girdisi almak için ............... fonksiyonu kullanılır.])

#soru(56, [Python'da hesaplanan sonuçları ekrana çıktı olarak yazdırmak için ............... fonksiyonu kullanılır.])

#soru(57, [`type()` fonksiyonu bir değişkenin veya değerin veri türünü öğrenmek için kullanılır. #box(stroke: 0.5pt + gray, radius: 2pt, inset: (x: 6pt, y: 1.5pt))[ D / Y ]])

#soru(58, [Programlamada fonksiyon kullanmanın sağladığı en önemli fayda nedir?])
#cevap-cizgisi(1)

#soru(59, [Yazılımda *DRY (Don't Repeat Yourself)* ilkesi ne anlama gelir?])
#cevap-cizgisi(1)

=== Çalışma Soruları Cevapları

#cevap(1, [A], [Transistör])
#cevap(2, [B], [8 bit = 1 Byte ($2^8 = 256$ farklı kombinasyon)])
#cevap(3, [C], [Harf ve sembollere standart sayısal kodlar karşılık getirmek])
#cevap(4, [A], [Derleyici (Compiler)])
#cevap(5, [A], [Verileri depolamak, işlemek ve sonuçları çıktı olarak sunmak.])
#cevap(6, [C], [İşlenmemiş ham verilere girdi denir.])
#cevap(7, [E], [İşlenmiş anlamlı değere çıktı denir.])
#cevap(8, [B], [Programlama, bilgisayarın temel işlemlerinden biri değildir.])
#cevap(9, [D], [Dış dünyadan gelen verileri elektrik sinyaline giriş birimi çevirir.])
#cevap(10, [A], [Bellek birimi verileri, komutları ve ara sonuçları geçici saklar.])
#cevap(11, [C], [Aritmetiksel ve mantıksal işlemleri işlemci (CPU) yapar.])
#cevap(12, [E], [İşlenmiş sonuçları çıkış birimi kullanıcıya sunar.])
#cevap(13, [B], [Veri yolu, birimler arasında veri ve komut taşır.])
#cevap(14, [D], [Girişten gelen veriler işlemciye ulaşmadan önce RAM'e yazılır.])
#cevap(15, [A], [RAM geçicidir; bilgisayar kapanınca içeriği silinir.])
#cevap(16, [C], [Kalıcı veriler sabit diskte saklanır.])
#cevap(17, [Bit], [İkilik sayı sisteminde $0$ veya $1$ değerini alabilen en temel mantıksal veri birimi.])
#cevap(18, [Byte (Bayt)], [8 bitin birleşmesiyle oluşan ve 1 karakter saklamaya yeten veri birimi.])
#cevap(19, [ASCII], [Karakter ve sembolleri standart sayısal kodlarla eşleştiren kodlama tablosu.])
#cevap(20, [Y], [Bilgisayardaki en küçük veri birimi Byte değil, *bittir* (1 Byte = 8 bit).])
#cevap(21, [D], [8 bit bir araya gelerek 1 Byte'lık veri büyüklüğünü meydana getirir.])

#cevap(22, [E], [Verileri bellekte (RAM) adlandırılmış bir alanda tutmak])
#cevap(23, [E], [RAM geçicidir (uçucu); elektrik kesildiğinde değişkenler silinir.])
#cevap(24, [D], [bool (Boolean)])
#cevap(25, [B], [İşlemci veriyi RAM'den veri yoluyla (bus) alır, işler ve sonucu belleğe yazar.])
#cevap(26, [E], [str (metin katarı)])
#cevap(27, [D], [`1yazili` (değişken adları rakamla başlayamaz)])
#cevap(28, [A], [`ogrenci_no` (harfle başlar, boşluk ve özel karakter içermez)])
#cevap(29, [A], [`float` (tam sayı ile ondalıklı sayı işleminde sonuç float olur)])
#cevap(30, [RAM (Ana Bellek)], [Çalışmakta olan program ve verilerin geçici olarak tutulduğu birincil bellek.])
#cevap(31, [float], [Python'da virgüllü / kesirli ondalık sayıları temsil eden veri türü.])
#cevap(32, [bool (Boolean)], [Yalnızca `True` veya `False` değerlerini alabilen mantıksal veri türü.])
#cevap(33, [`int()`], [Metin veya ondalıklı sayıları tam sayı veri türüne dönüştüren fonksiyon.])
#cevap(34, [Y], [RAM uçucu (*volatile*) bellektir; bilgisayar kapandığında içerisindeki veriler tamamen silinir.])
#cevap(35, [D], [İşlemci, RAM üzerindeki bellek adreslerine veri ve adres yolları üzerinden doğrudan erişir.])
#cevap(36, [Y], [`input()` fonksiyonu kullanıcı ne girerse girsin daima metin (*str*) türünde döndürür.])
#cevap(37, [D], [`bool` türü yalnızca `True` ve `False` olmak üzere iki mantıksal değer alır.])
#cevap(38, [Y], [`float` türü kesirli/ondalıklı sayıları saklar; tam sayılar için `int` kullanılır.])
#cevap(39, [D], [Python dinamik bir dildir; bir değişkene farklı satırlarda farklı türde değerler atanabilir.])

#cevap-acikUclu(40, [Değişken; programın çalışması sırasında verilerin bellekte (RAM) geçici olarak tutulduğu alanlara verilen isimdir.])
#cevap-acikUclu(41, [Değişkenin bellekteki eski değeri silinir, yerine yeni atanan değer yazılır.])
#cevap-acikUclu(42, [`int` veri türü tam sayıları (ör. 5, -10), `float` veri türü ise kesirli/ondalıklı sayıları (ör. 3.14, 0.5) temsil eder.])
#cevap-acikUclu(43, [`float` sayılar bellekte tam sayılara göre daha fazla yer kaplar ve işlemciyi gereksiz yere daha çok yorar.])
#cevap-acikUclu(44, [Çünkü `input()` fonksiyonu girilen veriyi sayı olsa dahi her zaman metin (`str`) türünde alır; metinlerle doğrudan aritmetik işlem yapılamaz.])
#cevap-acikUclu(45, [Metni tam sayıya dönüştürmek için `int()`, ondalıklı sayıya dönüştürmek için `float()` fonksiyonu kullanılır.])
#cevap-acikUclu(46, [`'5'` tırnak içinde olduğu için metin (`str`) türündedir ve matematiksel işlem yapılamaz. `5` ise tam sayı (`int`) türündedir ve doğrudan matematiksel işlemlerde kullanılır.])
#cevap-acikUclu(47, [Önce içteki `input()` fonksiyonu çalışarak kullanıcıdan metin alır, ardından dıştaki `int()` fonksiyonu bu metni tam sayıya dönüştürerek `yas` değişkenine atar.])

#cevap(48, [D], [`==` (karşılaştırma operatörüdür; `=` ise atama yapar)])
#cevap(49, [C], [64 ($2^6 = 64$)])
#cevap(50, [B], [`>=` (karşılaştırma operatörüdür)])
#cevap(51, [D], [`=` operatörü değişken ataması yaparken, `==` operatörü eşitlik karşılaştırması yapar.])
#cevap-acikUclu(52, [`=` operatörü bir değişkene değer atamak için kullanılırken, `==` operatörü iki değerin birbirine eşit olup olmadığını denetler (karşılaştırır).])

#cevap(53, [E], [`type()`])
#cevap(54, [E], [Metin içinde değişken ve ifadeleri `{}` ile doğrudan biçimlendirmek])
#cevap(55, [`input()`], [Kullanıcının klavyeden metin girişi yapmasını sağlayan standart fonksiyon.])
#cevap(56, [`print()`], [Ekrana veya konsola çıktı yazdırmak için kullanılan temel Python fonksiyonu.])
#cevap(57, [D], [`type()` fonksiyonu parametre olarak verilen değişkenin veri türünü döndürür.])
#cevap-acikUclu(58, [Aynı kodları tekrar tekrar yazmayı önler (kod tekrarını azaltır) ve programın daha düzenli, bakımı kolay olmasını sağlar.])
#cevap-acikUclu(59, ["Kendini Tekrar Etme" anlamına gelir; aynı kodun veya mantığın program içinde defalarca yazılmaması gerektiğini ifade eder.])

#pagebreak()
== Koşul Yapıları

Programlama dillerinde, belirlenen bir mantıksal koşulun sonucuna — *Doğru (`True`)* veya *Yanlış (`False`)* — göre program akışının farklı dallara ayrılmasını sağlayan kontrol mekanizmalarına *karar yapıları* (koşul yapıları) denir. Python dilinde bu süreç `if`, `elif` ve `else` anahtar kelimeleri ile yönetilir.

=== Programın Akışı: Sıralı Çalışma ve Karar Verme

Şimdiye kadar yazdığımız programlarda komutlar yukarıdan aşağıya doğru, yazıldıkları sırayla çalıştırılıyordu. Bu çalışma biçimine *sıralı çalışma (sequential execution)* denir. Ancak gerçek hayattaki problemlerin neredeyse tamamı duruma göre farklı kararlar vermeyi gerektirir. Örneğin, bir okul sisteminde öğrencinin notu 50 veya üzerindeyse "Geçti", 50'nin altındaysa "Kaldı" sonucuna ancak *koşul yapıları* ile ulaşılabilir.

#kod-cikti(baslik: "Sıralı Akış (Karar Yok)", columns: (30em, auto))[
  ```python
  notu = 45
  print("Not kontrol ediliyor...")
  print("Sınav sonucu: Geçti")
  print("Sınav sonucu: Kaldı")
  ```
][
  ```text
  Not kontrol ediliyor...
  Sınav sonucu: Geçti
  Sınav sonucu: Kaldı
  ```
]

#kod-cikti(baslik: "Koşullu Akış (Karar Var)", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  notu = 45
  print("Not kontrol ediliyor...")
  if notu >= 50:
      print("Sınav sonucu: Geçti")
  else:
      print("Sınav sonucu: Kaldı")
  ```
][
  ```text
  Not kontrol ediliyor...
  Sınav sonucu: Kaldı
  ```
]

#v(0.5em)
#grid(
  columns: (auto, 15em), 
  gutter: 10pt,
  align:  top,
  align(center)[
  *Karar Yapısı Akış Diyagramı*
  #set par(justify: false)
  #let textSize = 8.5pt

  #diagram(
    spacing: (0pt, 24pt),
    edge-stroke: 1pt,
    mark-scale: 65%,

    // Düğümler (sütun 0: Yanlış, sütun 1: orta, sütun 2: Doğru)
    
    cikti((1, 1), text(size: textSize)[Karardan önceki kodlar],width: 110pt),
    karar((1, 2), [*if notu >= 50:*], width: 76pt,height: 35pt),
    girdi((0, 3), text(size: textSize)[Koşul işlemi sonucu\ *`notu >= 50`* = *False* \ ise çalışacak kodlar], width: 89pt),
    girdi((2, 3), text(size: textSize)[Koşul işlemi sonucu\ *`notu >= 50`* = *True* \ ise çalışacak kodlar], width: 89pt),
    birlesim((1, 4)),
    girdi((1, 5), text(size: textSize)[Programın devam eden kodları], width: 140pt),
    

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
],[
  Sıralı akış örneğinde, notu 45 olan bir öğrencinin geçip geçmediğini belirleyecek bir çözüm bulunamıyor. Koşullu akış örneğinde ise öğrencinin kaldığı karar yapıları ile tespit edilebilmektedir. Bu örnekte `if` anahtar kelimesinden sonra gelen `notu >= 50` karşılaştırma işleminin sonucu `True` çıkarsa hemen altındaki kod bloğuna, `False` çıkarsa `else` kelimesinin altındaki bloğa geçilir. Örnekte `notu = 45` olduğu için `notu >= 50` karşılaştırma işleminin sonucu `False` çıkar; böylece `else` bloğu işletilerek ekrana `Sınav sonucu: Kaldı` yazısı yazdırılır.
]

  )

=== Kod Blokları ve Girinti (Indentation) Kuralı

C++, Java, C\# veya JavaScript gibi dillerde bir kod blokunun hangi koşula veya döngüye ait olduğunu belirtmek için süslü parantezler (`{ }`) kullanılır. Python dil mimarisinde ise bu işlem, kod satırlarının başına konulan *girinti (indentation)* ile gerçekleştirilir.

Python yorumlayıcısı, bir kontrol yapısının (`if`, `else`, `elif`, `for`, `while`) başladığını belirten iki nokta (`:`) sembolünü gördüğü andan itibaren bir sonraki satırın içe doğru kaydırılmasını bekler. Standart olarak *4 boşluk* (veya editörde *1 `Tab`* tuşu) kullanılır. Aynı girinti seviyesinde bulunan ardışık tüm satırlar, tek bir mantıksal blok olarak kabul edilir.

#kod-cikti(baslik: "Doğru Girinti Kullanımı", columns: (30em, auto))[
  ```python
  puan = 85
  if puan >= 50:
      print("Tebrikler!")
      print("Dersi geçtiniz.")
  print("Kontrol tamamlandı.")
  ```
][
  ```text
  Tebrikler!
  Dersi geçtiniz.
  Kontrol tamamlandı.
  ```
]


=== if (Eğer) Tek Yönlü Karar Mekanizmaları

En temel karar yapısı `if` (eğer) yapısıdır. Belirtilen koşulun mantıksal sonucu `True` (Doğru) ise `if` bloku altında girintilenmiş olan kod satırları çalıştırılır. Koşul `False` (Yanlış) ise bu blok tamamen atlanır ve program `if` blokunun dışındaki ilk satırdan çalışmaya devam eder.

#grid(
  columns: (41%, 59%),
  gutter: 10pt,
  align: horizon,
  kod-blok(width: auto)[
  ```python
  if kosul:
      # Koşul True ise çalışacak kodlar
  ```
],
[
  Tek yönlü karar mekanizmaları, yalnızca belirli bir şart gerçekleştiğinde ek bir işlem yapılmasını istediğimiz durumlarda kullanılır.
] 
)

// #kod-blok(width: 41%)[
//   ```python
//   if kosul:
//       # Koşul True ise çalışacak kodlar
//   ```
// ]

// Tek yönlü karar mekanizmaları, yalnızca belirli bir şart gerçekleştiğinde ek bir işlem yapılmasını istediğimiz durumlarda kullanılır. Örneğin bir hava durumu uygulamasında sıcaklık 0 derecenin altındaysa don uyarısı verilmesi, değilse herhangi bir uyarı verilmemesi tek yönlü bir karardır.

Örneğin bir hava durumu uygulamasında sıcaklık 0 derecenin altındaysa don uyarısı verilmesi, değilse herhangi bir uyarı verilmemesi tek yönlü bir karardır.

#kod-cikti(baslik: "Koşul Sağlandığında (True)", columns: (30em, auto))[
  ```python
  sicaklik = -3
  if sicaklik < 0:
      print("Dikkat! Don tehlikesi var.")
  print("İyi günler.")
  ```
][
  ```text
  Dikkat! Don tehlikesi var.
  İyi günler.
  ```
]

#kod-cikti(baslik: "Koşul Sağlanmadığında (False)", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  sicaklik = 12
  if sicaklik < 0:
      print("Dikkat! Don tehlikesi var.")
  print("İyi günler.")
  ```
][
  ```text
  İyi günler.
  ```
]

#align(center)[
  *Tek Yönlü Karar Yapısı Akış Diyagramı*
  #set par(justify: false)
  #let textSize = 8.5pt

  #diagram(
    spacing: (30pt, 20pt),
    edge-stroke: 1pt,
    mark-scale: 65%,

    // Düğümler (sütun 0: Yanlış, sütun 1: orta, sütun 2: Doğru)
    islem((1, 1), text(size: textSize)[`sicaklik = -3`], width: 90pt),
    karar((1, 2), [*if sicaklik < 0:*], width: 90pt, height: 35pt),
    cikti((2, 3), text(size: textSize)[`print("Dikkat! Don tehlikesi var.")`], width: 156pt),
    birlesim((1, 4)),
    cikti((1, 5), text(size: textSize)[`print("İyi günler.")`], width: 110pt),

    // Oklar
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (0, 2), (0, 4), (1, 4), "-|>", label: [Yanlış], label-pos: 0.15, label-side: right),
    edge((1, 2), (2, 2), (2, 3), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((2, 3), (2, 4), (1, 4), "-|>"),
    edge((1, 4), (1, 5), "-|>"),
  )
]


#not_block(title: "Hatırlatma:")[
  Koşul ifadesinin sonunda mutlaka iki nokta (`:`) işareti bulunmalıdır. `=` atama operatörü, `==` ise eşitlik karşılaştırma operatörüdür; `if` koşullarında eşitlik kontrolü için daima `==` kullanılır.
]


=== if-else (Eğer-Değilse) Çift Yönlü Karar Mekanizmaları

Bir koşulun sağlanması durumunda bir işlem, sağlanmaması durumunda ise *farklı bir işlem* yapılması gerektiğinde `if-else` yapısı kullanılır.

#grid(
  columns: (42%, 58%),
  gutter: 10pt,
  align: horizon,
  kod-blok(width: 100%)[
  ```python
  if kosul:
      # Koşul True ise çalışacak kodlar
  else:
      # Koşul False ise çalışacak kodlar
  ```
],[
  `else` anahtar kelimesi "aksi halde / değilse" anlamına gelir ve kendi başına bir koşul almaz; çünkü `if` koşulunun `False` olduğu tüm durumları kapsar. `else:` satırı `if` ile aynı girinti hizasında yazılır.
]
)

#kod-cikti(baslik: "Yaş Kontrolü (Reşit / Reşit Değil)", columns: (32em, auto), baslik-yeri: "sag")[
  ```python
  yas = int(input("Yaşınızı giriniz: "))

  if yas >= 18:
      print("Ehliyet başvurusu yapabilirsiniz.")
  else:
      kalan = 18 - yas
      print(f"Başvuru için {kalan} yıl daha beklemelisiniz.")
  ```
][
  ```text
  Yaşınızı giriniz: 15
  Başvuru için 3 yıl daha bekleme...
  ```
]

Kullanıcı `15` girdiğinde `yas >= 18` ifadesi `False` sonucunu üretir. Bu nedenle `if` bloku atlanır ve doğrudan `else` bloku çalıştırılır.

#v(0.5em)
#align(center)[
  *Çift Yönlü Karar Yapısı (if-else) Akış Diyagramı*
  #set par(justify: false)
  #let textSize = 8.5pt

  #diagram(
    spacing: (5pt, 29pt),
    edge-stroke: 1pt,
    mark-scale: 65%,

    // Düğümler (sütun 0: Yanlış, sütun 1: orta, sütun 2: Doğru)
    girdi((1, 1), text(size: textSize)[`yas = int(input("Yaşınızı giriniz: "))`], width: 170pt),
    karar((1, 2), [*if yas >= 18:*], width: 85pt, height: 35pt),
    islem((0, 3), text(size: textSize)[`kalan = 18 - yas`], width: 95pt),
    cikti((0, 4), text(size: textSize)[`print(f"Başvuru için {kalan} yıl daha bek...")`], width: 201pt),
    cikti((2, 3), text(size: textSize)[`print("Ehliyet başvurusu yap...")`], width: 150pt),
    birlesim((1, 5)),

    // Oklar
    edge((1, 1), (1, 2), "-|>"),
    edge((1, 2), (0, 2), (0, 3), "-|>", label: [Yanlış], label-pos: 0.3, label-side: right),
    edge((0, 3), (0, 4), "-|>"),
    edge((0, 4), (0, 5), (1, 5), "-|>"),
    edge((1, 2), (2, 2), (2, 3), "-|>", label: [Doğru], label-pos: 0.3, label-side: left),
    edge((2, 3), (2, 5), (1, 5), "-|>"),
  )
]


=== Örnek Uygulamalar

==== Mod Operatörü ile Karar Verme: Tek-Çift ve Bölünebilme

Bir sayının başka bir sayıya tam bölünüp bölünmediğini anlamak için mod alma operatörü (`%`) kullanılır. İki sayının bölümünden kalan `0` ise sayı tam bölünüyor demektir. Özellikle bir sayının 2'ye bölümünden kalan `0` ise sayı *çift*, aksi halde *tektir*.

#kod-cikti(baslik: "Tek / Çift Sayı Kontrolü", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  sayi = int(input("Bir tam sayı giriniz: "))

  if sayi % 2 == 0:
      print(f"{sayi} bir ÇİFT sayıdır.")
  else:
      print(f"{sayi} bir TEK sayıdır.")
  ```
][
  ```text
  Bir tam sayı giriniz: 17
  17 bir TEK sayıdır.
  ```
]

#kod-cikti(baslik: "5'e Tam Bölünebilme", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  sayi = int(input("Sayı giriniz: "))

  if sayi % 5 == 0:
      print(f"{sayi}, 5'e tam bölünür.")
  else:
      kalan = sayi % 5
      print(f"Tam bölünmez, kalan: {kalan}")
  ```
][
  ```text
  Sayı giriniz: 23
  Tam bölünmez, kalan: 3
  ```
]

==== Büyük / Küçük Harf Duyarlılığı: `.lower()` ve `.upper()`

Python programlama dili büyük/küçük harf duyarlılığına (case-sensitive) sahip bir mimariyle çalışır. Bu durum, bellek düzeyinde `"A"` karakteri ile `"a"` karakterinin tamamen farklı iki veri olarak kabul edilmesi anlamına gelir.

Kullanıcılardan metinsel veri alırken harf duyarlılığından kaynaklanan mantıksal hataları engellemek ve programın kararlılığını korumak için string metotlarından yararlanılır. Kullanıcının klavyeden metni nasıl yazdığından (hepsi büyük, hepsi küçük veya karışık) bağımsız olarak veriyi standart bir forma dönüştürmek amacıyla en sık kullanılan iki metot şunlardır:

- *`.lower()` Metodu:* Uygulandığı metinsel ifadedeki tüm büyük harfleri küçük harfe dönüştürür.
- *`.upper()` Metodu:* Uygulandığı metinsel ifadedeki tüm küçük harfleri büyük harfe dönüştürür.

#kod-cikti(baslik: "Harf Duyarlılığını Önleme", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  cevap = input("Devam edilsin mi? (Evet/Hayır): ")

  # Kullanıcının girdiği metni
  # küçük harfe çevirip karşılaştırıyoruz
  if cevap.lower() == "evet":
      print("İşlem başarıyla onaylandı.")
  else:
      print("İşlem iptal edildi.")
  ```
][
  ```text
  Devam edilsin mi? (Evet/Hayır): EvEt
  İşlem başarıyla onaylandı.
  ```
]

Yukarıdaki örnekte kullanıcı `"EvEt"`, `"EVET"` veya `"evet"` yazsa bile `.lower()` metodu tüm karakterleri `"evet"` biçimine dönüştürdüğü için karşılaştırma tutarlı şekilde `True` sonucunu verir. Benzer şekilde plaka kodu veya sınıf şubesi gibi büyük harf beklenen durumlarda `.upper()` metodu kullanılabilir.


=== if-elif-else Çok Kriterli Karar Mekanizmaları

Birden fazla koşulun sırayla kontrol edilmesi ve yalnızca doğru olan yolun seçilmesi için `if`, `elif` (*else if* kısaltması) ve `else` anahtar kelimeleri kullanılır.

`if-elif-else` yapısı yukarıdan aşağıya doğru doğrusal bir hiyerarşiyle çalışır. Python yorumlayıcısı ilk karşılaştığı `if` koşulunu test eder; eğer ilk koşul yanlış (`False`) ise sırasıyla aşağıdaki `elif` basamaklarını kontrol etmeye başlar. İlk doğru (`True`) olan bloğu çalıştırdığı anda yapının geri kalanına bakmadan çıkış yapar. Koşulların hiçbirinin sağlanmadığı senaryoda ise en altta yer alan `else` bloku devreye girer.

#kod-cikti(baslik: "Not Harf Karşılığı Hesaplama", columns: (30em, auto),baslik-yeri:"sag")[
  ```python
  puan = int(input("Notunuzu giriniz (0-100): "))

  if puan >= 85:
      print("Başarı Durumu: Pekiyi (AA)")
  elif puan >= 70:
      print("Başarı Durumu: İyi (BB)")
  elif puan >= 50:
      print("Başarı Durumu: Orta (CC)")
  else:
      print("Başarı Durumu: Başarısız (FF)")
  ```
][
  ```text
  Notunuzu giriniz (0-100): 76
  Başarı Durumu: İyi (BB)
  ```
]

`if-elif-else` merdiveni kurgulanırken koşulların yazım sırası programın mantıksal kararlılığı açısından kritik bir öneme sahiptir. Yorumlayıcı ilk doğru gördüğü blokta aramayı sonlandırdığı için dar kapsamlı (daha özel) koşulların üst basamaklara, kapsayıcılığı yüksek olan koşulların ise alt basamaklara yazılması gerekir. Aksi takdirde bazı kod blokları hiçbir zaman çalışmayarak *ölü kod (dead code)* hâline gelebilir.

#kod-cikti(baslik: "Hatalı Sıralama (Ölü Kod Riski)", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  puan = 92

  if puan >= 50:
      print("Orta")   # 92 >= 50 True! Burada durur.
  elif puan >= 85:
      print("Pekiyi") # Bu satıra asla ulaşılamaz!
  ```
][
  ```text
  Orta
  ```
]

#kod-cikti(baslik: "Doğru Sıralama (Özelden Genele)", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  puan = 92
  
  if puan >= 85:
      print("Pekiyi") # Önce en dar aralık kontrol edilir.
  elif puan >= 50:
      print("Orta")
  ```
][
  ```text
  Pekiyi
  ```
]


=== İç İçe Koşul Yapıları

Yazılım dünyasında bazı problemlerde bir koşulun kontrol edilebilmesi, kendisinden önceki başka bir koşulun başarıyla gerçekleşmiş olmasına bağlıdır. Bir kontrol yapısının içine (girinti seviyesini bir kademe daha artırarak) yeni bir kontrol yapısı yerleştirilmesine *iç içe (nested) koşul yapısı* adı verilir.

Günlük hayatta ehliyet alma süreci, bu mimariye verilebilecek somut örneklerden biridir. Bir adayın sürücü belgesi alabilmesi için öncelikle 18 yaşını doldurmuş olması şartı aranır. Bu ilk (dış) koşul sağlanmazsa diğer aşamalara geçilmesine izin verilmez ve süreç doğrudan sonlandırılır. Yaş şartı sağlandığında ise adayın karşısına yazılı sınavı geçme ve ardından direksiyon sınavında başarılı olma gibi iç koşullar çıkar.

#kod-cikti(baslik: "Ehliyet Başvuru Kontrolü", columns: (34em, auto),baslik-yeri: "sag")[
  ```python
  yas = int(input("Yaşınız: "))

  if yas >= 18:
      yazili = input("Yazılı sınavı geçtiniz mi? (evet/hayır): ")

      if yazili.lower() == "evet":
          print("Tebrikler, direksiyon sınavına girebilirsiniz!")
      else:
          print("Önce yazılı sınavı geçmelisiniz.")
          
  else:
      print("18 yaşından küçükler başvuru yapamaz.")
  ```
][
  ```text
  Yaşınız: 19
  Yazılı...? (evet/hayır): evet
  Tebrikler, direksiyon sına...
  ```
]

#not_block(title: "Dikkat:")[
  İç içe yapılarda her yeni `if` veya `else` bloku, kendi üstündeki bloktan *4 boşluk daha içeride* yazılmalıdır. Girintiler arttıkça kodun okunması zorlaşabileceği için genellikle 2–3 kademeden daha derin iç içe yapılardan kaçınılır.
]


=== Karşılaştırma ve Mantıksal Operatörlerin Birlikte Kullanımı

Çoklu koşulları tek bir karar satırında birleştirmek için karşılaştırma (ilişkisel) operatörleri (`<`, `>`, `==`, `!=`, `<=`, `>=`) ile mantıksal operatörler (`and`, `or`, `not`) birlikte kullanılır. Böylece karmaşık şartlar tek bir mantıksal sonuca (`True` veya `False`) indirgenir.

#icerik-tablo(
  tablo_baslik: "Mantıksal Operatörlerin Karar Yapılarındaki Rolü",
  sutunlar: (auto, 1fr, auto),
  sutun_basliklari: ("Operatör", "Karar Koşulundaki Anlamı", "Örnek Koşul"),
  icerik_hizalama: (center + horizon, left + horizon, left + horizon),
  sutun_baslik_hizalama: (center + horizon, center + horizon, center + horizon),
  dikey-bosluk: 9pt,
  [*`and`*], [Her iki koşul da `True` ise blok çalışır (VE).], [`yas >= 18 and puan >= 70`],
  [*`or`*], [Koşullardan en az biri `True` ise blok çalışır (VEYA).], [`gun == "Cumartesi" or gun == "Pazar"`],
  [*`not`*], [Koşulun sonucunu tersine çevirir (DEĞİL).], [`not sistem_kilitli`],
)

#kod-cikti(baslik: "Giriş Doğrulama ve İndirim Kontrolü", columns: (31em, auto), baslik-yeri: "sag")[
  ```python
  kullanici = input("Kullanıcı adı: ")
  sifre = input("Şifre: ")

  if kullanici == "admin" and sifre == "1234":
      print("Sisteme giriş başarılı.")
  else:
      print("Kullanıcı adı veya şifre hatalı!")
  ```
][
  ```text
  Kullanıcı adı: admin
  Şifre: 1234
  Sisteme giriş başarılı.
  ```
]

Aynı ifadede hem `and` hem de `or` kullanıldığında işlem önceliği sırası `not` > `and` > `or` şeklindedir. Karışıklığı önlemek ve niyeti açıkça göstermek için parantez `( )` kullanmak en iyi pratiktir:

#kod-cikti(baslik: "İşlem Önceliği", columns: (31em, auto), baslik-yeri: "sag")[
  ```python
  yas = 68
  ogrenci = False

  if yas < 18 or (yas >= 65 and not ogrenci):
      print("İndirimli bilet tanımlandı.")
  ```
][
  ```text
  İndirimli bilet tanımlandı.
  ```
]


=== İç İçe Koşul mu, Mantıksal Operatör mü?

Birçok problem hem iç içe `if` yapılarıyla hem de `and` / `or` mantıksal operatörleriyle çözülebilir. Hangi yaklaşımın seçileceği, *koşullar başarısız olduğunda farklı hata mesajları verilip verilmeyeceğine* ve *kodun okunabilirliğine* bağlıdır.

- *Mantıksal Operatörler (`and`, `or`) Tercih Edilir:* Tüm şartların aynı anda sağlanması veya sağlanmadığında tek bir ortak mesaj verilmesi yeterliyse, tek satırda `and`/`or` kullanmak kodu sadeleştirir ve gereksiz girinti derinliğini önler.
- *İç İçe Koşul Tercih Edilir:* İlk koşulun sonucuna göre kullanıcıdan *yeni bir veri alınacaksa* veya her aşamanın başarısızlık nedeni kullanıcıya *ayrı ayrı bildirilecekse* iç içe yapı daha uygundur.

#kod-cikti(baslik: "Yöntem A: İç İçe Koşul (Ayrı geri bildirim)", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  yas = 20
  bakiye = 50

  if yas >= 18:
      if bakiye >= 100:
          print("Sipariş onaylandı.")
      else:
          print("Bakiyeniz yetersiz.")
  else:
      print("18 yaş sınırı vardır.")
  ```
][
  ```text
  Bakiyeniz yetersiz.
  ```
]

#kod-cikti(baslik: "Yöntem B: Mantıksal Operatör (Ortak karar)", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  yas = 20
  bakiye = 50
  
  if yas >= 18 and bakiye >= 100:
      print("Sipariş onaylandı.")
  else:
      print("Sipariş şartları sağlanmadı.")
  ```
][
  ```text
  Sipariş şartları sağlanmadı.
  ```
]

#not_block(title: "İpucu:")[
  Temiz kod (clean code) ilkelerine göre, eğer iki farklı koşul için ayrı ayrı mesaj vermeniz gerekmiyorsa iç içe `if` yazmak yerine `and` operatörüyle tek bir `if` satırında birleştirmek her zaman daha okunaklıdır.
]


=== Koşul İfadelerinde Okunabilirlik ve Kısa Devre (Short-Circuit) Mantığı

Python, `and` ve `or` operatörlerini içeren mantıksal ifadeleri soldan sağa doğru değerlendirir ve sonucun kesinleştiği anda geri kalan koşulları hiç çalıştırmadan durur. Bu mekanizmaya *kısa devre değerlendirmesi (short-circuit evaluation)* denir.

- *`and` Operatöründe Kısa Devre:* Sol taraftaki ifade `False` ise, sağ taraftaki ifadenin ne olduğuna bakılmaksızın tüm ifade `False` olur; sağ taraf değerlendirilmez.
- *`or` Operatöründe Kısa Devre:* Sol taraftaki ifade `True` ise, sağ taraftaki ifadenin ne olduğuna bakılmaksızın tüm ifade `True` olur; sağ taraf değerlendirilmez.

Kısa devre mantığı hem gereksiz işlemleri önleyerek performans sağlar hem de olası çalışma zamanı hatalarını (örneğin sıfıra bölme hatasını) engellemek için güvenlik kalkanı olarak kullanılır.

#kod-cikti(baslik: [Sıfıra Bölme Hatasını Kısa Devre ile \ Önleme], columns: (31em, auto),baslik-yeri: "sag")[
  ```python
  bolen = int(input("Bölen sayıyı giriniz: "))
  bolunen = 100

  # bolen != 0 False ise sağdaki 
  # (bolunen / bolen) hiç çalışmaz!
  if bolen != 0 and bolunen / bolen > 10:
      print("Bölüm 10'dan büyüktür.")
  else:
      print("Koşul sağlanmadı veya bölen sıfır.")
  ```
][
  ```text
  Bölen sayıyı giriniz: 0
  Koşul sağlanmadı veya bölen sıfır.
  ```
]

Koşul ifadelerinde *okunabilirliği* artırmak için şu kurallara dikkat edilmelidir:
+ *Anlamlı değişken isimleri kullanın:* Karmaşık bir koşulu doğrudan `if` içine yazmak yerine önce açıklayıcı bir `bool` değişkene atamak kodu anlaşılır kılar (örneğin `gecerli_not = 0 <= puan <= 100`).
+ *Zincirleme karşılaştırmalardan yararlanın:* Python'da `puan >= 0 and puan <= 100` yerine matematikteki gibi `0 <= puan <= 100` yazabilirsiniz.
+ *Gereksiz `== True` yazmayın:* `if aktif == True:` yerine doğrudan `if aktif:` yazmak daha sade ve Python'a uygun (Pythonic) bir kullanımdır.


=== Uygulama Soruları

#[
*Soru 1: Pozitif / Negatif Kontrolü*\
#soru_bilgi[Konu: `if`, tek yönlü karar, girinti kuralı · Zorluk: Kolay]

Kullanıcıdan bir tam sayı alın. Sayı `0`'dan büyükse ekrana `"Pozitif sayı girdiniz."` yazdırın. Sayı `0` veya negatifse yalnızca `"Program sona erdi."` mesajını gösterin.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Bir tam sayı giriniz: 14
Pozitif sayı girdiniz.
Program sona erdi.
```
]
]

#[
*Soru 2: Reşitlik Kontrolü*\
#soru_bilgi[Konu: `if-else`, çift yönlü karar · Zorluk: Kolay]

Kullanıcıdan yaşını tam sayı olarak alın. Yaşı 18 veya daha büyükse `"Oy kullanabilirsiniz."`, 18'den küçükse `"Oy kullanmak için X yıl beklemelisiniz."` yazdırın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Yaşınız: 15
Oy kullanmak için 3 yıl beklemelisiniz.
```
]
]

#[
*Soru 3: Tek mi Çift mi?*\
#soru_bilgi[Konu: `%` mod operatörü, `if-else` · Zorluk: Kolay]

Kullanıcıdan alınan tam sayının tek mi yoksa çift mi olduğunu belirleyip ekrana yazdıran programı yazın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Sayı giriniz: 29
29 tek sayıdır.
```
]
]

#block(breakable: false)[
*Soru 4: 3 ve 5'e Bölünebilme*\
#soru_bilgi[Konu: `%` operatörü, `and` mantıksal operatörü, `if-else` · Zorluk: Kolay]

Kullanıcıdan bir tam sayı alın. Sayı hem 3'e hem de 5'e tam bölünüyorsa `"15'in katıdır."`, aksi halde `"15'in katı değildir."` yazdırın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Sayı giriniz: 45
15'in katıdır.
```
]
]

#[
*Soru 5: Komut Doğrulama (Büyük/Küçük Harf Duyarsız)*\
#soru_bilgi[Konu: `.lower()`, `if-else` · Zorluk: Kolay]

Kullanıcıdan `"BAŞLAT"` veya `"DURDUR"` komutunu girmesini isteyin. Kullanıcı harfleri nasıl yazarsa yazsın (`"baslat"`, `"Başlat"` vb. — İngilizce karakter `baslat` kabul edilecek), `"baslat"` ise `"Sistem başlatılıyor..."`, değilse `"Sistem durduruldu."` yazdırın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Komut giriniz (baslat/durdur): BaSlAt
Sistem başlatılıyor...
```
]
]

#[
*Soru 6: Su Sıcaklığına Göre Madde Hâli*\
#soru_bilgi[Konu: `if-elif-else`, çok kriterli karar · Zorluk: Kolay]

Kullanıcıdan suyun sıcaklığını (°C) alın. Sıcaklık 0 veya altındaysa `"Katı (Buz)"`, 100 veya üzerindeyse `"Gaz (Buhar)"`, ikisinin arasındaysa `"Sıvı (Su)"` yazdırın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Sıcaklık (°C): 24
Suyun hâli: Sıvı (Su)
```
]
]

#[
*Soru 7: Kargo Ücreti Hesaplama*\
#soru_bilgi[Konu: `if-elif-else`, koşul sırası · Zorluk: Orta]

Bir e-ticaret sitesinde sepet tutarına göre kargo ücreti şöyledir: 500 TL ve üzeri ücretsiz (0 TL), 200 TL ile 499.99 TL arası 30 TL, 200 TL altı 50 TL. Sepet tutarını alıp toplam ödenecek tutarı yazdırın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Sepet tutarı (TL): 350
Kargo ücreti: 30 TL
Toplam ödeme: 380.00 TL
```
]
]

#[
*Soru 8: İç İçe Koşul ile Sinema Bileti*\
#soru_bilgi[Konu: iç içe `if`, `.lower()` · Zorluk: Orta]

Kullanıcıdan önce yaşını, ardından 18 yaşından küçükse öğrenci olup olmadığını (`evet`/`hayır`) sorun. 18 yaş ve üzeri için bilet 150 TL; 18 yaş altı öğrenciler için 80 TL, öğrenci olmayan 18 yaş altı için 100 TL olarak yazdırın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Yaşınız: 15
Öğrenci misiniz? (evet/hayır): Evet
Bilet ücreti: 80 TL
```
]
]

#[
*Soru 9: Üçgen Oluşturma ve Çeşit Belirleme*\
#soru_bilgi[Konu: karşılaştırma ve mantıksal operatörler (`and`, `or`) · Zorluk: Orta]

Kullanıcıdan `a`, `b`, `c` kenar uzunluklarını alın. Kenarlar pozitifse ve `a + b > c and a + c > b and b + c > a` şartı sağlanıyorsa üçgen oluşabilir. Buna göre `"Üçgen oluşturulabilir."` veya `"Üçgen oluşturulamaz."` yazdırın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
1. kenar: 5
2. kenar: 6
3. kenar: 10
Üçgen oluşturulabilir.
```
]
]

#[
*Soru 10: Güvenli Bölme (Kısa Devre Mantığı)*\
#soru_bilgi[Konu: kısa devre (short-circuit) değerlendirmesi, `and` · Zorluk: Orta]

Kullanıcıdan `bolunen` ve `bolen` tam sayılarını alın. Tek bir `if` satırında kısa devre mantığını kullanarak `bolen != 0` ve `bolunen / bolen >= 2` şartını kontrol edin. Şart sağlanıyorsa bölümü yazdırın, aksi halde `"Bölme yapılamadı veya sonuç 2'den küçük."` mesajını gösterin.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Bölünen: 50
Bölen: 0
Bölme yapılamadı veya sonuç 2'den küçük.
```
]
]

=== Uygulama Soruları Cevapları

*Soru 1: Pozitif / Negatif Kontrolü*
#kod-blok(width: 100%)[
  ```python
  sayi = int(input("Bir tam sayı giriniz: "))
  if sayi > 0:
      print("Pozitif sayı girdiniz.")
  print("Program sona erdi.")
  ```
]

*Soru 2: Reşitlik Kontrolü*
#kod-blok(width: 100%)[
  ```python
  yas = int(input("Yaşınız: "))
  if yas >= 18:
      print("Oy kullanabilirsiniz.")
  else:
      print(f"Oy kullanmak için {18 - yas} yıl beklemelisiniz.")
  ```
]

*Soru 3: Tek mi Çift mi?*
#kod-blok(width: 100%)[
  ```python
  sayi = int(input("Sayı giriniz: "))
  if sayi % 2 == 0:
      print(f"{sayi} çift sayıdır.")
  else:
      print(f"{sayi} tek sayıdır.")
  ```
]

*Soru 4: 3 ve 5'e Bölünebilme*
#kod-blok(width: 100%)[
  ```python
  sayi = int(input("Sayı giriniz: "))
  if sayi % 3 == 0 and sayi % 5 == 0:
      print("15'in katıdır.")
  else:
      print("15'in katı değildir.")
  ```
]

*Soru 5: Komut Doğrulama (Büyük/Küçük Harf Duyarsız)*
#kod-blok(width: 100%)[
  ```python
  komut = input("Komut giriniz (baslat/durdur): ")
  if komut.lower() == "baslat":
      print("Sistem başlatılıyor...")
  else:
      print("Sistem durduruldu.")
  ```
]

*Soru 6: Su Sıcaklığına Göre Madde Hâli*
#kod-blok(width: 100%)[
  ```python
  sicaklik = float(input("Sıcaklık (°C): "))
  if sicaklik <= 0:
      print("Suyun hâli: Katı (Buz)")
  elif sicaklik >= 100:
      print("Suyun hâli: Gaz (Buhar)")
  else:
      print("Suyun hâli: Sıvı (Su)")
  ```
]

#block(breakable: false)[*Soru 7: Kargo Ücreti Hesaplama*
#kod-blok(width: 100%)[
  ```python
  sepet = float(input("Sepet tutarı (TL): "))

  if sepet >= 500:
      kargo = 0
  elif sepet >= 200:
      kargo = 30
  else:
      kargo = 50

  print(f"Kargo ücreti: {kargo} TL")
  print(f"Toplam ödeme: {sepet + kargo:.2f} TL")
  ```
]]

*Soru 8: İç İçe Koşul ile Sinema Bileti*
#kod-blok(width: 100%)[
  ```python
  yas = int(input("Yaşınız: "))
  
  if yas >= 18:
      print("Bilet ücreti: 150 TL")
  else:
      ogrenci = input("Öğrenci misiniz? (evet/hayır): ")
      if ogrenci.lower() == "evet":
          print("Bilet ücreti: 80 TL")
      else:
          print("Bilet ücreti: 100 TL")
  ```
]

*Soru 9: Üçgen Oluşturma ve Çeşit Belirleme*
#kod-blok(width: 100%)[
  ```python
  a = float(input("1. kenar: "))
  b = float(input("2. kenar: "))
  c = float(input("3. kenar: "))

  if a > 0 and b > 0 and c > 0 and (a + b > c and a + c > b and b + c > a):
      print("Üçgen oluşturulabilir.")
  else:
      print("Üçgen oluşturulamaz.")
  ```
]

*Soru 10: Güvenli Bölme (Kısa Devre Mantığı)*
#kod-blok(width: 100%)[
  ```python
  bolunen = int(input("Bölünen: "))
  bolen = int(input("Bölen: "))

  if bolen != 0 and bolunen / bolen >= 2:
      print(f"Sonuç: {bolunen / bolen}")
  else:
      print("Bölme yapılamadı veya sonuç 2'den küçük.")
  ```
]
