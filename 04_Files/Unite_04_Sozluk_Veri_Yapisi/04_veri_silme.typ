#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Sözlüklerden Veri Silme (del, pop() ve clear())

Sözlükten silme işlemi, bir anahtarı ve ona bağlı değeri birlikte kaldırır. Yalnızca anahtarı veya yalnızca değeri sözlükte bırakmak söz konusu değildir. İşlemin amacına göre `del`, `pop()` veya `clear()` kullanılır.

==== `del` ile Belirli Bir Ögeyi Silme

`del sozluk[anahtar]` ifadesi belirtilen ögeyi siler ve bir değer döndürmez. Anahtar yoksa `KeyError` oluşur:

#kod-cikti(baslik: "del Kullanımı", columns: (1fr, 1fr))[
```python
oturum = {"kullanici": "deniz", "tema": "koyu", "dil": "tr"}
del oturum["tema"]
print(oturum)
```
][
```text
{'kullanici': 'deniz', 'dil': 'tr'}
```
]

`del` bir ifadedir, metot değildir; bu nedenle `oturum.del("tema")` biçiminde kullanılmaz. `del oturum` yazmak ise yalnızca bir ögeyi değil, `oturum` değişkeninin kendisini ortadan kaldırır. Sonraki satırlarda bu ada erişmek `NameError` oluşturabilir.

==== `pop()` ile Silme ve Değeri Alma

`pop(anahtar)`, belirtilen ögeyi sözlükten kaldırır ve *silinen değeri geri döndürür*. Böylece silinen bilgi daha sonra kullanılabilir. Anahtar yoksa, varsayılan değer verilmediğinde `KeyError` oluşur:

#kod-cikti(baslik: "pop() ile Silinen Değeri Kullanma", columns: (1.05fr, 1fr), baslik-yeri: "sag")[
```python
envanter = {"Kalem": 30, "Defter": 20, "Silgi": 10}
satilan = envanter.pop("Defter")

print(f"Satılan defter sayısı: {satilan}")
print("Kalan envanter:", envanter)

# Anahtar yoksa hata yerine 0 döndürür.
sonuc = envanter.pop("Kalemtıraş", 0)
print("Çıkarılan kalemtıraş sayısı:", sonuc)
print("Son envanter:", envanter)
```
][
```text
Satılan defter sayısı: 20
Kalan envanter: {'Kalem': 30, 'Silgi': 10}
Çıkarılan kalemtıraş sayısı: 0
Son envanter: {'Kalem': 30, 'Silgi': 10}
```
]

İkinci argüman olan `0`, yalnızca anahtar bulunmadığında döndürülen varsayılan değerdir. Sözlüğe `"Kalemtıraş": 0` ögesi eklemez. Listelerdeki `pop()` son elemanı çıkarabilirken sözlüklerde silinecek anahtar belirtilmelidir; `sozluk.pop()` tek başına kullanılamaz.

==== `clear()` ile Bütün Ögeleri Silme

`clear()` metodu sözlükteki bütün anahtar-değer çiftlerini kaldırır. Değişken kullanılabilir kalır ve boş bir sözlüğü gösterir:

#kod-cikti(columns: (1fr, 1fr))[
```python
sepet = {"Kalem": 2, "Defter": 1, "Silgi": 3}
sepet.clear()
print(sepet)
print("Öge sayısı:", len(sepet))
```
][
```text
{}
Öge sayısı: 0
```
]

#icerik-tablo(
  tablo_baslik: "Silme Yöntemlerinin Karşılaştırılması",
  sutunlar: (1fr, 1.2fr, 1fr, 1fr),
  sutun_basliklari: ("Yöntem", "İşlev", "Dönen Değer", "Anahtar Yoksa"),
  icerik_hizalama: (left + horizon, left + horizon, left + horizon, left + horizon),
  dikey-bosluk: 7pt,
  ["`del s[k]`"], [Belirtilen ögeyi siler], [Değer döndürmez], [`KeyError`],
  ["`s.pop(k)`"], [Ögeyi silip değeri verir], [Silinen değer], [`KeyError`],
  ["`s.pop(k, v)`"], [Varsayılanlı güvenli silme], [Değer veya `v`], [`v` döndürür],
  ["`s.clear()`"], [Tüm ögeleri siler], [`None`], [Hata oluşmaz],
)

==== Güvenli Silme Kararı

Silinecek anahtarın varlığı kesin değilse `in` ile ön kontrol yapılabilir veya `pop()` için varsayılan değer kullanılabilir:

#kod-cikti(columns: (1fr, 1fr))[
```python
ayarlar = {"tema": "koyu", "dil": "tr"}

if "bildirim" in ayarlar:
    del ayarlar["bildirim"]
else:
    print("Bildirim ayarı zaten yok.")

eski_dil = ayarlar.pop("dil", "tr")
print("Kaldırılan dil ayarı:", eski_dil)
```
][
```text
Bildirim ayarı zaten yok.
Kaldırılan dil ayarı: tr
```
]

#not_block(title: "Döngüde Silme Uyarısı:")[
  Bir sözlük üzerinde doğrudan `for` döngüsüyle gezinirken aynı sözlükten öge eklemek veya silmek `RuntimeError: dictionary changed size during iteration` hatasına yol açabilir. Silinecek anahtarları önce ayrı bir listede toplamak veya `list(sozluk)` üzerinden gezinmek güvenli yaklaşımlardır.
]

==== Yaygın Hatalar

- Listelerdeki gibi `remove()` kullanmaya çalışmak; sözlüklerin `remove()` metodu yoktur.
- `pop()` metodunun silinen değeri döndürdüğünü unutup sonucu kullanmamak veya tam tersine `del` işleminden değer döndürmesini beklemek.
- Olmayan anahtarda `del` ya da varsayılansız `pop()` kullanarak `KeyError` oluşmasına neden olmak.
- `clear()` yerine `del sozluk` yazmak; ilki sözlüğü boşaltırken ikincisi değişken adını kaldırır.
- `pop("anahtar", varsayilan)` işleminin varsayılan değeri sözlüğe eklediğini sanmak.
