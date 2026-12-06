#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Dosya Modları (r, w, a) ve encoding="utf-8" Kullanımı

Bir dosyayı açarken yapmak istediğimiz işlemi *dosya modu* ile belirtiriz. Yanlış mod seçmek dosyanın açılamamasına veya mevcut verilerin silinmesine neden olabilir.

#icerik-tablo(
  tablo_baslik: "Temel Metin Dosyası Modları",
  sutunlar: (0.5fr, 1.35fr, 1.35fr, 1.4fr),
  sutun_basliklari: ("Mod", "Temel görev", "Dosya yoksa", "Dosya varsa"),
  icerik_hizalama: left,
  [`r`], [Okuma; imleç baştan başlar.], [`FileNotFoundError` verir.], [İçerik korunur; yazılamaz.],
  [`w`], [Yazma; imleç baştan başlar.], [Yeni dosya oluşturur.], [*Bütün içerik hemen silinir.*],
  [`a`], [Ekleme; yazma sona yapılır.], [Yeni dosya oluşturur.], [İçerik korunur; sona eklenir.],
)

==== r — Okuma Modu

`"r"` (*read*) yalnızca okuma içindir ve varsayılan moddur. Dosya mevcut değilse yeni bir dosya oluşturmaz:

```python
with open("dersler.txt", "r", encoding="utf-8") as dosya:
    icerik = dosya.read()
```

Bu modda `write()` çağırmak `io.UnsupportedOperation: not writable` hatasına yol açar.

==== w — Yazma Modu ve Sıfırlama Davranışı

`"w"` (*write*) dosya yoksa oluşturur. *Dosya zaten varsa açıldığı anda eski içeriğin tamamı silinir.* Bu davranışa dosyayı kırpma (truncate) denir. `write()` çağrılmasa bile dosya `"w"` ile açıldığında içerik boşalır.

Başlangıçta `gunluk.txt` içinde `Eski kayıt` bulunduğunu varsayalım:

#kod-cikti(columns: (1.35fr, 1fr), baslik: "w modu eski içeriği siler", aciklama: [Aynı programdaki `a` modu ise yeni içeriği koruyup ikinci kaydı sona ekler.])[
```python
with open("gunluk.txt", "w", encoding="utf-8") as dosya:
    dosya.write("Yeni günlük\n")

with open("gunluk.txt", "a", encoding="utf-8") as dosya:
    dosya.write("Ek kayıt: ışık\n")

with open("gunluk.txt", "r", encoding="utf-8") as dosya:
    print(dosya.read(), end="")
```
][
```text
Yeni günlük
Ek kayıt: ışık
```
]

Programın sonunda eski kayıt yoktur; çünkü `"w"` dosyayı sıfırlamıştır. `"a"` ise `Yeni günlük` satırını silmemiş, ikinci satırı dosyanın sonuna eklemiştir.

#not_block(title: "Veri Kaybı Uyarısı:")[
  Önemli bir dosyayı yalnızca kontrol etmek amacıyla bile `"w"` modunda açmayın. Dosyanın mevcut içeriğini korumak istiyorsanız okuma için `"r"`, sona kayıt eklemek için `"a"` kullanın.
]

==== a — Ekleme Modu

`"a"` (*append*) mevcut metni değiştirmeden yeni veriyi dosyanın sonuna ekler. Günlük kayıtları veya ziyaretçi listeleri için uygundur. Ancak satır sonu da otomatik eklenmez; gerekiyorsa yazılan metne `\n` eklenmelidir.

#kod-cikti(columns: (1.2fr, 1fr))[
```python
# ziyaretciler.txt başlangıçta boştur veya yoktur.
with open("ziyaretciler.txt", "a", encoding="utf-8") as dosya:
    dosya.write("Ece\n")

with open("ziyaretciler.txt", "a", encoding="utf-8") as dosya:
    dosya.write("Mert\n")

with open("ziyaretciler.txt", encoding="utf-8") as dosya:
    print(dosya.read(), end="")
```
][
```text
Ece
Mert
```
]

Aynı kod yeniden çalıştırılırsa iki isim bir kez daha sona eklenir; çünkü `"a"` önceki kayıtları temizlemez.

==== encoding="utf-8" Neden Kullanılır?

Bilgisayar metni sayısal değerlere dönüştürerek saklar. Kullanılan karakter kodlaması, harflerle bu sayısal değerlerin nasıl eşleştiğini belirler. *UTF-8*, Türkçedeki `ç, ğ, ı, İ, ö, ş, ü` karakterlerini ve dünyadaki pek çok yazı sistemini destekleyen yaygın bir kodlamadır.

Kodlama belirtilmezse Python işletim sisteminin varsayılan kodlamasını kullanabilir. Dosyayı oluşturan ve okuyan programlar farklı kodlamalar kullanırsa Türkçe karakterler bozuk görünebilir veya `UnicodeDecodeError` oluşabilir. Bu nedenle metin dosyalarında kodlamayı açıkça yazmak iyi bir alışkanlıktır:

#kod-cikti(columns: (1.25fr, 1fr))[
```python
with open("turkce.txt", "w", encoding="utf-8") as dosya:
    dosya.write("İğne, çiçek, şeker, öğrenci\n")

with open("turkce.txt", "r", encoding="utf-8") as dosya:
    print(dosya.read(), end="")
```
][
```text
İğne, çiçek, şeker, öğrenci
```
]

#not_block(title: "Kural:")[
  Aynı metin dosyasını yazarken ve okurken aynı karakter kodlamasını kullanın. Bu ünitedeki bütün metin ve JSON dosyalarında açıkça `encoding="utf-8"` belirteceğiz.
]
