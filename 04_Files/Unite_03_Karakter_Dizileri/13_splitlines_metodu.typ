#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== splitlines() Metodu ile Metni Satırlara Ayırma

`splitlines()` metodu, çok satırlı bir karakter dizisini satır sonlarından bölerek satırlardan oluşan bir liste döndürür. Varsayılan kullanımda satır sonu karakterleri sonuç listesine dâhil edilmez. Bu metot özellikle bir dosyadan okunan ya da kullanıcıdan çok satırlı alınan metni satır satır işlemek için kullanışlıdır.

Python'da yaygın satır sonu gösterimleri Unix/Linux sistemlerindeki `\n`, Windows dosyalarında sık görülen `\r\n` ve eski Mac biçimindeki `\r` karakterleridir. `splitlines()` bu yaygın biçimlerin yanında Unicode'un tanıdığı diğer satır ayırıcılarını da tanır. Böylece farklı kaynaklardan gelen satır sonlarını ayrı ayrı ele almak gerekmez.

#kod-cikti(baslik: "Farklı Satır Sonu Türlerini Tanıma", columns: (30em, auto), baslik-yeri: "sag")[
```python
metin = "Birinci\nİkinci\r\nÜçüncü\rDördüncü"
satirlar = metin.splitlines()

print(satirlar)
print("Satır sayısı:", len(satirlar))
```
][
```text
['Birinci', 'İkinci', 'Üçüncü', 'Dördüncü']
Satır sayısı: 4
```
]

`splitlines()` ile `split()` aynı işi yapmaz. Argümansız `split()` metni boşluklara göre *kelimelere* ayırırken `split("\n")` yalnızca belirtilen `\n` karakterinden böler. `split("\n")` kullanıldığında Windows satır sonundaki `\r` karakteri satırın sonunda kalabilir; `splitlines()` ise `\r\n` ikilisini tek satır sonu olarak işler.

#kod-cikti(baslik: "split() ve splitlines() Farkı", columns: (30em, auto), baslik-yeri: "sag")[
```python
metin = "A\r\nB\nC"
print("split(\\n):", metin.split("\n"))
print("splitlines():", metin.splitlines())

cumle = "Python ile kod\nYeni satır"
print("Argümansız split():", cumle.split())
```
][
```text
split(\n): ['A\r', 'B', 'C']
splitlines(): ['A', 'B', 'C']
Argümansız split(): ['Python', 'ile', 'kod', 'Yeni', 'satır']
```
]

Satır sonu karakterlerinin listede korunması gerektiğinde `keepends=True` argümanı kullanılır. Böylece her satırın hangi satır sonuyla bittiği incelenebilir veya metin aynı satır sonlarıyla yeniden oluşturulabilir. Son satırın ardından ayırıcı yoksa son listede de satır sonu bulunmaz.

`splitlines()` boş satırları listede boş metin (`""`) olarak korur. Ancak metnin en sonundaki tek satır sonu için fazladan bir boş eleman üretmez; bu davranış `split("\n")` ile yapılan bölmeden farklıdır. Boş karakter dizisinin `splitlines()` sonucu ise boş listedir.

#kod-cikti(baslik: "Satır Sonlarını Koruma ve Boş Satırlar", columns: (30em, auto), baslik-yeri: "sag")[
```python
metin = "Ad\nSınıf\r\nNot"
print(metin.splitlines())
print(metin.splitlines(keepends=True))

ornek = "Başlık\n\nGövde\n"
print("Boş satırlı:", ornek.splitlines())
print("split(\\n):", ornek.split("\n"))
print("Boş metin:", "".splitlines())
```
][
```text
['Ad', 'Sınıf', 'Not']
['Ad\n', 'Sınıf\r\n', 'Not']
Boş satırlı: ['Başlık', '', 'Gövde']
split(\n): ['Başlık', '', 'Gövde', '']
Boş metin: []
```
]

Dosya işlemlerinde `dosya.read()` bütün içeriği tek karakter dizisi olarak verir. Bu içerik `dosya.read().splitlines()` biçiminde satır sonlarından arındırılmış bir listeye dönüştürülebilir. Buna karşılık `dosya.readlines()` satırları genellikle satır sonu karakterleriyle birlikte okur. Dosya açılırken `encoding="utf-8"` belirtmek Türkçe karakterlerin doğru okunmasına yardımcı olur.

Aşağıdaki örnek, `dosya.read()` sonucuna benzer bir içeriği satır satır gezerek her satırdaki virgüllü alanları ayırır. Gerçek bir dosyada aynı döngü `with open("notlar.txt", encoding="utf-8") as dosya:` bloğu içinde `dosya.read().splitlines()` ile kurulabilir.

#kod-cikti(baslik: "Dosya İçeriğini Satır Satır İşleme Mantığı", columns: (30em, auto), baslik-yeri: "sag")[
```python
dosya_icerigi = "Ece,92\nAli,85\n"

for satir in dosya_icerigi.splitlines():
    ad, puan = satir.split(",")
    print(f"{ad}: {puan}")
```
][
```text
Ece: 92
Ali: 85
```
]

#not_block(title: "Yöntem Seçimi:")[
  Satırları almak için `splitlines()`, kelimeleri almak için çoğunlukla `split()`, belirli bir ayraçla ayrılmış alanları almak için `split(ayrac)` kullanılır. Satır sonlarını da saklamanız gerekiyorsa `splitlines(keepends=True)` uygun seçimdir.
]
