#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== Kaçış Karakterleri (`\n`, `\t`, `\\`, `\'`)

Karakter dizilerinde ters eğik çizgi (`\`), kendisinden sonra gelen karaktere özel bir anlam kazandırır. Ters eğik çizgi ve onu izleyen karakterden oluşan yapıya *kaçış karakteri (escape sequence)* denir. Bu yapılar ekranda yeni satır veya sekme oluşturmak ya da normalde özel anlamı olan tırnak ve ters eğik çizgiyi metnin içine yazmak için kullanılır.

- *`\n`:* İmleci yeni satırın başına geçirir.
- *`\t`:* Bir sonraki sekme durağına kadar yatay boşluk bırakır; sütunlu metinler oluşturmayı kolaylaştırır.
- *`\\`:* Metnin içinde tek bir `\` karakteri gösterir. Dosya yollarında özellikle önemlidir.
- *`\'` ve `\"`:* Tırnak işaretinin karakter dizisini sonlandırmadan metnin içinde yer almasını sağlar.

#kod-cikti(baslik: "Kaçış Karakterlerinin Ekrana Etkisi", columns: (30em, auto), baslik-yeri: "sol")[
```python
print("Ad: Ece\nSınıf: 9-A")
print("Ders\tNot\nMatematik\t90")
print("C:\\Python314\\ornek.py")
print('Python\'u seviyorum.')
print("Öğrenci, \"Hazırım.\" dedi.")
```
][
```text
Ad: Ece
Sınıf: 9-A
Ders	Not
Matematik	90
C:\Python314\ornek.py
Python'u seviyorum.
Öğrenci, "Hazırım." dedi.
```
]

#not_block(title: "Yaygın Hata:")[
  Windows dosya yolunu `"C:\Yeni\test.py"` biçiminde yazarsanız `\t` sekme olarak yorumlanır ve yol bozulur. Bunun yerine `\\` kaçış karakterini kullanarak `"C:\\Yeni\\test.py"` şeklinde yazılmalıdır.
]
