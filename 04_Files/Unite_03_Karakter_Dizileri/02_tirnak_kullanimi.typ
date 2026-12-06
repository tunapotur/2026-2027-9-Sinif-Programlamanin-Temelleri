#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Karakter Dizilerinde Tek, Çift ve Üç Tırnak Kullanımı

Tek tırnak ve çift tırnak aynı işi yapar; ikisi de `str` türünde bir değer oluşturur. Metnin içinde kesme işareti varsa dışarıda çift tırnak, metnin içinde çift tırnak varsa dışarıda tek tırnak seçmek kodu daha okunaklı yapar. Kullanılan açılış tırnağıyla kapanış tırnağı aynı olmalıdır.

Üç tırnak (`'''...'''` veya `"""..."""`) ise birden fazla satıra yayılan metinleri oluşturmak için kullanılır. Kodda basılan Enter tuşu, karakter dizisinin içindeki satır sonu olarak korunur. Bu yapı; çok satırlı açıklamalar, adresler ve hazır metin şablonları için uygundur.

#kod-cikti(baslik: "Tek, Çift ve Üç Tırnak Örnekleri", columns: (29em, auto), baslik-yeri: "sag")[
```python
mesaj1 = 'Python öğreniyorum.'
mesaj2 = "Ayşe'nin defteri"
mesaj3 = 'Öğretmen, "Ödevleri kontrol edin." dedi.'

print(mesaj1)
print(mesaj2)
print(mesaj3)

adres = """Atatürk Mahallesi
Cumhuriyet Caddesi No: 15"""
print(adres)

duyuru = '''Yarınki "Kodlama" dersi
saat 10:00'da başlayacaktır.'''
print(duyuru)
```
][
```text
Python öğreniyorum.
Ayşe'nin defteri
Öğretmen, "Ödevleri kontrol edin." dedi.
Atatürk Mahallesi
Cumhuriyet Caddesi No: 15
Yarınki "Kodlama" dersi
saat 10:00'da başlayacaktır.
```
]

Normal tek veya çift tırnaklı bir karakter dizisi kodda doğrudan sonraki satıra geçilerek yazılamaz. Metnin içinde, kullanılan tırnakla aynı tırnak işaretini göstermek için tırnak türünü değiştirmek ya da kaçış karakteri kullanmak gerekir.

#not_block(title: "Dikkat:")[
  Tırnak işaretleri ekrana yazdırılan metnin parçası değildir; metnin nerede başlayıp nerede bittiğini belirtir. Metnin içinde görünmesini istediğimiz tırnaklar ise uygun tırnak seçimi veya kaçış karakteriyle yazılır.
]
