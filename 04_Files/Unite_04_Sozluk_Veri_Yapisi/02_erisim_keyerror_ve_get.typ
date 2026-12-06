#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Sözlük Elemanlarına Erişim: \[\] ile Erişim, KeyError ve get() Metodu

Sözlükteki bir değeri okumak için sözlük adından sonra köşeli parantez içinde anahtar yazılır: `sozluk[anahtar]`. Erişimde konum değil, anahtarın kendisi kullanılır.

#kod-cikti(baslik: "Köşeli Parantez ile Erişim", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
urun = {"ad": "Kalem", "fiyat": 25, "stok": 40}

print(urun["ad"])
print(urun["fiyat"])
print(f"Stokta {urun['stok']} adet {urun['ad']} var.")
```
][
```text
Kalem
25
Stokta 40 adet Kalem var.
```
]

Anahtar adı birebir eşleşmelidir. Metin anahtarlarında büyük-küçük harf farkı önemlidir: `"ad"` ile `"Ad"` farklı anahtarlardır. Benzer biçimde `1` sayısal anahtarı ile `"1"` metin anahtarı da aynı şey değildir.

==== Olmayan Anahtar ve `KeyError`

Köşeli parantezle sözlükte bulunmayan bir anahtara erişilmeye çalışılırsa `KeyError` oluşur. Hata yakalanmazsa program o satırda durur. Özellikle kullanıcıdan gelen veya isteğe bağlı olan alanlarda bu durum önceden düşünülmelidir:

#kod-cikti(baslik: "KeyError İstisnasını Yakalama", columns: (1.1fr, 1fr), baslik-yeri: "sag")[
```python
urun = {"ad": "Kalem", "fiyat": 25}

try:
    print(urun["renk"])
except KeyError:
    print("Hata: 'renk' anahtarı sözlükte yok.")

print("Program çalışmaya devam ediyor.")
```
][
```text
Hata: 'renk' anahtarı sözlükte yok.
Program çalışmaya devam ediyor.
```
]

Yakalanmayan hatanın traceback mesajındaki son satır `KeyError: 'renk'` biçiminde görünür. Buradaki `'renk'`, bulunamayan anahtarı belirtir.

==== `get()` ile Güvenli Erişim

`get()` metodu da anahtarın değerini getirir; ancak anahtar yoksa `KeyError` üretmek yerine varsayılan olarak `None` döndürür. İstenirse ikinci argümanla farklı bir varsayılan değer belirlenebilir:

#kod-cikti(baslik: "get() ve Varsayılan Değer", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
urun = {"ad": "Kalem", "fiyat": 25}

print(urun.get("ad"))
print(urun.get("renk"))
print(urun.get("renk", "Belirtilmemiş"))
print(urun.get("fiyat", 0))
print(urun)
```
][
```text
Kalem
None
Belirtilmemiş
25
{'ad': 'Kalem', 'fiyat': 25}
```
]

İkinci argüman yalnızca anahtar bulunmadığında kullanılır. Anahtar varsa sözlükteki gerçek değer döner; örneğin `urun.get("fiyat", 0)` ifadesi `0` değil `25` döndürür. Ayrıca `get()` sözlüğe yeni öge *eklemez* ve mevcut değeri değiştirmez.

#icerik-tablo(
  tablo_baslik: "Köşeli Parantez ve get() Karşılaştırması",
  sutunlar: (1fr, 1fr, 1fr),
  sutun_basliklari: ("Durum", "`sozluk[anahtar]`", "`sozluk.get(anahtar)`"),
  icerik_hizalama: (left + horizon, left + horizon, left + horizon),
  dikey-bosluk: 7pt,
  [Anahtar var], [Değeri döndürür], [Değeri döndürür],
  [Anahtar yok], [`KeyError` oluşturur], [`None` döndürür],
  [Varsayılan belirleme], [Doğrudan desteklemez], ["`get(anahtar, varsayilan)` ile destekler"],
)

==== Hangisi Tercih Edilmeli?

+ Anahtarın bulunması zorunluysa ve yokluğu gerçekten hata sayılıyorsa `[]` kullanılabilir.
+ Anahtar isteğe bağlıysa veya eksik veri için anlamlı bir yedek değer varsa `get()` daha uygundur.
+ Eksik anahtarı ayrı bir mesajla yönetmek gerektiğinde `try-except KeyError` ya da `if anahtar in sozluk` kontrolü kullanılabilir.

#kod-cikti(baslik: "Kullanıcıya Anlamlı Varsayılan Gösterme", columns: (1fr, 1fr))[
```python
ogrenci = {"ad": "Ece", "numara": 112}
kulup = ogrenci.get("kulup", "Kulüp kaydı yok")
print(f"Öğrenci: {ogrenci['ad']}")
print(f"Kulüp: {kulup}")
```
][
```text
Öğrenci: Ece
Kulüp: Kulüp kaydı yok
```
]

#not_block(title: "Dikkat:")[
  `get()` çağrısının `None` döndürmesi her zaman anahtarın olmadığı anlamına gelmez. Sözlükte anahtar bulunup değeri açıkça `None` olarak da atanmış olabilir. Bu ikisini ayırt etmek gerekiyorsa `"anahtar" in sozluk` kontrolü yapılmalıdır.
]

==== Yaygın Hatalar

- `urun[0]` yazarak ilk ögeye ulaşmaya çalışmak; `0` anahtarı tanımlı değilse `KeyError` oluşur.
- Anahtarı yanlış yazmak veya büyük-küçük harf farkını gözden kaçırmak.
- `get("renk", "Bilinmiyor")` çağrısının sözlüğe `"renk"` anahtarını eklediğini sanmak.
- `urun.get["fiyat"]` yazmak; `get` bir metot olduğu için köşeli parantez değil, normal parantezle çağrılır: `urun.get("fiyat")`.
