#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Sözlük Kopyalama: copy(), dict() ve Referans Davranışı

Bir sözlüğü başka bir değişkene atamak ile onun kopyasını oluşturmak aynı işlem değildir. Atama işlemi çoğu zaman yeni bir sözlük üretmez; iki değişkenin bellekteki *aynı nesneyi* göstermesini sağlar. Buna referans paylaşımı denir. Kopyalama yöntemini seçerken özellikle iç içe yapıların paylaşılıp paylaşılmadığına dikkat edilmelidir.

==== `yeni = eski`: Yeni Sözlük Değil, Aynı Nesne

`yeni = eski` atamasından sonra `eski` ve `yeni` aynı sözlüğü gösterir. Bir değişken üzerinden yapılan değişiklik, diğer değişkenle bakıldığında da görünür. Python'da iki adın aynı nesneyi gösterip göstermediği `is` operatörüyle kontrol edilebilir:

#kod-cikti(baslik: "Referans Paylaşımı", columns: (1fr, 1fr), baslik-yeri: "sag")[
```python
eski = {"ad": "Elif", "notlar": [80, 90]}
yeni = eski

print(yeni is eski)
yeni["numara"] = 154
yeni["notlar"].append(100)
print(eski)
```
][
```text
True
{'ad': 'Elif', 'notlar': [80, 90, 100], 'numara': 154}
```
]

Burada `yeni` üzerinden eklenen numara ve not, aslında ortak sözlükte değiştirilmiştir. `yeni = eski` işlemi sözlüğün bağımsız bir kopyasını oluşturmaz.

==== `copy()` ve `dict()` ile Sığ Kopya Oluşturma

`eski.copy()` ve `dict(eski)` ifadeleri yeni bir dış sözlük oluşturur. Anahtarlar ve değerler yeni sözlüğe aktarılır. Böylece dış sözlüğe öge ekleme, silme veya mevcut bir anahtara yeni değer atama işlemi özgün sözlüğü etkilemez:

#kod-cikti(baslik: "Dış Sözlüğü Bağımsız Kopyalama", columns: (1.05fr, 1fr), baslik-yeri: "sag")[
```python
eski = {"ad": "Elif", "numara": 154}
kopya1 = eski.copy()
kopya2 = dict(eski)

print(kopya1 is eski)
print(kopya2 is eski)

kopya1["numara"] = 155
kopya2["ad"] = "Deniz"
print("Özgün:", eski)
print("copy():", kopya1)
print("dict():", kopya2)
```
][
```text
False
False
Özgün: {'ad': 'Elif', 'numara': 154}
copy(): {'ad': 'Elif', 'numara': 155}
dict(): {'ad': 'Deniz', 'numara': 154}
```
]

Her iki yöntem de *sığ kopya (shallow copy)* üretir. Yani yeni bir dış sözlük vardır; ancak değer olarak bulunan liste veya iç sözlük gibi değiştirilebilir nesnelerin yenileri oluşturulmaz.

==== İç İçe Yapılarda Sığ Kopya Tuzağı

Sığ kopyada dış sözlükler farklı olsa da içerideki liste veya sözlükler ortak kalabilir. Bu nedenle kopyanın iç listesini değiştirmek özgün sözlüğü de etkiler:

#kod-cikti(baslik: "Sığ Kopyada İç Listenin Paylaşılması", columns: (1.05fr, 1fr), baslik-yeri: "sag")[
```python
eski = {"ad": "Elif", "notlar": [80, 90]}
kopya = eski.copy()

kopya["ad"] = "Deniz"          # Yalnızca dış sözlüğü etkiler.
kopya["notlar"].append(100)    # Ortak iç listeyi değiştirir.

print(kopya is eski)
print(kopya["notlar"] is eski["notlar"])
print("Özgün:", eski)
print("Kopya:", kopya)
```
][
```text
False
True
Özgün: {'ad': 'Elif', 'notlar': [80, 90, 100]}
Kopya: {'ad': 'Deniz', 'notlar': [80, 90, 100]}
```
]

`"ad"` anahtarına yeni bir değer atamak yalnızca kopyanın dış sözlüğünü değiştirir. Buna karşılık `"notlar"` ile ulaşılan liste iki sözlükte de aynı nesne olduğundan `append()` sonucu her ikisinde görünür.

==== Gerekirse `copy.deepcopy()` ile Derin Kopya

İç içe bütün değiştirilebilir yapıların da bağımsız olması gerekiyorsa `copy` modülündeki `deepcopy()` kullanılabilir. *Derin kopya*, içerideki listelerin ve sözlüklerin de yeni nesnelerini oluşturur:

#kod-cikti(baslik: "Derin Kopya ile İç Yapıları Ayırma", columns: (1fr, 1fr))[
```python
from copy import deepcopy

eski = {"ad": "Elif", "notlar": [80, 90]}
kopya = deepcopy(eski)
kopya["notlar"].append(100)

print("Özgün:", eski)
print("Kopya:", kopya)
print(kopya["notlar"] is eski["notlar"])
```
][
```text
Özgün: {'ad': 'Elif', 'notlar': [80, 90]}
Kopya: {'ad': 'Elif', 'notlar': [80, 90, 100]}
False
```
]

#not_block(title: "Doğru Yöntemi Seçme:")[
  Yalnızca aynı sözlüğe ikinci bir ad vermek istiyorsan `yeni = eski` yeterlidir. Dış sözlüğü ayırmak için `copy()` veya `dict()` kullanılabilir. İç içe listelerin ve sözlüklerin de tamamen ayrılması gerektiğinde `deepcopy()` tercih edilir. Derin kopyalama daha fazla iş ve bellek gerektirdiğinden her durumda zorunlu değildir.
]

==== Yaygın Hatalar

- `yeni = eski` işlemini bağımsız kopyalama sanmak ve iki addan birindeki değişikliğin diğerini etkilemesine şaşırmak.
- `copy()` sonrasında iç listelerin de bağımsız olduğunu düşünmek; sığ kopya iç yapıları paylaşır.
- `is` ile `==` operatörlerini karıştırmak. `is` nesne kimliğini, `==` ise içerik eşitliğini karşılaştırır.
- Gerekmediği hâlde her sözlükte `deepcopy()` kullanmak; basit ve tek düzeyli sözlüklerde `copy()` ya da `dict()` yeterlidir.
