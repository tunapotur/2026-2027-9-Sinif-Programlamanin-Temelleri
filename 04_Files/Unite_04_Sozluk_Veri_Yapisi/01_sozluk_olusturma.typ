#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

== Sözlük Veri Yapısı (Dictionary)

Bir öğrencinin adını, numarasını ve notlarını ayrı değişkenlerde tutmak yerine bütün bu bilgileri tek bir kayıt altında toplayabiliriz. Üstelik her bilgiye bir sıra numarasıyla değil, `"ad"` veya `"numara"` gibi anlamlı bir etiketle ulaşmak isteyebiliriz. Python'da bu ihtiyacı karşılayan veri yapısı *sözlük (`dict`)*tir.

=== Sözlük Oluşturmak ve Anahtar-Değer (key-value) Mantığı

Sözlük, her biri bir *anahtar (key)* ile bir *değer (value)*den oluşan kayıtları saklar. Anahtar, değere ulaşmak için kullanılan benzersiz etikettir; değer ise bu etiketle ilişkilendirilen veridir. Bir anahtar-değer çiftine *öge (item)* denir.

Sözlük oluşturulurken ögeler süslü parantez `{ }` içine yazılır. Anahtar ile değer arasına iki nokta (`:`), ögelerin arasına ise virgül (`,`) konur:

#kod-cikti(baslik: "Sözlük Oluşturma", columns: (1.15fr, 1fr), baslik-yeri: "sag")[
```python
ogrenci = {
    "ad": "Elif",
    "numara": 154,
    "notlar": [80, 90, 85],
    "aktif": True
}

bos_sozluk = {}
print(ogrenci)
print(type(ogrenci))
print(bos_sozluk)
```
][
```text
{'ad': 'Elif', 'numara': 154, 'notlar': [80, 90, 85], 'aktif': True}
<class 'dict'>
{}
```
]

Bu örnekte `"ad"` bir anahtar, `"Elif"` ise bu anahtara bağlı değerdir. Bir değer sayı, metin, mantıksal değer, liste veya başka bir sözlük olabilir. Boş sözlük `{}` ile oluşturulur; `dict()` yazımı da boş bir sözlük üretir.

==== Anahtar ve Değerlerin Kuralları

+ *Anahtarlar benzersizdir.* Aynı sözlükte aynı anahtar iki kez bulunamaz. Bir anahtar yeniden yazılırsa son verilen değer kullanılır.
+ *Anahtarlar değiştirilemez (immutable) türlerden seçilir.* En sık `str` ve `int` kullanılır. `float`, `bool` ve uygun içerikli `tuple` da anahtar olabilir. Liste veya sözlük anahtar olarak kullanılamaz.
+ *Değerlerde tür ve tekrar sınırlaması yoktur.* Farklı anahtarlar aynı değeri taşıyabilir; bir sözlükte farklı türde değerler birlikte bulunabilir.
+ *Ekleme sırası korunur.* Python, sözlüğü yazdırırken ve döngüyle gezerken ögeleri eklenme sırasına göre ele alır. Bu durum anahtarların otomatik olarak alfabetik sıralandığı anlamına gelmez.
+ *Sözlükler değiştirilebilir (mutable).* Oluşturulduktan sonra yeni öge eklenebilir, mevcut değerler güncellenebilir veya ögeler silinebilir.

#kod-cikti(baslik: "Farklı Anahtar Türleri ve Yinelenen Anahtar", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
ornekler = {
    1: "Tam sayı anahtar",
    2.5: "Ondalık anahtar",
    (3, 4): "Demet anahtar",
    False: "Mantıksal anahtar"
}
print(ornekler[1])
print(ornekler[(3, 4)])

puanlar = {"Ali": 70, "Ayşe": 85, "Ali": 90}
print(puanlar)
```
][
```text
Tam sayı anahtar
Demet anahtar
{'Ali': 90, 'Ayşe': 85}
```
]

`puanlar` sözlüğünde `"Ali"` anahtarı iki kez yazıldığı için ilk değer olan `70` kaybolur ve son değer olan `90` geçerli olur. Yinelenen anahtarlar genellikle bir yazım veya veri girişi hatasına işaret eder; bu davranışa güvenerek aynı anahtarı bilinçli olarak tekrarlamak yerine değeri sonradan açıkça güncellemek daha okunaklıdır.

==== `dict()` ile Alternatif Oluşturma

Anahtarlar geçerli birer değişken adı biçimindeyse `dict()` fonksiyonuna ad-değer eşleşmeleri verilebilir. Bu yazımda anahtarlar tırnak içine alınmaz; yine de sonuçta metin türünde anahtara dönüşürler:

#kod-cikti(columns: (1fr, 1fr))[
```python
renkler = dict(kirmizi="#FF0000", mavi="#0000FF")
print(renkler)
print(renkler["mavi"])
```
][
```text
{'kirmizi': '#FF0000', 'mavi': '#0000FF'}
#0000FF
```
]

#not_block(title: "Liste ile Temel Farkı:")[
  Listede elemanlara `liste[0]` gibi konum belirten *indislerle*, sözlükte ise `sozluk["ad"]` gibi anlamlı *anahtarlarla* erişilir. Sözlükte `0` yazmak otomatik olarak ilk ögeyi seçmez; yalnızca `0` adında bir anahtar varsa onun değerini getirir.
]

==== Yaygın Hatalar

- Anahtar ile değer arasında `:` yerine `=` kullanmak, süslü parantezli sözlük yazımında sözdizimi hatasına yol açar.
- Ögelerin arasına virgül koymamak veya metin anahtarının tırnağını unutmak hataya neden olur.
- `ogrenci = {["ad"]: "Elif"}` gibi liste anahtarı kullanmak `TypeError: unhashable type: 'list'` hatası verir.
- Aynı anahtarı iki kez yazıp iki değerin de saklanacağını düşünmek yanlıştır; yalnızca son değer kalır.
