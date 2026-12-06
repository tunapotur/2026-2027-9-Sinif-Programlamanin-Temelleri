#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

== Dosya İşlemleri (I/O) ve Veri Kalıcılığı

=== Dosya İşlemlerinde Temel Mantık ve open() Fonksiyonu

Program çalışırken değişkenlerde tuttuğumuz veriler bellekte (RAM) bulunur. Program kapandığında bu veriler genellikle kaybolur. Bir öğrenci listesini, oyun skorunu veya günlük notlarını daha sonra yeniden kullanabilmek için verileri bir *dosyaya kaydetmemiz* gerekir. Verilerin program kapandıktan sonra da saklanabilmesine *veri kalıcılığı (data persistence)* denir.

*I/O*, İngilizce *Input/Output* (girdi/çıktı) sözcüklerinin kısaltmasıdır. Dosyadan veri okuma programa girdi sağlarken dosyaya veri yazma bir çıktı işlemidir. Bu ünitede özellikle *metin dosyaları* ve *JSON dosyaları* üzerinde çalışacağız.

==== Dosya İşlemlerinin Yaşam Döngüsü

Bir dosyayla çalışırken temel olarak üç adım izlenir:

+ *Açma:* Dosya ile program arasında bağlantı kurulur ve uygun işlem modu seçilir.
+ *Okuma veya yazma:* Açılan dosya üzerinden gerekli işlemler yapılır.
+ *Kapatma:* İşlem bitince dosya kapatılarak sistem kaynağı serbest bırakılır ve yazma işlemlerinin güvenle tamamlanması sağlanır.

==== open() Fonksiyonu

Python'da bir dosyayı açmak için `open()` fonksiyonu kullanılır. Temel yazımı şöyledir:

#kod-blok(width: 100%)[
```python
dosya = open(dosya_yolu, mode="r", encoding="utf-8")
```
]

- *Dosya yolu:* Açılacak dosyanın adını veya klasörüyle birlikte yolunu belirtir.
- *Mod:* Dosyanın okuma (`"r"`), yazma (`"w"`) veya ekleme (`"a"`) için açılacağını belirler. Mod verilmezse varsayılan değer `"r"` olur.
- *encoding:* Metnin hangi karakter kodlamasıyla okunacağını veya yazılacağını belirtir. Türkçe karakterler için `"utf-8"` kullanmak iyi bir tercihtir.
- *Dosya nesnesi:* `open()` tarafından döndürülür. Örnekteki `dosya` değişkeni, dosyanın içeriğinin kendisini değil, açık dosyayla iletişim kurmayı sağlayan nesneyi temsil eder.

#not_block(title: "Önemli:")[
  `open("notlar.txt")` ifadesi dosyanın metnini doğrudan bir değişkene yüklemez. İçeriği almak için `read()` gibi bir okuma yöntemi kullanılmalıdır.
]

==== Dosya Oluşturma ve Kapatma

Aşağıdaki program `notlar.txt` dosyasını yazma modunda açar, bir satır yazar ve dosyayı kapatır. Dosya yoksa yazma modu onu oluşturur:

#kod-cikti(columns: (1.3fr, 1fr), baslik: "open(), write() ve close()", baslik-yeri: "sol", aciklama: [`write()` dosyaya metin yazar. `\n`, dosyada yeni satıra geçilmesini sağlar.])[
```python
dosya = open("notlar.txt", "w", encoding="utf-8")
dosya.write("Merhaba, dosya!\n")
dosya.close()

print("Kayıt tamamlandı.")
print("Dosya kapalı mı?", dosya.closed)
```
][
```text
Kayıt tamamlandı.
Dosya kapalı mı? True
```
]

İşlem sonunda `notlar.txt` dosyasının içeriği `Merhaba, dosya!` olur. Buradaki `closed` özelliği dosyanın kapanıp kapanmadığını gösterir.

==== Dosyayı Okumak İçin Açma

Çalışma klasöründe aşağıdaki iki satırı içeren `bilgi.txt` dosyasının bulunduğunu varsayalım:

#output-box(title: "bilgi.txt İçeriği")[
```text
Okul: Atatürk Anadolu Lisesi
Sınıf: 9-A
```
]

Dosyayı okuma modunda açıp `read()` ile bütün içeriğini alabiliriz:

#kod-cikti(columns: (1.25fr, 1fr))[
```python
dosya = open("bilgi.txt", "r", encoding="utf-8")
icerik = dosya.read()
dosya.close()

print(icerik, end="")
print("Dosya kapalı mı?", dosya.closed)
```
][
```text
Okul: Atatürk Anadolu Lisesi
Sınıf: 9-A
Dosya kapalı mı? True
```
]

`print()` normalde kendi satır sonunu ekler. Dosyadan okunan metnin sonunda zaten `\n` bulunduğundan fazladan boş satır oluşmaması için örnekte `end=""` kullanılmıştır.

#not_block(title: "Dikkat:")[
  Dosyayı `close()` ile kapatmayı unutmak kaynakların gereksiz yere açık kalmasına ve bazı durumlarda veri kaybına yol açabilir. Bir hata oluştuğunda kapatma satırına hiç ulaşılmayabilir. Bu nedenle günlük programlarda dosyayı otomatik kapatan `with open()` yapısı tercih edilir.
]

==== Temel Kurallar

- Okuma modunda açılan dosyanın var olması gerekir; yoksa `FileNotFoundError` oluşur.
- Yazma modu mevcut dosyanın içeriğini silebildiği için dikkatli kullanılmalıdır.
- Dosya adı ile dosya yolu aynı kavram değildir: `notlar.txt` bir dosya adıyken `veriler/notlar.txt` göreceli bir dosya yoludur.
- Eğitim çalışmalarında `notlar.txt`, `ogrenciler.json` gibi kısa, anlamlı ve programa ait dosya adları kullanılmalı; sistem dosyaları üzerinde deneme yapılmamalıdır.
