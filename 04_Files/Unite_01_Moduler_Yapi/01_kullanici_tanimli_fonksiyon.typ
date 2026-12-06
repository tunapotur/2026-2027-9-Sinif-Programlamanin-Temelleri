#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

== Fonksiyon Tanımlama, Modüler Yapı

Büyük ve karmaşık bir problemi tek bir uzun kod bloğuyla çözmek yerine, her biri belirli bir görevi yerine getiren küçük, bağımsız ve yönetilebilir parçalara ayırma yaklaşımına *modüler programlama* denir. Python'da modüler yapının temel yapı taşları *fonksiyonlar* ve modüllerdir.

=== Kullanıcı Tanımlı Fonksiyon

Şimdiye kadar Python'ın bize hazır olarak sunduğu `print()`, `input()`, `len()`, `range()` gibi *gömülü (built-in) fonksiyonları* kullandık. Ancak kendi programlarımızda sık tekrarlanan işlemleri tek bir isim altında toplamak istediğimizde kendi fonksiyonlarımızı yazarız. Programcı tarafından belirli bir görevi gerçekleştirmek üzere oluşturulan bu alt programlara *kullanıcı tanımlı fonksiyon (user-defined function)* denir.

Kullanıcı tanımlı fonksiyonlar şu avantajları sağlar:
- *Kod Tekrarını Önler (DRY):* Aynı işlemi programın farklı yerlerinde tekrar tekrar yazmak yerine fonksiyonu bir kez tanımlayıp gereken her yerde çağırabiliriz.
- *Okunabilirliği Artırır:* Uzun kodlar anlamlı isimlere sahip küçük parçalara bölündüğü için programın ne yaptığı kolayca anlaşılır.
- *Bakım ve Hata Ayıklamayı Kolaylaştırır:* Bir hesaplama kuralı değiştiğinde yalnızca ilgili fonksiyonu güncellemek yeterlidir.

#not_block(title: "Not:")[
  Bir fonksiyonu yalnızca *tanımlamak*, içindeki kodların hemen çalışmasını sağlamaz. Fonksiyonun çalışması için programın akışı içinde adıyla *çağrılması (call)* gerekir.
]
