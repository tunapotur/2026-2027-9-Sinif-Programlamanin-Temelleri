#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== Sözlük Yapılarını JSON Formatında Saklama ve Okuma

Bir sözlüğü `write(str(ogrenci))` biçiminde dosyaya yazmak mümkün görünse de bu metin güvenilir bir veri dosyası biçimi değildir. Python sözlük gösterimindeki tek tırnak, `True` ve `None` gibi ifadeler başka programlar tarafından anlaşılmayabilir. Bunun yerine yapılandırılmış veriler için *JSON (JavaScript Object Notation)* kullanılır.

JSON; sözlük, liste, metin, sayı ve mantıksal değer gibi yapıları metin biçiminde saklamaya yarayan yaygın bir veri değişim formatıdır. JSON dosyaları genellikle `.json` uzantısı taşır ve farklı programlama dilleri tarafından okunabilir.

==== Python ile JSON Arasındaki Tür Dönüşümleri

#icerik-tablo(
  tablo_baslik: "Temel Tür Karşılıkları",
  sutunlar: (1fr, 1fr, 1.35fr),
  sutun_basliklari: ("Python", "JSON", "json.load() sonrası"),
  icerik_hizalama: left,
  [`dict`], [`object`], [`dict`],
  [`list`, `tuple`], [`array`], [`list`],
  [`str`], [`string`], [`str`],
  [`int`, `float`], [`number`], [`int` veya `float`],
  [`True`, `False`], [`true`, `false`], [`True`, `False`],
  [`None`], [`null`], [`None`],
)

JSON bir *metin formatıdır*, fakat içindeki sayılar ve mantıksal değerler Python'a okunduğunda yeniden ilgili türlere dönüşür. Örneğin JSON'daki `14` değeri `json.load()` sonrasında metin `"14"` değil, tam sayı `14` olur. Bir `tuple` JSON'a `array` olarak kaydedilir ve geri okunduğunda `list` olur. `set` gibi JSON karşılığı olmayan türler doğrudan kaydedilemez ve `TypeError` oluşturur.

#not_block(title: "JSON Anahtar Kuralı:")[
  JSON nesnesindeki anahtarlar *çift tırnak içindeki metinlerdir*. Python sözlüğündeki sayısal bir anahtar kaydedilirken metne dönüştürülür. Örneğin `101` anahtarı, dosyadan geri okunduğunda `"101"` olur. Karışıklığı önlemek için JSON'a kaydedilecek sözlüklerde anahtarları baştan `str` olarak kullanın.
]

==== json.dump(): Sözlüğü Dosyaya Kaydetme

`json.dump(veri, dosya)` fonksiyonu Python verisini JSON'a dönüştürür ve açık dosyaya yazar. Kullanmadan önce standart `json` modülü içe aktarılmalıdır:

#kod-blok(width: 100%)[
```python
import json

with open("ogrenci.json", "w", encoding="utf-8") as dosya:
    json.dump(ogrenci, dosya, ensure_ascii=False, indent=4)
```
]

- İlk argüman kaydedilecek Python verisidir.
- İkinci argüman yazma için açılmış dosya nesnesidir.
- `ensure_ascii=False`, Türkçe karakterlerin `Çağla` yerine `\u00c7a\u011fla` gibi kaçış dizileriyle yazılmasını önler. Her iki gösterim de okunabilir; bu seçenek dosyanın insan tarafından daha kolay okunmasını sağlar.
- `indent=4`, JSON'u dört boşluklu girintilerle düzenli biçimde yazar. Verinin anlamını değiştirmez; yalnızca görünümü düzenler.
- JSON belgesinin tamamı yeniden kaydedildiği için genellikle `"w"` modu kullanılır. Dosya metin modunda ve `encoding="utf-8"` ile açılmalıdır.

==== json.load(): Dosyadan Python Verisi Okuma

`json.load(dosya)`, okuma için açılmış JSON dosyasındaki veriyi Python nesnesine dönüştürür:

#align(center)[*Kaydet, geri oku ve türleri koru*]
#grid(
    columns: (1.75fr, 1fr),
    gutter: 10pt,
    align: horizon,
    [
        #kod-blok(width: 100%)[
            ```python
import json

ogrenci = {
    "ad": "Çağla",
    "yas": 14,
    "aktif": True,
    "notlar": [80, 90],
    "adres": None,
}

with open("ogrenci.json", "w", encoding="utf-8") as dosya:
    json.dump(ogrenci, dosya, ensure_ascii=False, indent=4)

with open("ogrenci.json", "r", encoding="utf-8") as dosya:
    okunan = json.load(dosya)

print("Ad:", okunan["ad"])
print("Yaş:", okunan["yas"])
print("Yaşın türü:", type(okunan["yas"]))
print("Aktif:", okunan["aktif"])
print("Notlar türü:", type(okunan["notlar"]))
```
        ]
    ],
    [
        #output-box()[
            ```text
Ad: Çağla
Yaş: 14
Yaşın türü: <class 'int'>
Aktif: True
Notlar türü: <class 'list'>
```
        ]
        

#output-box(title: "ogrenci.json İçeriği")[
```json
{
    "ad": "Çağla",
    "yas": 14,
    "aktif": true,
    "notlar": [
        80,
        90
    ],
    "adres": null
}
```
]

    ]
)

Aynı program önce sözlüğü kaydeder, ardından dosyadan okur. Ekran çıktısında JSON'daki `true` değerinin Python'da `True` olduğuna dikkat edin.

==== Sayısal Anahtarların Metne Dönüşmesi

#kod-cikti(columns: (2fr, 1fr))[
```python
import json

numaralar = {101: "Ece", 102: "Mert"}
with open("numaralar.json", "w", encoding="utf-8") as dosya:
    json.dump(numaralar, dosya, ensure_ascii=False)

with open("numaralar.json", "r", encoding="utf-8") as dosya:
    okunan = json.load(dosya)

print(okunan)
print(okunan["101"])
print(type(next(iter(okunan))))
```
][
```text
{'101': 'Ece', '102': 'Mert'}
Ece
<class 'str'>
```
]

Bu nedenle geri okunan sözlükte `okunan[101]` ile arama yapmak `KeyError` verir; doğru anahtar `"101"` metnidir.

==== Biçim Kuralları ve Sık Hatalar

- JSON'da metinler ve anahtarlar *çift tırnak* kullanır. Python'daki `'Ece'` gösterimi geçerli JSON değildir; `"Ece"` yazılmalıdır.
- Mantıksal değerler JSON'da küçük harfle `true` ve `false`, boş değer ise `null` olur.
- Son elemandan sonra virgül bırakmak (trailing comma) geçerli JSON değildir.
- Dosya boşsa veya JSON biçimi bozuksa `json.load()` `json.JSONDecodeError` oluşturur. Bu hata `FileNotFoundError` ile aynı değildir.
- `dump` ve `load` dosya nesnesiyle çalışır. `dumps` metin döndürür, `loads` ise JSON içeren metni çözümler; sonlarındaki `s` harfine dikkat edin.

#not_block(title: "Güvenlik:")[
  JSON verisini Python kodu gibi çalıştırmayın veya `eval()` ile çözümlemeyin. `json.load()` yalnızca veriyi okur ve güvenli, standart çözümleme yoludur. Bozuk JSON dosyasını hemen `"w"` ile silmek yerine önce içeriğini ve yedeğini kontrol edin.
]
