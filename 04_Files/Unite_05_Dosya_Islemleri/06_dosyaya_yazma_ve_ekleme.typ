#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Dosyaya Veri Yazma ve Ekleme (write() ve writelines())

Bir metin dosyasına veri kaydetmek için `"w"` veya `"a"` modu ve yazma yöntemleri kullanılır. `"w"` yeni bir metin belgesi oluştururken veya eski belgeyi tamamen değiştirirken, `"a"` mevcut belgenin sonuna kayıt eklerken tercih edilir.

==== write(): Tek Karakter Dizisi Yazma

`write()`, kendisine verilen *tek bir metni* dosyaya yazar. Metin parçalarını ayırmaz ve *otomatik olarak satır sonu eklemez*. Yeni satır isteniyorsa `\n` açıkça yazılmalıdır:

#kod-cikti(columns: (1.35fr, 1fr), baslik: "write() satır sonu eklemez", aciklama: [İlk iki `write()` çağrısının sonuçları bitişir. Üçüncü çağrıdaki `\n`, yeni satırı oluşturur.])[
```python
with open("mesaj.txt", "w", encoding="utf-8") as dosya:
    dosya.write("Python")
    dosya.write("Dosya")
    dosya.write("\n")
    dosya.write("İşlemleri\n")

with open("mesaj.txt", "r", encoding="utf-8") as dosya:
    print(dosya.read(), end="")
```
][
```text
PythonDosya
İşlemleri
```
]

`write()` yalnızca karakter dizisi kabul eder. Sayısal bir değeri doğrudan `dosya.write(15)` biçiminde yazmak `TypeError` oluşturur. Sayı `str(15)` ile veya f-string ile metne dönüştürülmelidir:

#kod-blok(width: 100%)[
```python
yas = 15
with open("yas.txt", "w", encoding="utf-8") as dosya:
    dosya.write(f"Yaş: {yas}\n")
```
]

`write()` ayrıca yazılan karakter sayısını döndürür; ancak çoğu uygulamada bu dönüş değerinin kullanılması gerekmez.

==== writelines(): Birden Çok Metni Yazma

`writelines()`, bir listedeki veya başka bir yinelenebilir yapıdaki metinleri sırayla dosyaya yazar. Adında *lines* (satırlar) geçmesine rağmen satırların arasına ayraç veya `\n` *eklemez*:

#kod-cikti(columns: (1.25fr, 1fr), baslik: "Satır sonlarını liste elemanlarına ekleyin")[
```python
dersler = ["Matematik\n", "Fizik\n", "Bilişim\n"]

with open("ders_listesi.txt", "w", encoding="utf-8") as dosya:
    dosya.writelines(dersler)

with open("ders_listesi.txt", "r", encoding="utf-8") as dosya:
    print(dosya.read(), end="")
```
][
```text
Matematik
Fizik
Bilişim
```
]

Liste `['Matematik', 'Fizik', 'Bilişim']` biçiminde olsaydı dosya içeriği `MatematikFizikBilişim` olurdu. Elemanların satır satır görünmesi için her birine `\n` eklenmelidir. `writelines()` da yalnızca metin elemanları kabul eder; sayılardan oluşan liste önce metne dönüştürülmelidir.

#not_block(title: "write() ve print() Aynı Değildir:")[
  `print(metin)` varsayılan olarak ekrana yazar ve sonuna satır sonu ekler. `dosya.write(metin)` dosyaya yazar ve satır sonu eklemez. `print(metin, file=dosya)` kullanımı mümkün olsa da bu ünitede temel yazma yöntemi olarak `write()` kullanılmaktadır.
]

==== a Modu ile Sona Ekleme

Aşağıdaki örnekte `ziyaretciler.txt` dosyasının başlangıçta `Ece` satırını içerdiğini varsayalım. Ekleme modu eski satırı korur ve yeni adı dosyanın sonuna yazar:

#kod-cikti(columns: (1.3fr, 1fr))[
```python
with open("ziyaretciler.txt", "a", encoding="utf-8") as dosya:
    dosya.write("Mert\n")

with open("ziyaretciler.txt", "a", encoding="utf-8") as dosya:
    dosya.writelines(["Deniz\n", "İpek\n"])

with open("ziyaretciler.txt", "r", encoding="utf-8") as dosya:
    print(dosya.read(), end="")
```
][
```text
Ece
Mert
Deniz
İpek
```
]

Eğer dosyanın mevcut son satırı `\n` ile bitmiyorsa yeni kayıt son metne bitişebilir. Eklemeden önce satır düzenini bilmek ve gerektiğinde yeni kayda `\n` ile başlamak gerekir.

==== Güvenli Yazma Kontrol Listesi

+ Dosyanın bütün içeriğini değiştirmek istiyorsanız `"w"`, eski veriyi koruyup sona eklemek istiyorsanız `"a"` seçin.
+ Her kaydın ayrı satırda olması gerekiyorsa `\n` karakterini kendiniz ekleyin.
+ Sayı ve diğer veri türlerini dosyaya yazmadan önce metne dönüştürün.
+ `encoding="utf-8"` kullanın ve dosyayı `with` bloğu içinde yönetin.
+ JSON gibi bütün bir belgeyi kaydederken `"a"` ile belge sonuna ikinci bir JSON nesnesi eklemeyin; bu, geçerli tek bir JSON belgesi oluşturmaz.
