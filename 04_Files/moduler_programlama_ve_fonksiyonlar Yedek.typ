#import "/pageGeneralConfig.typ": *
#import "/lib/kod-bloklari.typ": *
#import "/lib/not-block.typ": *

#show: conf

#set document(title: "Modüler Programlama ve Fonksiyonlar")

#align(center)[
  #title()
]

#icindekiler()
#pagebreak(to: "odd")
#counter(page).update(1)
#set page(numbering: "1")

= Modüler Programlama ve Fonksiyonlar

== Fonksiyon Tanımlama ve Veri Akışı

*Fonksiyonlar*; programlama dillerinde belirli bir görevi yerine getirmek üzere yapılandırılmış, tekrar kullanılabilir kod bloklarıdır. Bir fonksiyonun tanımlanması, karmaşık kod yapılarını daha modüler hâle getirirken girdi ve çıktı mekanizmaları sayesinde verinin yazılım içinde düzenli bir şekilde akmasını sağlar. Yazılım mimarisinde işlevselliği artıran bu yapılar, geliştiriciye hem esneklik sunar hem de kodun okunabilirliğini optimize eder.

Modüler programlamada sıfırdan yazılan *kullanıcı tanımlı fonksiyonların (user-defined functions)* yanı sıra Python dil mimarisinin çekirdeğinde hazır olarak bulunan *yerleşik fonksiyonlar (built-in functions)* da mevcuttur. Bu fonksiyonlar, arka planda Python yorumlayıcısı ve işletim sistemi aracılığıyla çok karmaşık veri akışlarını yürütmelerine rağmen yazılımcıya sadece basit bir isim ve parantez `()` yapısıyla sunulurlar. `print()`, `input()` gibi fonksiyonlar Python dilinin yerleşik fonksiyonlarından bazılarıdır.

Python'un yerleşik (`built-in`) fonksiyonları, arka planda çalışan karmaşık kod bloklarını basit bir isim ve parantez `()` arkasına gizleyerek programlama sürecini büyük ölçüde kolaylaştırır. Bazen Python'un içinde, karşılaşılan özel bir ihtiyacı giderecek hazır bir fonksiyon bulunmayabilir. Örneğin kullanıcının sepet tutarına KDV ekleyip net faturayı bulan ya da iki farklı dosyayı birleştirip şifreleyen bir yerleşik komut bulunmaz. Bu durumda Python geliştiricilerinin yaptığı gibi sisteme özel bağımsız fabrikaların (kullanıcı tanımlı fonksiyonlar) inşa edilmesini öğrenme aşamasına geçilir.

=== Kullanıcı Tanımlı Fonksiyonlar

Yazılım projeleri büyüdükçe aynı kod bloklarını (örneğin kullanıcıyı selamlama, yaş hesaplama veya menü gösterme) programın farklı yerlerinde defalarca kullanma ihtiyacı doğar. Bu kodları her defasında kopyalayıp yapıştırmak; kodun boyutunu (şişmesini) artırır, okunabilirliğini düşürür ve bir mantık hatası yapıldığında tüm kopyaların tek tek düzeltilmesini gerektirir. Python programlama dilinde tekrar eden kodları modüler ve sürdürülebilir yapılara dönüştürmek için *fonksiyonlar (functions)* kullanılır.

Fonksiyonlar, belirli bir görevi yerine getirmek üzere adlandırılmış ve gerektiğinde çağrılabilen kod bloklarıdır. Tıpkı modern bir kahve makinesi gibi çalışır: düğmesine basılmadığı sürece çalışmaz (çağırma / tetikleme), içine kahve ve su konulduğunda bunları işler (parametre), bir fincan kahve sunar (`return`). Bazı fonksiyonlar hesaplanan bir değeri `return` ile döndürürken bazıları yalnızca belirli bir işlemi gerçekleştirir.

=== Fonksiyon Tanımlama Standartları (def Anahtar Kelimesi)

Python dünyasında özel fonksiyonlar oluşturulurken `def` (*define* — tanımla) anahtar kelimesi kullanılır. Bu tanımlama yapılırken yazılan programın sorunsuz çalışması ve diğer yazılımcılar tarafından kolayca okunabilmesi için bazı altın kurallara dikkat edilmelidir.

Değişkenlerde olduğu gibi fonksiyon isimleri de Python topluluğunda yaygın kabul gören *PEP 8* stil kılavuzuna uygun olarak `snake_case` notasyonuyla yazılmalıdır. Yani isimler tamamen küçük harflerden oluşmalı ve kelimeler birbirine alt çizgi (`_`) ile bağlanmalıdır. Ayrıca fonksiyon adlarının yaptığı işi açıkça anlatan, kısa ve anlamlı ifadelerden seçilmesi önerilir.

İsimlendirme yapıldıktan hemen sonra, fonksiyonun çalışabilmesi için herhangi bir başlangıç bilgisine (veriye) ihtiyaç duyup duymadığını gösteren parantezler `()` eklenir. Ardından, fonksiyonun yapacağı görevlerin başladığını bilgisayara bildiren iki nokta (`:`) sembolü konulur.

Fonksiyonun içine yazılacak tüm görev satırlarının aynı hizada ve içeriden yazılması gerekir. Python'da bu içeri kaydırma işlemi için standart olarak *4 boşluk* kullanılır.

#not_block(title: "PEP 8 Girinti Uyarısı:")[
  Boşluk tuşu ile `Tab` tuşu kesinlikle birbirine karıştırılmamalıdır. Aksi takdirde Python yorumlayıcısı girinti hatası (`IndentationError`) verir ve kod çalışmaz.
]

PEP 8 stil önerilerine ve girinti kurallarına uygun temel bir fonksiyon tanımlama şablonu aşağıda gösterilmiştir:

#kod-blok(width: 100%)[
```python
# Fonksiyon Tanımlama Şablonu
def fonksiyon_adi(parametre_1, parametre_2):
    # Fonksiyon Gövdesi (4 boşluk girinti disiplini)
    islem_sonucu = parametre_1 + parametre_2
    return islem_sonucu
```
]

#ornek_baslik[Örnek 1: Parametresiz Temel Fonksiyon ve Çağırma (Call)]

Kod-Asistan projesinin başlangıcında kullanıcıyı karşılayan standart selamlama mesajının, kodun içinde defalarca yazılmak yerine merkezî bir fonksiyona dönüştürülmesi ve ihtiyaç anında çağrılması test edilecektir.

#kod-cikti(columns: (62%, 38%))[
  #kod-blok(width: 100%)[
  ```python
  # 1. AŞAMA: Fonksiyonun Tanımlanması
  def asistan_karsilama():
      print("=== Kod-Asistan v1.0 Sistemine Hoş Geldiniz ===")
      print("Siber Güvenlik Protokolleri Aktif.")
      print("-----------------------------------------------")

  # 2. AŞAMA: Fonksiyonun Çağrılması
  # Fonksiyon tanımlandığında kendi kendine çalışmaz.
  # İsmiyle çağrılması (call) gerekir.
  asistan_karsilama()
  asistan_karsilama()
  ```
  ]
][
  #output-box(title: "Terminal Çıktısı")[
  ```text
  === Kod-Asistan v1.0 Sistemine Hoş Geldiniz ===
  Siber Güvenlik Protokolleri Aktif.
  -----------------------------------------------
  === Kod-Asistan v1.0 Sistemine Hoş Geldiniz ===
  Siber Güvenlik Protokolleri Aktif.
  -----------------------------------------------
  ```
  ]
]

=== Parametre Yönetimi ve Veri Aktarımı (Girdi)

Fonksiyonlar, kendilerine verilen görevi yerine getirebilmek için genellikle bazı başlangıç bilgilerine ihtiyaç duyar. Örneğin bir toplama fonksiyonunun işlem yapabilmesi için öncelikle hangi sayıları toplayacağını bilmesi gerekir. Bir fonksiyona işlem yapması için gönderilen bu verilere *argüman*, ilk kez oluşturulan (tanımlanan) fonksiyonun hangi verilerle çalışacağının belirtildiği şablon değişkenlere ise *parametre* adı verilir. Parametreler, fonksiyonun sadece kendi içinde geçerli olan yerel değişkenleridir ve aynı fonksiyonun farklı değerlerle tekrar tekrar kullanılabilmesini sağlar.

Programlama dünyasında sıkça karıştırılan bu iki kavramın birbirinden ayrılması oldukça kolaydır:
- *Parametre:* Fonksiyon tanımlanırken parantez içine yazılan ve fonksiyona gönderilecek değeri temsil eden yerel addır (örneğin `parametre_1` ve `parametre_2`).
- *Argüman:* Fonksiyon program içinde çalıştırılırken (çağrılırken) parantez içine gönderilen ve parametre şablonunun yerini dolduran somut ve gerçek verilerdir. Örneğin `fonksiyon_adi(25, 40)` şeklinde bir komut yazıldığında parantez içindeki `25` ve `40` değerleri fonksiyona gönderilen birer argümandır.

#ornek_baslik[Örnek 2: Parametre Alan Fonksiyon]

Sistemdeki kullanıcıyı sadece genel bir mesajla değil doğrudan kendi adıyla ve yetki rolüyle karşılayan parametreli bir selamlama katmanı:

#kod-blok(width: 100%)[
```python
# 'kullanici_adi' ve 'rol' dışarıdan gelecek verileri tutan parametrelerdir.
def kisisellestirilmis_karsilama(kullanici_adi, rol):
    print(f"Merhaba {kullanici_adi}. Sisteme '{rol}' yetkisiyle bağlandınız.")

# Fonksiyon çağrılırken parantez içine gönderilen gerçek verilere "Argüman" denir.
kisisellestirilmis_karsilama("Fatih Sultan Mehmet", "Yönetici")
kisisellestirilmis_karsilama("Yahya", "Misafir")
```
]

=== Dönüş Değeri İfadesinin Veri Aktarma Rolü (Çıktı)

Bir fonksiyonun ekrana `print()` ile yazı yazdırması, o verinin programın geri kalanı tarafından kullanılabileceği anlamına gelmez. `print()` değerin metinsel gösterimini ekrana yazar ve anlamlı bir sonuç yerine `None` döndürür. Hesaplanan değerin başka işlemlerde kullanılabilmesi için `return` kullanılmalıdır.

Bir fonksiyonun yaptığı hesaplamanın veya işlemin sonucunu, programın ana akışına (çağrıldığı yere) geri göndermesi için `return` (*döndür*) anahtar kelimesi kullanılır. `return` ifadesi, fonksiyonun işini bitirdiğini ve veriyi teslim ettiğini (kahve makinesinin kahveyi bardağa dökmesi gibi) simgeler.

#ornek_baslik[Örnek 3: Birim Dönüştürücü Modülü (`return` ile Veri Aktarımı)]

*Problem Senaryosu:* Kod-Asistan projesinde dışarıdan alınan inç (inch) cinsinden bir ölçüyü santimetreye çeviren bir dönüştürücü modülüne ihtiyaç duyulmaktadır. Bu modülün görevi sadece ekrana yazı yazdırmak değil, hesapladığı santimetre değerini çağrıldığı yere döndürerek (`return`) sonraki mantıksal karar aşamalarında (örneğin 50 cm sınır kontrolü) kullanılabilmesini sağlamaktır.

#kod-blok(width: 100%)[
```python
def inc_to_cm(inc_degeri):
    """
    Aldığı inç değerini 2.54 sabiti ile çarparak santimetreye dönüştürür.
    Elde edilen sonucu ekrana basmaz, çağrıldığı yere döndürür (return).
    """
    # 1 inç = 2.54 cm'dir.
    cm_sonuc = inc_degeri * 2.54
    return cm_sonuc

# --- FONKSİYONUN ANA AKIŞ İÇERİSİNDE ÇAĞRILMASI (MAIN FLOW) ---
print("--- KOD-ASİSTAN DONANIM ÖLÇÜM DÖNÜŞTÜRÜCÜ ---")

# Kullanıcıdan dönüştürülecek inç verisinin dinamik olarak alınması
tasarim_inci = float(input("Lütfen dönüştürülecek ölçüyü giriniz (İnç): "))

# Fonksiyon çağrılıyor (call) ve return edilen veri 'hesaplanan_cm' değişkenine aktarılıyor.
hesaplanan_cm = inc_to_cm(tasarim_inci)

# Ana akışa aktarılan veri, artık sistemin istenen yerinde özgürce kullanılabilir.
print(f"Dönüşüm Tamamlandı: {tasarim_inci} inç = {hesaplanan_cm:.2f} cm'dir.")

# Veri aktarımının kanıtı: Döndürülen santimetre değeri başka bir koşulun denetlenmesinde kullanılır.
if hesaplanan_cm > 50:
    print("Sistem Uyarısı: Bu donanım boyutu standart asistan paneli için büyüktür.")
```
]

#output-box(title: "Terminal Çıktısı")[
```text
--- KOD-ASİSTAN DONANIM ÖLÇÜM DÖNÜŞTÜRÜCÜ ---
Lütfen dönüştürülecek ölçüyü giriniz (İnç): 22.5
Dönüşüm Tamamlandı: 22.5 inç = 57.15 cm'dir.
Sistem Uyarısı: Bu donanım boyutu standart asistan paneli için büyüktür.
```
]

`return` anahtar kelimesi sadece bir veriyi dışarı döndürmekle (yazılım jargonundaki yaygın kullanımıyla veriyi ana akışa fırlatmakla) kalmaz, aynı zamanda `return` çalıştığında fonksiyonun yürütülmesi sona erer ve varsa döndürülen değer çağrıldığı yere iletilir. Bu nedenle fonksiyon gövdesi içinde yalnızca çalıştırılmış bir `return` ifadesinden sonra aynı yürütme yolunda kalan satırlara erişilemez. Fonksiyon içinde yazılan ama `return` yüzünden hiçbir zaman çalıştırılamayacak olan bu işlevsiz satırlara yazılım literatüründe *ölü kod (dead code)* adı verilir.

=== Veri Akışında Esneklik: Varsayılan Değerli Parametreler

Bazı senaryolarda, bir parametreye dışarıdan her seferinde argüman göndermek zorunlu olmayabilir. Fonksiyon çağrılırken belirli bir parametre için değer gönderilmediğinde Python yorumlayıcısının hata vermeden varsayılan bir sabit değeri kabul etmesi istenebilir. Bu duruma *varsayılan değerli parametreler (default parameters)* adı verilir.

Varsayılan değer ataması, fonksiyon tanımlanırken (`def` satırında) ilgili parametreye atama operatörü (`=`) kullanılarak doğrudan verilir. Python dil mimarisinde, varsayılan değerli parametreler tanımlanırken her zaman parantezin *en sonuna (sağına)* yazılmak zorundadır. Varsayılan değerli bir parametreden sonra varsayılan değeri olmayan normal bir parametre yazılamaz. Bu kuralın ihlal edilmesi durumunda Python `SyntaxError` üretir ve program çalıştırılamaz.

#ornek_baslik[Örnek 4: Kod-Asistan Modüler Bulut Depolama Maliyet Hesaplayıcısı]

#kod-blok(width: 100%)[
```python
# =========================================================================
# PROJE ADI: KOD-ASİSTAN (Sürüm: v0.5 - Akıllı Maliyet Yönetimi)
# ÖRNEK: BULUT DEPOLAMA FATURA MODÜLÜ (VARSAYILAN PARAMETRE)
# =========================================================================
def fatura_kes(tutar, indirim_orani=10):
    net_tutar = tutar - (tutar * indirim_orani / 100)
    return net_tutar

kurumsal_fatura = fatura_kes(1000, 20)
print(f"1. Senaryo (Yönetici İndirimi %20) -> Ödenecek Tutar: {kurumsal_fatura:.2f} TL")

standart_fatura = fatura_kes(1000)
print(f"2. Senaryo (Standart İndirim %10) -> Ödenecek Tutar: {standart_fatura:.2f} TL")
```
]

#output-box(title: "Terminal Çıktısı")[
```text
--- KOD-ASİSTAN BULUT MALİYET RAPORU ---
1. Senaryo (Yönetici İndirimi %20) -> Ödenecek Tutar: 800.00 TL
2. Senaryo (Standart İndirim %10) -> Ödenecek Tutar: 900.00 TL
```
]

Fonksiyon tasarımlarında varsayılan (*default*) değer atamak, bilgisayarın eksik veriyle karşılaştığında hata mesajı üretmesini önleyen ve veri akışına esneklik kazandıran temel bir mimaridir. Bir fonksiyona dışarıdan özel bir argüman gönderildiğinde bu yeni değer fonksiyonun tanımında yer alan varsayılan sabitin yerine geçer. Bu işleme yazılım literatüründe *değerin ezilmesi (overriding)* adı verilir. Dışarıdan herhangi bir veri gönderilmezse bilgisayar işlemi durdurmak yerine doğrudan belleğinde tuttuğu o varsayılan değeri işleme alır ve akışa kararlı bir şekilde devam eder.

Bu esnek veri akışı, günlük hayatta bir restoranda verilen döner menü siparişlerinin işleyişiyle büyük bir benzerlik gösterir:
- Bir müşteri sadece "döner menü" talep ettiğinde, sistem otomatik olarak "ayran" ve "standart boy patates" seçeneklerini (varsayılan değerleri) devreye sokarak siparişi oluşturur. Müşteri yan ürünlerin detaylarını belirtmediği için restoran sistemi çökmez veya siparişi iptal etmez; doğrudan standart kuralları çalıştırarak hizmeti tamamlar.
- Müşteri sipariş esnasında "içecek şalgam olsun" veya "patatesler büyük boy olsun" şeklinde özel bir talep (argüman) sunarsa bu yeni bilgi sistemdeki standart seçeneği ezer ve sipariş fişi üzerine kullanıcının yeni tercihi kaydedilir.

Bu otomasyonda olduğu gibi Python dilinde fonksiyon çağrılırken parantez içine yazılan değerler mevcut varsayılan sabiti değiştirir. Parantez içi boş bırakıldığında ise sistem kendi standart atamasıyla yoluna devam eder. Kurumsal bir indirim oranı hesaplanırken veya bir oyun senaryosunda karakterin aldığı hasar değerlendirilirken varsayılan parametreler, yalnızca bazı argümanların isteğe bağlı olmasını sağlayarak koda kullanım esnekliği kazandırır.

== Modüler Mimari ve Değişken Etki Alanı

Bilgisayar programlarında tanımlanan değişkenler, Python yorumlayıcısı tarafından yürütülürken geçici bellek hücrelerinde depolanır. Yazılan bir değişkenin programın hangi satırlarından okunabileceğini ve hangi bloklarda geçerli olduğunu belirleyen kurallar hiyerarşisine *değişkenlerin etki alanı (variable scope)* adı verilir.

Python dil mimarisinde ve modüler programlama tasarımlarında değişkenler, bellekteki konumlarına ve erişim sınırlarına göre iki temel gruba ayrılır:

- *Küresel Değişkenler (Global Variables):* Herhangi bir fonksiyon gövdesinin dışında, programın ana gövdesinde tanımlanan değişkenlerdir. En büyük avantajları, aynı modüldeki tüm fonksiyonların içinden ve dışından hiçbir kısıtlama olmaksızın doğrudan okunabilmeleridir.
- *Yerel Değişkenler (Local Variables):* Bir fonksiyonun gövdesi içinde (4 boşluk girintili alanda) tanımlanan değişkenlerdir. Yerel değişkenler, sadece ait oldukları fonksiyon ana program tarafından çağrıldığında (`Function Call`) RAM üzerinde anlık olarak tahsis edilirler. Bu değişkenlerin ömrü ve görünürlüğü sadece fonksiyonun girintili iç alanıyla sınırlıdır. Fonksiyonun görevi `return` komutuyla bittiği an bu yerel değişkenler, bilgisayarın bellek temizleme mekanizması tarafından RAM'den tamamen silinir.

=== Bellekte İsim Çakışmaları ve Gizleme Kuralları

Bir programda bir küresel değişken ile bir yerel değişken aynı isme sahip olabilir. Bu durumda Python yorumlayıcısı, fonksiyonun içinde işlem yaparken her zaman *yerel değişkene* öncelik verir. Fonksiyon içindeki yerel değişken, aynı isimdeki küresel değişkenin değerini geçici olarak gölgeler. Buna yazılım literatüründe *gizleme (shadowing)* adı verilir.

Kurumsal bir iş yerinde aynı isme sahip çalışanlar arasında yaşanan iletişim süreçleri, bu gizleme mantığının çalışma hiyerarşisine verilebilecek somut bir örnektir. Bir şirketin genel müdürünün adının "Murat" (küresel değişken) ve donanım departmanında çalışan bir uzmanın adının da "Murat" (yerel değişken) olduğu varsayıldığında sistemde bir isim çakışması meydana gelir. Donanım departmanının sınırları (fonksiyon gövdesi) içerisinde "Bu dosyayı Murat'a iletin." talimatı verildiğinde çalışanlar doğrudan kendi departmanlarındaki uzmanı hedef alır ve işlemi ona göre tamamlar. Bu kapalı alanın içinde genel müdür olan Murat'ın kimliği geçici olarak arka planda kalır ve gölgelenir.

Bu hiyerarşik iletişimde olduğu gibi Python dil mimarisinde bilgisayar belleği, isim çakışmalarını konum önceliğine göre çözer. Bir fonksiyonun içinde küresel değişkenle aynı isme sahip yeni bir yerel değişken tanımlandığında bilgisayar önceki küresel değeri silmez veya bozmaz; o fonksiyonun sınırları dâhilinde geçerli olmak üzere geçici bir yerel alan tahsis eder. Fonksiyonun görevi bittiğinde ise yerel değişken bellekten tamamen temizlenir. Ana programda aynı isim tekrar çağrıldığında, sistem doğrudan bellekte yaşamaya devam eden küresel değere (genel müdüre) ulaşarak veri akışını güvenli bir şekilde sürdürmeye devam eder.

#ornek_baslik[Uygulama 1: Geçici Bellek (RAM) Denetim Paneli ve Sınır İhlali Analizi]

#kod-blok(width: 100%)[
```python
print("=== KOD-ASİSTAN: GEÇİCİ BELLEK (RAM) DENETİM PANELİ ===\n")

# KÜRESEL DEĞİŞKENLER (Global Scope)
# Bu değişkenler programın en başında tanımlandığı için tüm fonksiyonlardan okunabilir.
asistan_adi = "KODİ"
sistem_surumu = "v1.2"

def asistan_raporu_bas():
    # YEREL DEĞİŞKEN (Local Scope)
    # Bu değişken fonksiyonun içerisinde tanımlanır. Döndürülen veya başka bir yapı
    # tarafından referans verilen bir nesne içermiyorsa, görev bittiğinde belleği temizlenir.
    bellek_durumu = "Kararlı / RAM Optimize Edildi"

    print("[FONKSİYON İÇİ] Küresel verilere erişiliyor...")
    print(f"Çekirdek Asistan: {asistan_adi} | Sürüm: {sistem_surumu}")
    print(f"Sistem Durumu: {bellek_durumu}\n")

# =========================================================================
# ANA PROGRAM AKIŞI
# =========================================================================
print("[ANAPROGRAM] Fonksiyon çağrısı başlatılıyor...")
asistan_raporu_bas()
print("[ANAPROGRAM] Fonksiyon bitti ve fonksiyonun bellek hücresi temizlendi.")
print("--------------------------------------------------")
print(f"Ana programdan küresel veriye erişim testi: {asistan_adi} -> BAŞARILI")

# BELLEK SINIR İHLALİ TEST ALANI
# Aşağıdaki satırın başındaki (#) işaretini kaldırarak hata avcılığı yapınız.
# print(f"Ana programdan yerel veriye erişim testi: {bellek_durumu}")
```
]

*Sınır İhlali Testi ile NameError Analizi:*
+ *Deney (Küresel Veri Okuma):* Programı ilk hâliyle çalıştırdığınızda `asistan_raporu_bas()` fonksiyonunun kendi içinde tanımlanmadığı hâlde `asistan_adi` ve `sistem_surumu` değişkenlerini başarıyla okuyup ekrana basabilmesini küresel etki alanı (*Global Scope*) kuralları çerçevesinde gerekçelendiriniz.
+ *Deney (Hata Avcılığı ve Sınır İhlali):* Kodun en altında yer alan `bellek_durumu` yazdıran `print` satırının başındaki yorum karakterini (`#`) kaldırıp kodu yeniden çalıştırınız. Programın `NameError: name 'bellek_durumu' is not defined` hatasıyla aniden çökmesinin nedenini, yerel değişkenlerin bellek ömrü üzerinden açıklayınız.

=== Kodun Fiziksel Parçalanması: Modül Oluşturma ve İçe Aktarma

Devasa bir kütüphanedeki tüm kitaplar; hiçbir kategoriye ayrılmadan, tek bir salona yığıldığında aranan bir bilgiye ulaşılması oldukça zor ve yorucu hâle gelir. Büyüyen yazılım projelerinde de yüzlerce fonksiyonun tek bir dosyanın içine sığdırılmaya çalışılması, kodların birbirine girmesine ve aranan bir hatanın bulunamamasına yol açar. Bu karmaşanın önlenmesi amacıyla birbiriyle ilişkili görevleri yerine getiren kod parçaları, kütüphanedeki farklı konu rafları (kitaplıklar) gibi fiziksel şekilde ayrı dosyalara bölünerek düzenlenir. Python dünyasında fonksiyonların ve kararlı kod bloklarının kaydedildiği bu bağımsız `.py` dosyalarına *modül* adı verilir.

Hazırlanan modüller —bir diğer ifadeyle farklı dosyalarda bulunan fonksiyonlar— ana programda kullanılmak istendiğinde `import` (içe aktarma) komutundan yararlanılır. Bu bağlantı süreci üç adımda gerçekleştirilir:
+ Öncelikle yalnızca belirli bir göreve odaklanmış fonksiyonlar, bağımsız bir dosya (örneğin `hesaplama_motoru.py`) olarak hazırlanır.
+ Ardından bu yeteneklerin kullanılacağı ana program dosyasının en üst satırına `import hesaplama_motoru` komutu yazılarak iki dosya arasında bağlantı kurulur.
+ Son olarak dışarıdan aktarılan bir fonksiyon çalıştırılırken işlemlerin birbirine karışmasının engellenmesi ve kodun hangi kaynaktan geldiğinin açıkça belirtilmesi amacıyla modül adı ile nokta (`.`) operatörü birlikte kullanılır (`hesaplama_motoru.indirim_yap()`).

Bu fiziksel bölümlendirme sayesinde yazılan bir fonksiyonun yalnızca tek bir dosyaya hapsolmasının önüne geçilir ve fonksiyonun onlarca farklı projede defalarca yeniden kullanılabilen (*reusability*) bir araca dönüşmesi sağlanır.

#ornek_baslik[Uygulama 2: Çoklu Dosya ve Modüler Altyapı Motoru]

*1. DOSYA (Yardımcı Modül Katmanı): `asistan_finans.py`*

#kod-blok(width: 100%)[
```python
# KOD-ASİSTAN PROJESİ v1.2 - YARDIMCI FİNANSAL MODÜL
# Geliştirici: [Öğrenci Adı Soyadı]
# Standart: PEP 8 / Sadece Matematiksel Fonksiyon Hücrelerini Barındırır.
def net_tutar_hesapla(sepet_tutari, indirim_orani):
    """Gelen verileri işleyip net tutarı döndüren modül fonksiyonu"""
    indirim_miktari = sepet_tutari * (indirim_orani / 100)
    return sepet_tutari - indirim_miktari
```
]

*2. DOSYA (Ana Yürütücü Gövde): `kod_asistan_ana.py`*

#kod-blok(width: 100%)[
```python
# =========================================================================
# KOD-ASİSTAN PROJESİ v1.2 - MODÜLER ANA PROGRAM MOTORU
# Geliştirici: [Öğrenci Adı Soyadı]
# Standart: PEP 8 / import ve Ad Alanı (Namespace) Yönetimi
# =========================================================================
# Aynı klasördeki asistan_finans.py dosyası projeye dâhil edilir.
import asistan_finans

print("=== KOD-ASİSTAN: ÇOKLU DOSYA VE MODÜLER ALTYAPI MOTORU ===\n")

# Kullanıcı veri girişleri
girdi_sepet = 500.0
girdi_indirim = 10.0

print("[ANAPROGRAM] Harici modüldeki fonksiyon nokta (.) operatörüyle çağrılıyor...")
# AD ALANI KONTROLÜ: Fonksiyon çağrılırken hangi modülden geldiği belirtilir.
odenecek_tutar = asistan_finans.net_tutar_hesapla(girdi_sepet, girdi_indirim)

print("--------------------------------------------------")
print(f"Modüler Hesaplama Sonucu Ödenecek Net Tutar: {odenecek_tutar:.2f} TL")
print("==================================================")
```
]

*Fiziksel Ayrım Analizi:* `kod_asistan_ana.py` dosyasını çalıştırıp çıktıyı gözlemleyiniz. Ana dosyanın içinde `net_tutar_hesapla` isimli bir kod satırı olmadığı hâlde işlemin hatasız yapılabilmesini `import` mekanizmasının rolü üzerinden açıklayınız.

=== Veri Akışında Esneklik: Modüllere ve Fonksiyonlara Takma İsim Vermek

Büyük ölçekli yazılım projelerinde haricî modüllerin veya modül içindeki fonksiyonların isimleri, kurumsal isimlendirme standartları gereği çok uzun olabilir. Bu uzun isimleri kod akışı içerisinde her seferinde nokta (`.`) operatörüyle birlikte uzun uzun yazmak, kodun okunabilirliğini azaltır ve yazım hataları riskini artırır.

Python dil mimarisinde içe aktarılan modüllere veya fonksiyonlara daha kısa, pratik ve anlamlı geçici isimler atama imkânı tanınır. Bu işleme *takma isim verme (aliasing)* adı verilir ve `as` (*olarak*) anahtar kelimesiyle gerçekleştirilir. Haricî bir modül, projeye dâhil edilirken `import modul_adi as yeni_isim` söz dizimi kullanılır. Bu işlem yapıldığında orijinal modül ismi o dosya içindeki ad alanında (*namespace*) askıya alınır ve Python yorumlayıcısı artık o modüle sadece atanan yeni takma isim üzerinden erişebilir.

#kod-blok(width: 100%)[
```python
# Standart içe aktarma yerine takma isim (alias) kullanımı
import asistan_finans as finans

# Fonksiyon artık kısa ad alanı üzerinden çağrılır:
finans.net_tutar_hesapla(1000, 10)
```
]

Eğer haricî bir modülün içindeki onlarca fonksiyondan sadece tek bir tanesine ihtiyaç duyuluyorsa modülün tamamını belleğe yüklemek yerine sadece ilgili fonksiyon `from ... import ...` kalıbıyla çekilebilir. Bu fonksiyon çekilirken de `as` anahtar kelimesiyle doğrudan bir takma isim atanabilir. Bu yöntemin en büyük avantajı, çağrı esnasında artık modül adı ve nokta (`.`) operatörünü kullanma zorunluluğunu ortadan kaldırması, fonksiyonun doğrudan yerel bir veri gibi çağrılabilmesidir.

#kod-blok(width: 100%)[
```python
# Modülün içinden sadece tek bir fonksiyonu takma isimle çekmek
from asistan_finans import net_tutar_hesapla as net_bul

# Nokta operatörü olmadan, doğrudan takma isimle çağrı:
sonuc = net_bul(1000, 10)
```
]

#ornek_baslik[Örnek 5: Modül ve Fonksiyonlarda Alias Kullanımı]

*1. DOSYA (Yardımcı Modül Katmanı): `asistan_finans.py`*

#kod-blok(width: 100%)[
```python
# =========================================================================
# KOD-ASİSTAN PROJESİ v1.2 - YARDIMCI FİNANSAL MODÜL
# Standart: PEP 8 / Sadece Matematiksel Fonksiyon Hücrelerini Barındırır
# =========================================================================
def net_tutar_hesapla(sepet_tutari, indirim_orani):
    """Gelen verileri işleyip net tutarı döndüren modül fonksiyonu"""
    indirim_miktari = sepet_tutari * (indirim_orani / 100)
    return sepet_tutari - indirim_miktari
```
]

*2. DOSYA (Ana Yürütücü Gövde): `kod_asistan_ana.py`*

#kod-blok(width: 100%)[
```python
print("=== KOD-ASİSTAN: TAKMA İSİM (ALIAS) VE MODÜL TEST PANELİ ===\n")

import asistan_finans as fns

girdi_sepet_1 = 1000.0
girdi_indirim_1 = 15.0

sonuc_1 = fns.net_tutar_hesapla(girdi_sepet_1, girdi_indirim_1)
print(f"[SENARYO 1] fns Takma Adıyla Hesaplanan Tutar: {sonuc_1:.2f} TL")

from asistan_finans import net_tutar_hesapla as hesapla

girdi_sepet_2 = 500.0
girdi_indirim_2 = 10.0

sonuc_2 = hesapla(girdi_sepet_2, girdi_indirim_2)
print(f"[SENARYO 2] hesapla Fonksiyon İsimlendirmesiyle Tutar: {sonuc_2:.2f} TL")
print("==================================================")
```
]

#output-box(title: "Terminal Çıktısı")[
```text
=== KOD-ASİSTAN: TAKMA İSİM (ALIAS) VE MODÜL TEST PANELİ ===
[SENARYO 1] fns Takma Adıyla Hesaplanan Tutar: 850.00 TL
[SENARYO 2] hesapla Fonksiyon İsimlendirmesiyle Tutar: 450.00 TL
```
]

== İstisna Yönetimi

Yazılım geliştirme sürecinde programların her zaman beklenen koşullarda çalışması mümkün değildir. Kullanıcının hatalı veri girmesi, bir dosyanın bulunamaması veya beklenmeyen bir durumun ortaya çıkması programın normal akışını bozabilir. Bilgisayar bilimlerinde karşılaşılan bu hatalar genel olarak iki grupta incelenir:

- *Söz Dizimi Hataları (Syntax Errors):* Kodlama kurallarına uyulmaması (eksik parantez, yanlış yazılmış komut veya hatalı girintileme vb.) sonucu oluşan ve genellikle program çalıştırılmadan önce fark edilen sorunlardır.
- *Çalışma Zamanı Hataları (Runtime Errors):* Kodun yazımı tamamen doğru olmasına rağmen program çalışırken aniden ortaya çıkan sorunlardır. Sayı beklenen yere metin girilmesi veya işletim sisteminde bulunmayan bir dosyanın açılmaya çalışılması çalışma zamanı hatalarına birer örnektir.

Bir yazılımın kalitesi yalnızca doğru sonuç üretmesiyle ölçülemez; gerçek yaşamda kullanıcılar yanlış veri girebilir, dosyalar silinebilir veya sistemler beklenmedik hatalarla karşılaşabilir. Yazılımların işte bu tür kriz durumlarında aniden çökmek yerine kullanıcıya açıklayıcı bilgiler sunarak çalışmaya güvenli bir şekilde devam edebilme özelliğine *dayanıklılık (robustness)* adı verilir. Bu dayanıklılığı sağlamak amacıyla Python programlama dilinde *istisna yönetimi (exception handling)* mekanizması kullanılır.

=== Try-Except Yapısı

Hata oluşturma ihtimali bulunan kodlar `try` bloku içerisine yazılır. Eğer bir hata oluşursa program durmaz, kontrol `except` blokuna aktarılır ve hata yönetilir. Bazı işlemlerin hata oluşsa da oluşmasa da `try` blokundan çıkılırken gerçekleştirilmesi gerekir. Bu tür durumlarda `finally` bloku kullanılır. Bu üçlü koruma mekanizmasına ait temel kullanım şablonu aşağıda gösterilmiştir:

#kod-blok(width: 100%)[
```python
try:
    riskli_gorev_satiri_1
    riskli_gorev_satiri_2
except BeklenenHataTuru as e:
    hata_uyarisi_ve_kurtarma_satiri
finally:
    temizlik_ve_kapanis_satiri
```
]

#ornek_baslik[Örnek 6: Çoklu İstisna Yönetimi (Güvenli Bölme İşlemi Modülü)]

Bir matematik modülünde kullanıcının girdiği iki sayının birbirine bölünmesi istenmektedir. Kullanıcının sayı yerine harf girmesi (`ValueError`) veya bir sayıyı sıfıra bölmeye çalışması (`ZeroDivisionError`) durumlarında programın çökmesini engelleyen güvenli bir yapı kurgulanmıştır:

#kod-blok(width: 100%)[
```python
print("--- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---")
try:
    # Hata riski taşıyan veri alma ve matematiksel işlem blokları
    bolunen = int(input("Bölünecek sayıyı giriniz: "))
    bolen = int(input("Bölen sayıyı giriniz: "))
    sonuc = bolunen / bolen
    print(f"İşlem Başarılı! Sonuç: {sonuc:.2f}")
# 1. Kalkan: Kullanıcı sayı yerine metin girerse devreye girer.
except ValueError as e:
    print(f"[SİSTEM UYARISI] Lütfen geçerli bir tam sayı giriniz! Detay: {e}")
# 2. Kalkan: Kullanıcı bölen olarak 0 (sıfır) girerse devreye girer.
except ZeroDivisionError as e:
    print(f"[SİSTEM UYARISI] Bir sayı sıfıra bölünemez! Detay: {e}")
# Ne olursa olsun en son çalışacak temizlik bloku
finally:
    print("Bölme işlemi denemesi sonlandı.")
```
]

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  output-box(title: "Terminal Çıktısı (Harf Girildiğinde)")[
  ```text
  --- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---
  Bölünecek sayıyı giriniz: on beş
  [SİSTEM UYARISI] Lütfen geçerli bir tam sayı giriniz! Detay: invalid literal for int() with base 10: 'on beş'
  Bölme işlemi denemesi sonlandı.
  ```
  ],
  output-box(title: "Terminal Çıktısı (Bölen 0 Girildiğinde)")[
  ```text
  --- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---
  Bölünecek sayıyı giriniz: 12
  Bölen sayıyı giriniz: 0
  [SİSTEM UYARISI] Bir sayı sıfıra bölünemez! Detay: division by zero
  Bölme işlemi denemesi sonlandı.
  ```
  ],
)
