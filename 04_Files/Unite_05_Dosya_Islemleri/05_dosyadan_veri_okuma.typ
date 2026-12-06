#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Dosyadan Veri Okuma Yöntemleri (read(), readline(), readlines() ve for ile Satır Satır Okuma)

Python, metin dosyalarını farklı büyüklüklerde okuyabilmek için birkaç yöntem sunar. Hangi yöntemin seçileceği; dosyanın boyutuna, bütün metne mi yoksa satırlara mı ihtiyaç duyulduğuna bağlıdır.

Bu bölümdeki örneklerde `dersler.txt` dosyasının aşağıdaki içeriğe sahip olduğunu ve her satırın `\n` ile bittiğini varsayalım:

#output-box(title: "dersler.txt İçeriği")[
```text
Matematik
Fizik
Bilişim
```
]

#icerik-tablo(
  tablo_baslik: "Okuma Yöntemlerinin Karşılaştırılması",
  sutunlar: (1fr, 1.45fr, 1.5fr),
  sutun_basliklari: ("Yöntem", "Döndürdüğü veri", "Uygun kullanım"),
  icerik_hizalama: left,
  [`read()`], [Bütün içeriği tek `str` olarak verir.], [Küçük dosyalar, metnin tamamı],
  [`readline()`], [Bir sonraki satırı `str` olarak verir.], [Adım adım tek satır okuma],
  [`readlines()`], [Satırlardan oluşan bir `list` verir.], [Küçük dosyalarda satır listesi],
  [`for satir in dosya`], [Her turda bir satır verir.], [Bellek dostu satır satır işleme],
)

==== read(): Bütün Dosyayı Okuma

`read()`, dosya imlecinin bulunduğu konumdan dosyanın sonuna kadar bütün metni tek karakter dizisi olarak döndürür. `repr()` ile yazdırıldığında satır sonu karakterleri `\n` biçiminde görünür:

#kod-cikti(columns: (1.2fr, 1fr))[
```python
with open("dersler.txt", "r", encoding="utf-8") as dosya:
    icerik = dosya.read()

print(repr(icerik))
print(type(icerik))
```
][
```text
'Matematik\nFizik\nBilişim\n'
<class 'str'>
```
]

Çok büyük dosyalarda `read()` bütün içeriği aynı anda belleğe alacağı için dikkatli kullanılmalıdır.

==== readline(): Bir Satır Okuma

Her `readline()` çağrısı imlecin bulunduğu yerden bir sonraki satırı okur ve imleci ilerletir. Satır sonu varsa döndürülen metne `\n` de dâhildir:

#kod-cikti(columns: (1.2fr, 1fr))[
```python
with open("dersler.txt", "r", encoding="utf-8") as dosya:
    birinci = dosya.readline()
    ikinci = dosya.readline()

print(repr(birinci))
print(repr(ikinci))
```
][
```text
'Matematik\n'
'Fizik\n'
```
]

Dosyanın sonuna ulaşıldıktan sonra yapılan `readline()` çağrıları boş karakter dizisi (`""`) döndürür.

==== readlines(): Satırları Listeye Alma

`readlines()`, kalan satırları bir liste olarak döndürür. *Listede her satırın sonundaki `\n` karakteri korunur*; yalnızca dosyanın son satırında satır sonu yoksa o eleman `\n` içermez:

#kod-cikti(columns: (1.2fr, 1fr), baslik: "Liste elemanları satır sonlarını taşır")[
```python
with open("dersler.txt", "r", encoding="utf-8") as dosya:
    satirlar = dosya.readlines()

print(satirlar)
print(type(satirlar))
print("Satır sayısı:", len(satirlar))
```
][
```text
['Matematik\n', 'Fizik\n', 'Bilişim\n']
<class 'list'>
Satır sayısı: 3
```
]

==== for ile Satır Satır Okuma

Dosya nesnesi üzerinde doğrudan `for` döngüsü kurulabilir. Her turda bir satır elde edilir. Bu yöntem, bütün satırları önce listeye almadığı için özellikle büyük dosyalarda bellek açısından daha verimlidir:

#kod-cikti(columns: (1.25fr, 1fr))[
```python
with open("dersler.txt", "r", encoding="utf-8") as dosya:
    for satir in dosya:
        print(satir.strip())
```
][
```text
Matematik
Fizik
Bilişim
```
]

Burada `strip()`, satırın başındaki ve sonundaki boşluk karakterleriyle birlikte `\n` karakterini de kaldırır. Yalnızca satır sonunu kaldırmak isterseniz `satir.rstrip("\n")` kullanabilirsiniz. `print(satir)` yerine `print(satir.strip())` kullanılması, hem satırın kendi `\n` karakteri hem de `print()` tarafından eklenen satır sonu nedeniyle oluşabilecek fazladan boş satırları önler.

#not_block(title: "Satır Sonu Kuralı:")[
  `for` döngüsü ve `readline()` de satır sonu karakterlerini korur. `readlines()` satır sonlarını temizlemez; temizleme işlemi programcı tarafından yapılır.
]

==== Dosya İmleci ve İçeriğin Tüketilmesi

Okuma yöntemleri dosya imlecini ilerletir. Dosya sonuna gelindikten sonra yeniden `read()` çağrılırsa yeni veri kalmadığı için boş metin döner:

#kod-cikti(columns: (1.2fr, 1fr))[
```python
with open("dersler.txt", "r", encoding="utf-8") as dosya:
    ilk_okuma = dosya.read()
    ikinci_okuma = dosya.read()
    print("İkinci okuma:", repr(ikinci_okuma))

    dosya.seek(0)
    print("Başa dönünce:", dosya.readline().strip())
```
][
```text
İkinci okuma: ''
Başa dönünce: Matematik
```
]

`seek(0)` imleci dosyanın başına taşır. Alternatif olarak dosyayı yeniden açmak da okuma konumunu başa getirir.
