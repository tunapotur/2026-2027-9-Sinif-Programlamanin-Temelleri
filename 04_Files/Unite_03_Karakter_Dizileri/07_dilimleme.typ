#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Dilimleme (Slicing)

Bir karakter dizisinden tek karakter yerine belirli bir aralıktaki karakterleri almak için *dilimleme* kullanılır. Genel yazım `metin[baslangic:bitis:adim]` biçimindedir. Başlangıç indeksindeki karakter dilime *dâhil*, bitiş indeksindeki karakter ise *hariçtir*. Adım belirtilmezse `1` kabul edilir.

Başlangıç boş bırakılırsa dilim baştan, bitiş boş bırakılırsa sona kadar alınır. Pozitif adım soldan sağa, negatif adım sağdan sola ilerler. `metin[::-1]` ifadesi bu nedenle metnin tersini üretir. Dilimleme asıl karakter dizisini değiştirmez; seçilen karakterlerden yeni bir karakter dizisi oluşturur.

#kod-cikti(baslik: "Dilimleme Örnekleri", columns: (30em, auto), baslik-yeri: "sag")[
```python
metin = "PROGRAMLAMA"

print("0 dahil, 7 hariç:", metin[0:7])
print("Baştan 4. indekse kadar:", metin[:4])
print("7. indeksten sona:", metin[7:])
print("Son 4 karakter:", metin[-4:])
print("Baştan sona ikişer adım:", metin[::2])
print("2'den 8'e ikişer adım:", metin[2:8:2])
print("Ters metin:", metin[::-1])
```
][
```text
0 dahil, 7 hariç: PROGRAM
Baştan 4. indekse kadar: PROG
7. indeksten sona: LAMA
Son 4 karakter: LAMA
Baştan sona ikişer adım: PORMAA
2'den 8'e ikişer adım: ORM
Ters metin: AMALMARGORP
```
]

Negatif adımda başlangıcın solda değil sağda olduğunu düşünmek gerekir. Örneğin `metin[8:2:-1]`, `8.` indeksten başlayıp `2.` indekse gelmeden durur; karakterleri ters sırada seçer. Adım olarak `0` kullanılamaz; böyle bir kullanım `ValueError: slice step cannot be zero` hatası verir.

#not_block(title: "En Sık Yapılan Hata:")[
  Bitiş indeksi sonuca dâhil edilmez. `metin[1:4]` ifadesi `1, 2, 3` indekslerindeki karakterleri verir; `4.` indeksteki karakteri vermez.
]
