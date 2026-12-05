#import "/pageGeneralConfig.typ": *
#import "/lib/flowchart.typ": *
#import "/lib/kod-bloklari.typ": *
#import "/lib/not-block.typ": *

#show: conf

= Algoritma ve Akış Şeması Örnekleri
=== 4.10.5 – 4.10.10 Çalışma Soruları

Bu dosyadaki her soru; *soru metni*, *örnek ekran çıktısı*, *Python cevabı* ve Bölüm 1'deki biçimde çizilmiş *akış şeması* ile birlikte verilmiştir.

== 4.10.5. Girilen Sayının Asal Sayı Olup Olmadığının Kontrolü

*Soru:* Kullanıcının girdiği pozitif tam sayının *asal sayı* olup olmadığını bulan programı yazınız. (Yalnızca 1'e ve kendisine bölünebilen, 1'den büyük tam sayılara asal sayı denir.) Program, `i = 1`'den sayıya kadar tüm değerler için `sayi % i == 0` koşulunu kontrol ederek tam bölünenlerin adedini `toplam` değişkeninde saysın. `toplam == 2` ise `"Asal Sayı"`, aksi hâlde `"Asal Sayı Değil"` yazdırsın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Bir sayı giriniz: 7
Asal Sayı

Bir sayı giriniz: 12
Asal Sayı Değil
```
]

*Python Cevabı*
#kod-blok(width: 100%)[
```python
sayi = int(input("Bir sayı giriniz: "))
toplam = 0

for i in range(1, sayi + 1):
    if sayi % i == 0:
        toplam += 1

if toplam == 2:
    print("Asal Sayı")
else:
    print("Asal Sayı Değil")
```
]

*Akış Şeması*
#align(center)[
#diagram(
  spacing: (10pt, 14pt),
  edge-stroke: 1pt,
  mark-scale: 65%,

  baslangic((1, 0), [Ana]),
  islem((1, 1), [Tamsayı sayi, toplam, i], width: 150pt),
  islem((1, 2), [toplam = 0], width: 100pt),
  cikti((1, 3), [Çıktı "Bir sayı giriniz: "], width: 160pt),
  girdi((1, 4), [Giriş sayi]),
  islem((1, 5), [i = 1], width: 80pt),
  dongu-altigen((1, 6), [i <= sayi], width: 100pt),
  karar((1, 7), [sayi % i == 0], width: 120pt, height: 34pt),
  islem((2, 8), [toplam = toplam + 1], width: 140pt),
  birlesim((1, 8)),
  islem((1, 9), [i = i + 1], width: 100pt),
  karar((1, 10), [toplam == 2], width: 100pt, height: 34pt),
  cikti((2, 11), [Çıktı "Asal Sayı"], width: 130pt),
  cikti((0, 11), [Çıktı "Asal Sayı Değil"], width: 150pt),
  birlesim((1, 12)),
  baslangic((1, 13), [Son]),

  ..range(6).map(i => edge((1, i), (1, i + 1), "-|>")),
  edge((1, 6), (1, 7), "-|>"),
  edge((1, 7), (2, 7), (2, 8), "-|>", label: [Evet]),
  edge((2, 8), (1, 8), "-|>"),
  edge((1, 7), (1, 8), "-|>", label: [Hayır]),
  edge((1, 8), (1, 9), "-|>"),
  // Döngüye geri dönüş
  edge((1, 9), (2, 9), (2, 6), (1, 6), "-|>"),
  // Döngü bitince asal kontrolüne geçiş
  edge((1, 6), (0, 6), (0, 10), (1, 10), "-|>", label: [Döngü bitti]),
  edge((1, 10), (2, 10), (2, 11), "-|>", label: [Evet]),
  edge((1, 10), (0, 10), (0, 11), "-|>", label: [Hayır]),
  edge((2, 11), (2, 12), (1, 12), "-|>"),
  edge((0, 11), (0, 12), (1, 12), "-|>"),
  edge((1, 12), (1, 13), "-|>"),
)
]

#pagebreak()
== 4.10.6. Faktöriyel Hesabı

*Soru:* Kullanıcının girdiği pozitif tam sayının *faktöriyelini* hesaplayan programı yazınız. `fakt = 1` ve `i = 1` ile başlayıp `i <= sayi` koşulu sağlandığı sürece `fakt = fakt * i` işlemini yapın ve `i` değerini her turda 1 artırın. Döngü bittiğinde `fakt` değerini ekrana yazdırın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Bir sayı giriniz: 5
Faktöriyel: 120
```
]

*Python Cevabı*
#kod-blok(width: 100%)[
```python
sayi = int(input("Bir sayı giriniz: "))
fakt = 1

for i in range(1, sayi + 1):
    fakt *= i

print(f"Faktöriyel: {fakt}")
```
]

*Akış Şeması*
#align(center)[
#diagram(
  spacing: (10pt, 14pt),
  edge-stroke: 1pt,
  mark-scale: 65%,

  baslangic((1, 0), [Ana]),
  islem((1, 1), [Tamsayı sayi, fakt, i], width: 150pt),
  cikti((1, 2), [Çıktı "Bir sayı giriniz: "], width: 160pt),
  girdi((1, 3), [Giriş sayi]),
  islem((1, 4), [fakt = 1, i = 1], width: 120pt),
  dongu-altigen((1, 5), [i <= sayi], width: 100pt),
  islem((1, 6), [`fakt = fakt * i`], width: 130pt),
  islem((1, 7), [i = i + 1], width: 100pt),
  cikti((1, 8), [Çıktı "Faktöriyel: " & fakt], width: 180pt),
  baslangic((1, 9), [Son]),

  ..range(5).map(i => edge((1, i), (1, i + 1), "-|>")),
  edge((1, 5), (1, 6), "-|>"),
  edge((1, 6), (1, 7), "-|>"),
  // Döngüye geri dönüş
  edge((1, 7), (2, 7), (2, 5), (1, 5), "-|>"),
  // Döngü bitince sonucu yazdır
  edge((1, 5), (0, 5), (0, 8), (1, 8), "-|>", label: [Döngü bitti]),
  edge((1, 8), (1, 9), "-|>"),
)
]

#pagebreak()
== 4.10.7. Permütasyon Hesabı

*Soru:* Kullanıcıdan `n` ve `r` değerlerini alarak $P(n, r) = n! / (n - r)!$ *permütasyonunu* hesaplayan programı yazınız. `n!` için `fakt`, `(n - r)!` için `bolum` değişkenlerini iki ayrı döngüyle hesaplayın ve `fakt / bolum` sonucunu ekrana yazdırın.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
n değeri: 5
r değeri: 2
P(5, 2) = 20
```
]

*Python Cevabı*
#kod-blok(width: 100%)[
```python
n = int(input("n değeri: "))
r = int(input("r değeri: "))
fakt = 1
bolum = 1

for i in range(1, n + 1):
    fakt *= i

for j in range(1, n - r + 1):
    bolum *= j

print(f"P({n}, {r}) = {fakt // bolum}")
```
]

*Akış Şeması*
#align(center)[
#diagram(
  spacing: (10pt, 13pt),
  edge-stroke: 1pt,
  mark-scale: 65%,

  baslangic((1, 0), [Ana]),
  islem((1, 1), [Tamsayı n, r, fakt, bolum, i, j], width: 200pt),
  cikti((1, 2), [Çıktı "n ve r değerlerini giriniz: "], width: 200pt),
  girdi((1, 3), [Giriş n, r], width: 120pt),
  islem((1, 4), [fakt = 1, bolum = 1, i = 1], width: 170pt),
  dongu-altigen((1, 5), [i <= n], width: 90pt),
  islem((1, 6), [`fakt = fakt * i`], width: 130pt),
  islem((1, 7), [i = i + 1], width: 100pt),
  islem((1, 8), [j = 1], width: 80pt),
  dongu-altigen((1, 9), [j <= n - r], width: 110pt),
  islem((1, 10), [`bolum = bolum * j`], width: 140pt),
  islem((1, 11), [j = j + 1], width: 100pt),
  cikti((1, 12), [Çıktı "P(n,r) = " & fakt / bolum], width: 190pt),
  baslangic((1, 13), [Son]),

  ..range(5).map(i => edge((1, i), (1, i + 1), "-|>")),
  edge((1, 5), (1, 6), "-|>"),
  edge((1, 6), (1, 7), "-|>"),
  // n! döngüsüne geri dönüş
  edge((1, 7), (2, 7), (2, 5), (1, 5), "-|>"),
  // n! bitince ikinci döngüye geçiş
  edge((1, 5), (0, 5), (0, 8), (1, 8), "-|>", label: [Döngü bitti]),
  edge((1, 8), (1, 9), "-|>"),
  edge((1, 9), (1, 10), "-|>"),
  edge((1, 10), (1, 11), "-|>"),
  // (n-r)! döngüsüne geri dönüş
  edge((1, 11), (2, 11), (2, 9), (1, 9), "-|>"),
  // (n-r)! bitince sonucu yazdır
  edge((1, 9), (0, 9), (0, 12), (1, 12), "-|>", label: [Döngü bitti]),
  edge((1, 12), (1, 13), "-|>"),
)
]

#pagebreak()
== 4.10.8. Fibonacci Sayıları

*Soru:* Kullanıcının girdiği `n` üst sınırına kadar *Fibonacci sayılarını* ekrana yazdıran programı yazınız. `a = 0`, `b = 1` ile başlayın; `a < n` koşulu sağlandığı sürece `a` değerini yazdırın ve `temp = a`, `a = b`, `b = temp + b` adımlarıyla seriyi üretin. Aşağıdaki görsel, Fibonacci sayılarıyla oluşturulan altın spiralin karelerini ve her karenin kenar uzunluğunu göstermektedir.

#align(center)[
  #image("fibonacci.png", width: 100%)
]

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Üst sınır (n): 150
0 1 1 2 3 5 8 13 21 34 55 89 144
```
]

*Python Cevabı*
#kod-blok(width: 100%)[
```python
n = int(input("Üst sınır (n): "))
a = 0
b = 1

while a < n:
    print(a, end=" ")
    temp = a
    a = b
    b = temp + b

print()
```
]

*Akış Şeması*
#align(center)[
#diagram(
  spacing: (10pt, 13pt),
  edge-stroke: 1pt,
  mark-scale: 65%,

  baslangic((1, 0), [Ana]),
  islem((1, 1), [Tamsayı n, a, b, temp], width: 160pt),
  cikti((1, 2), [Çıktı "Üst sınır (n): "], width: 150pt),
  girdi((1, 3), [Giriş n]),
  islem((1, 4), [a = 0, b = 1], width: 110pt),
  dongu-altigen((1, 5), [a < n], width: 90pt),
  cikti((1, 6), [Çıktı a], width: 90pt),
  islem((1, 7), [temp = a], width: 90pt),
  islem((1, 8), [a = b], width: 80pt),
  islem((1, 9), [b = temp + b], width: 120pt),
  baslangic((1, 10), [Son]),

  ..range(5).map(i => edge((1, i), (1, i + 1), "-|>")),
  edge((1, 5), (1, 6), "-|>"),
  edge((1, 6), (1, 7), "-|>"),
  edge((1, 7), (1, 8), "-|>"),
  edge((1, 8), (1, 9), "-|>"),
  // Döngüye geri dönüş
  edge((1, 9), (2, 9), (2, 5), (1, 5), "-|>"),
  // Döngü bitince programı sonlandır
  edge((1, 5), (0, 5), (0, 10), (1, 10), "-|>", label: [Döngü bitti]),
)
]

#pagebreak()
== 4.10.10. Mükemmel Sayı Kontrolü

*Soru:* Kullanıcının girdiği sayının *mükemmel sayı* olup olmadığını bulan programı yazınız. (Kendisi hariç pozitif bölenlerinin toplamı kendisine eşit olan sayılara mükemmel sayı denir; `6 = 1 + 2 + 3` ve `28 = 1 + 2 + 4 + 7 + 14` örneklerindeki gibi.) `i = 1`'den `sayi - 1`'e kadar tüm değerleri kontrol edip tam bölünenleri `bolen_toplam` değişkeninde toplayın. `sayi == bolen_toplam` ise `"Mükemmel Sayı"`, aksi hâlde `"Mükemmel Sayı Değil"` yazdırın.

#not_block(title: "Dikkat:")[
  Toplama sayının *kendisi* dâhil edilmemelidir; aksi hâlde toplam her zaman sayıdan büyük olur ve hiçbir sayı mükemmel çıkmaz. Bu nedenle döngü `i < sayi` koşuluyla kurulur.
]

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Bir sayı giriniz: 6
Mükemmel Sayı

Bir sayı giriniz: 12
Mükemmel Sayı Değil
```
]

*Python Cevabı*
#kod-blok(width: 100%)[
```python
sayi = int(input("Bir sayı giriniz: "))
bolen_toplam = 0

for i in range(1, sayi):
    if sayi % i == 0:
        bolen_toplam += i

if sayi == bolen_toplam:
    print("Mükemmel Sayı")
else:
    print("Mükemmel Sayı Değil")
```
]

*Akış Şeması*
#align(center)[
#diagram(
  spacing: (10pt, 14pt),
  edge-stroke: 1pt,
  mark-scale: 65%,

  baslangic((1, 0), [Ana]),
  islem((1, 1), [Tamsayı sayi, bolen_toplam, i], width: 180pt),
  islem((1, 2), [bolen_toplam = 0], width: 120pt),
  cikti((1, 3), [Çıktı "Bir sayı giriniz: "], width: 160pt),
  girdi((1, 4), [Giriş sayi]),
  islem((1, 5), [i = 1], width: 80pt),
  dongu-altigen((1, 6), [i < sayi], width: 100pt),
  karar((1, 7), [sayi % i == 0], width: 120pt, height: 34pt),
  islem((2, 8), [bolen_toplam = bolen_toplam + i], width: 190pt),
  birlesim((1, 8)),
  islem((1, 9), [i = i + 1], width: 100pt),
  karar((1, 10), [sayi == bolen_toplam], width: 140pt, height: 34pt),
  cikti((2, 11), [Çıktı "Mükemmel Sayı"], width: 150pt),
  cikti((0, 11), [Çıktı "Mükemmel Sayı Değil"], width: 170pt),
  birlesim((1, 12)),
  baslangic((1, 13), [Son]),

  ..range(6).map(i => edge((1, i), (1, i + 1), "-|>")),
  edge((1, 6), (1, 7), "-|>"),
  edge((1, 7), (2, 7), (2, 8), "-|>", label: [Evet]),
  edge((2, 8), (1, 8), "-|>"),
  edge((1, 7), (1, 8), "-|>", label: [Hayır]),
  edge((1, 8), (1, 9), "-|>"),
  // Döngüye geri dönüş
  edge((1, 9), (2, 9), (2, 6), (1, 6), "-|>"),
  // Döngü bitince mükemmel sayı kontrolüne geçiş
  edge((1, 6), (0, 6), (0, 10), (1, 10), "-|>", label: [Döngü bitti]),
  edge((1, 10), (2, 10), (2, 11), "-|>", label: [Evet]),
  edge((1, 10), (0, 10), (0, 11), "-|>", label: [Hayır]),
  edge((2, 11), (2, 12), (1, 12), "-|>"),
  edge((0, 11), (0, 12), (1, 12), "-|>"),
  edge((1, 12), (1, 13), "-|>"),
)
]
