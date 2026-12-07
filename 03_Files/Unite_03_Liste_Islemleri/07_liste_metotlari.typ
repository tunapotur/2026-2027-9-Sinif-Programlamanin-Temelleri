#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Liste Metotları

Listeler dinamik veri yapıları olduğu için üzerlerinde eleman ekleme, silme, arama, sıralama gibi işlemleri kolaylaştıran yerleşik *metotlara* sahiptir. Metotlar `liste_adi.metot_adi()` biçiminde nokta (`.`) operatörüyle çağrılır ve çoğunlukla mevcut listeyi doğrudan günceller.

==== Eleman Ekleme: `append()`, `insert()`, `extend()`

*`.append(deger)`:* Verilen tek bir elemanı listenin *en sonuna* ekler. \
*`.insert(indis, deger)`:* Belirtilen `indis` konumuna yeni bir eleman ekler; o konumdan sonraki tüm elemanları birer sıra sağa kaydırır. \
*`.extend(diger_liste)`:* Başka bir listenin (veya sıralı yapının) tüm elemanlarını mevcut listenin sonuna tek tek ekler.

#kod-cikti(baslik: "Eleman Ekleme Metotları", columns: (30em, auto),baslik-yeri: "sag")[
  ```python
  takim = ["Ali", "Veli"]

  takim.append("Ayşe")           # Sona ekle
  takim.insert(1, "Zeynep")      # 1. indise araya ekle
  takim.extend(["Can", "Ece"])   # Başka listeyi birleştir
  
  print(takim)
  ```
][
  ```text
  ['Ali', 'Zeynep', 'Veli', 'Ayşe', 'Can', 'Ece']
  ```
]

*`.append()` ile `.extend()` aynı işi yapmaz:* `.append()` verilen değeri her zaman *tek bir eleman* olarak ekler. Bu değer bir listeyse listenin kendisi tek eleman olarak eklenir. `.extend()` ise verilen listenin elemanlarını tek tek mevcut listeye katar.

#kod-cikti(baslik: "append() ve extend() Farkı", columns: (1.1fr, 1fr), baslik-yeri: "sag")[
  ```python
  sayilar = [1, 2]
  sayilar.append([3, 4])
  print("append:", sayilar)

  sayilar = [1, 2]
  sayilar.extend([3, 4])
  print("extend:", sayilar)
  ```
][
  ```text
  append: [1, 2, [3, 4]]
  extend: [1, 2, 3, 4]
  ```
]

İlk örnekte `[3, 4]` listenin üçüncü elemanı olmuştur. İkinci örnekte ise `3` ve `4` ayrı elemanlar olarak eklenmiştir. Bu nedenle bir listeye başka bir listenin *elemanlarını* katmak istediğimizde `.extend()` kullanırız.

==== Eleman Silme: `remove()`, `pop()`, `clear()`

*`.remove(deger)`:* İndise bakmaksızın, listede belirtilen değere sahip *ilk* elemanı bulup siler. \
*`.pop(indis)`:* Belirtilen indisteki elemanı listeden çıkarır ve çıkardığı elemanı *geri döndürür*. İndis verilmezse `.pop()` en son elemanı siler. \
*`.clear()`:* Listedeki tüm elemanları silerek listeyi tamamen boşaltır.

#kod-cikti(baslik: "Eleman Silme Metotları", columns: (30em, auto),baslik-yeri: "sag")[
  ```python
  urunler = ["Kalem", "Defter", "Silgi", "Cetvel"]

  urunler.remove("Silgi")        # Değere göre sil
  cikarilan = urunler.pop(1)     # 1. indisi sil ve al

  print("Çıkarılan:", cikarilan)
  print("Kalanlar:", urunler)

  urunler.clear()                # Tümünü temizle
  print("Temiz liste:", urunler)
  ```
][
  ```text
  Çıkarılan: Defter
  Kalanlar: ['Kalem', 'Cetvel']
  Temiz liste: []
  ```
]

==== Arama ve Sayma: `index()`, `count()`

*`.index(deger)`:* Aranan elemanın listede ilk geçtiği *indis numarasını* döndürür.\
*`.count(deger)`:* Belirtilen elemanın listede *kaç kez* tekrarlandığını döndürür; yoksa `0` verir.

#kod-cikti(baslik: "Arama ve Sayma Metotları", columns: (30em, auto))[
  ```python
notlar = [70, 85, 90, 85, 100, 85]

print("85 sayısı adedi:", notlar.count(85))
print("90'ın indisi:", notlar.index(90))
  ```
][
  ```text
  85 sayısı adedi: 3
  90'ın indisi: 2
  ```
]

==== Liste Metotlarında Hata Durumları

Bazı metotlar, istenen işlem yapılamadığında programın durmasına neden olan bir hata üretir. Hata oluşmadan önce listenin içeriğini veya uzunluğunu kontrol etmek güvenli bir kullanım sağlar:

+ `.remove(deger)`: Değer listede yoksa `ValueError` oluşur. Örneğin `["Kalem"].remove("Silgi")` çalıştırılamaz; hata iletisi `list.remove(x): x not in list` biçimindedir.
+ `.index(deger)`: Aranan değer yoksa yine `ValueError` oluşur. Örneğin `[10, 20].index(30)` için hata iletisi `30 is not in list` olur.
+ `.pop(indis)`: Boş listede `.pop()` veya listede bulunmayan bir indis kullanılırsa `IndexError` oluşur. Örneğin `[].pop()` boş listeyi, `[10, 20].pop(5)` ise geçersiz indisi gösterir.

Değerin listede bulunup bulunmadığını `in` operatörüyle, listenin boş olup olmadığını ise `len()` fonksiyonuyla önceden denetleyebiliriz:

#kod-cikti(baslik: "Metotları Kullanmadan Önce Kontrol Etme", columns: (1.4fr, 1fr), baslik-yeri: "sag")[
  ```python
  urunler = ["Kalem", "Defter"]
  aranan = "Silgi"

  if aranan in urunler:
      print("İndis:", urunler.index(aranan))
      urunler.remove(aranan)
  else:
      print(aranan, "listede yok.")

  bos_liste = []
  if len(bos_liste) > 0:
      bos_liste.pop()
  else:
      print("Liste boş; pop() çağrılmadı.")
  ```
][
  ```text
  Silgi listede yok.
  Liste boş; pop() çağrılmadı.
  ```
]

#not_block(title: "İleride Kullanacağımız Yöntem:")[
  Hata oluştuğunda programı durdurmak yerine hatayı yakalayıp işlemek için `try-except` yapısı kullanılır. Bu yapı, *Fonksiyon Tanımlama, Modüler Yapı ve İstisna Yönetimi* bölümünde ayrıntılı olarak ele alınır. Burada önemli olan, hangi metodun hangi durumda hata ürettiğini bilmek ve gerekli kontrolleri yapmaktır.
]

==== Sıralama ve Ters Çevirme: `sort()`, `reverse()`

*`.sort()`:* Liste elemanlarını küçükten büyüğe (veya alfabetik A→Z) sıralar. Büyükten küçüğe sıralamak için `sort(reverse=True)` kullanılır. \
*`.reverse()`:* Listenin mevcut sırasını baştan sona tersine çevirir (sıralama yapmaz, yalnızca sırayı tersler).

Her iki metot da listeyi *yerinde*, yani doğrudan kendi üzerinde değiştirir ve `None` değeri döndürür. Bu nedenle `print(puanlar.sort())` veya `yeni_liste = puanlar.sort()` yazmak sıralanmış listeyi vermez. Önce metot çağrılmalı, ardından değişen liste kullanılmalıdır.

#kod-cikti(baslik: "Sıralama ve Ters Çevirme", columns: (30em, auto),baslik-yeri: "sag")[
  ```python
  puanlar = [45, 90, 60, 75]

  puanlar.sort()
  print("Küçükten büyüğe:", puanlar)

  puanlar.sort(reverse=True)
  print("Büyükten küçüğe:", puanlar)

  harfler = ["a", "b", "c"]
  harfler.reverse()
  print("Ters:", harfler)
  ```
][
  ```text
  Küçükten büyüğe: [45, 60, 75, 90]
  Büyükten küçüğe: [90, 75, 60, 45]
  Ters: ['c', 'b', 'a']
  ```
]

==== `sort()` ile `sorted()` Arasındaki Fark

`.sort()` bir *liste metodudur* ve özgün listeyi değiştirir. `sorted()` ise bir *yerleşik fonksiyondur*; özgün listeyi değiştirmeden sıralanmış elemanlardan oluşan *yeni bir liste* döndürür. Özgün sıralamayı daha sonra kullanacaksak `sorted()` tercih edilir.

#kod-cikti(baslik: "Özgün Listeyi Koruyarak Sıralama", columns: (1.1fr, 1fr), baslik-yeri: "sag")[
  ```python
  puanlar = [45, 90, 60, 75]

  yeni_liste = sorted(puanlar)
  print("Özgün liste:", puanlar)
  print("Yeni liste:", yeni_liste)

  puanlar.sort()
  print("sort() sonrası:", puanlar)
  ```
][
  ```text
  Özgün liste: [45, 90, 60, 75]
  Yeni liste: [45, 60, 75, 90]
  sort() sonrası: [45, 60, 75, 90]
  ```
]

Örnekte `sorted()` çağrısından sonra `puanlar` listesinin sırası korunmuştur. `.sort()` çağrısından sonra ise özgün listenin eleman sırası kalıcı olarak değişmiştir. `sorted(puanlar, reverse=True)` ile de özgün listeyi değiştirmeden büyükten küçüğe sıralanmış yeni bir liste üretilebilir.

==== Listede Filtreleme

Bir listedeki elemanların tamamı yerine yalnızca belirli bir koşulu sağlayanları seçip *yeni bir listeye* aktarmaya *filtreleme (filtering)* denir. Bu işlem; boş bir sonuç listesi oluşturup, `for` döngüsü ve `if` koşuluyla uygun elemanları `.append()` ederek gerçekleştirilir.

#kod-cikti(baslik: "Geçer Notları Filtreleme (50 ve Üzeri)", columns: (30em, auto),baslik-yeri: "sag")[
  ```python
  tum_notlar = [35, 78, 42, 90, 50, 25, 84]
  gecenler = []

  for notu in tum_notlar:
      if notu >= 50:
          gecenler.append(notu)

  print("Geçenler:", gecenler)
  ```
][
  ```text
  Geçenler: [78, 90, 50, 84]
  ```
]

==== Atama İşlemi (`=`): Liste Değil, Referans Atanır

Python'da bir liste (dizi) değişkene atandığında değişken, bellekteki liste nesnesine bir *referans* tutar. `referans = orijinal` işlemi listenin elemanlarını yeni bir listeye kopyalamaz; yalnızca aynı liste nesnesini gösteren referansı yeni değişkene atar. Başka bir ifadeyle iki değişken, bellekteki *aynı listenin* iki farklı adı hâline gelir.

Bu durumda bir değişken üzerinden yapılan ekleme, silme veya güncelleme diğer değişkenle bakıldığında da görülür. `id()` fonksiyonu nesnenin kimliğini verir; `is` operatörü ise iki değişkenin aynı nesneyi gösterip göstermediğini denetler. Aynı kimliğe sahip olmaları, aynı bellekteki nesneyi paylaştıklarını gösterir.

#kod-cikti(baslik: "= ile Atamada Aynı Listeyi Paylaşma", columns: (1.4fr, 1fr), baslik-yeri: "sag")[
  ```python
  orijinal = [10, 20, 30]
  referans = orijinal

  print("Aynı nesne mi:", referans is orijinal)
  ayni_id = id(referans) == id(orijinal)
  print("Aynı kimlik mi:", ayni_id)

  referans.append(40)
  print("Orijinal:", orijinal)
  print("Referans:", referans)
  ```
][
  ```text
  Aynı nesne mi: True
  Aynı kimlik mi: True
  Orijinal: [10, 20, 30, 40]
  Referans: [10, 20, 30, 40]
  ```
]

Burada `40` yalnızca `referans` üzerinden eklenmiş gibi görünse de iki değişken aynı listeyi gösterdiği için `orijinal` de değişmiştir. Dolayısıyla `yeni = eski` işlemi bir *yedekleme* veya *kopyalama* işlemi değildir.

==== `copy()` ile Sığ Kopyalama

Yeni bir liste nesnesi oluşturmak için `.copy()` metodu kullanılabilir. Bu yöntem *sığ kopya (shallow copy)* üretir: Listenin en dıştaki yapısı yenidir; elemanların değerleri veya referansları bu yeni listeye aktarılır. `list(orijinal)` ve `orijinal[:]` yazımları da sığ kopya oluşturur.

Elemanları sayı veya metin gibi değerlerden oluşan düz bir listede, sığ kopya üzerinde yapılan ekleme ve silme işlemleri özgün listeyi etkilemez:

#kod-cikti(baslik: "Düz Listede Sığ Kopya", columns: (1.1fr, 1fr), baslik-yeri: "sag")[
  ```python
  orijinal = [10, 20, 30]
  yedek = orijinal.copy()

  print("Aynı liste mi:", yedek is orijinal)

  yedek.append(40)
  print("Orijinal:", orijinal)
  print("Yedek:", yedek)
  ```
][
  ```text
  Aynı liste mi: False
  Orijinal: [10, 20, 30]
  Yedek: [10, 20, 30, 40]
  ```
]

*İç içe listelerde ise durum farklıdır:* `.copy()` yalnızca dış listeyi yeniler; iç listelerin kendilerini değil, referanslarını aktarır. Bu nedenle karşılık gelen iç listeler bellekte hâlâ aynı nesnelerdir.

#kod-cikti(baslik: "İç İçe Listelerde Sığ Kopyanın Etkisi", columns: (1.5fr, 1fr), baslik-yeri: "sag")[
  ```python
  orijinal = [[70, 80], [90, 100]]
  kopya = orijinal.copy()

  kopya[0].append(85)
  kopya.append([50, 60])

  print("Dış liste aynı mı:", kopya is orijinal)
  ayni_ic = kopya[0] is orijinal[0]
  print("İç liste aynı mı:", ayni_ic)
  print("Özgün ilk iç liste:", orijinal[0])
  print("Uzunluklar:", len(orijinal), len(kopya))
  ```
][
  ```text
  Dış liste aynı mı: False
  İç liste aynı mı: True
  Özgün ilk iç liste: [70, 80, 85]
  Uzunluklar: 2 3
  ```
]

Örnekte `85` her iki yapıda da görünür; çünkü ilk iç liste paylaşılır. `[50, 60]` ise yalnızca kopyanın dış listesine eklendiği için uzunluklar farklıdır.

#not_block(title: "Sığ Kopyalamanın Sınırı:")[
  `=` ataması kopya oluşturmaz; `.copy()` yeni dış liste üretir, iç listeleri paylaşır. Bütün düzeylerde bağımsız kopya için ileri düzeyde *derin kopyalama* (`copy.deepcopy()`) gerekir.
]
