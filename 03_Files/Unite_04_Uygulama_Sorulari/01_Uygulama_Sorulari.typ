#import "/pageGeneralConfig.typ": *
#import "/lib/not-block.typ": *
#import "/lib/kod-bloklari.typ": *
#import "/lib/icerik-tablo.typ": *
#import "/lib/yardimcilar.typ": *
#import "/lib/sorular.typ": soru_bilgi

== Bölüm Kod Uygulamaları
=== Genel Uygulama Soruları (Ünite 1–3)

#grid(
  columns: (auto, 16em),
  gutter: 10pt,
  align: top,
  [
    *Soru 1: Elektrik Faturası Kademe Hesabı*\
#soru_bilgi[Ünite 1 (Koşul Yapıları) · Konu: `if-elif-else`, aralık kontrolü · Zorluk: Orta]

Bir evde aylık tüketilen elektrik miktarına (kWh) göre birim fiyat şu şekildedir: `0–150` kWh arası `1.50 TL`, `151–300` kWh arası `2.20 TL`, `300` kWh üzeri `3.00 TL`. Kullanıcıdan tüketim miktarını alıp toplam fatura tutarını yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Aylık tüketim (kWh): 220
Birim fiyat: 2.20 TL
Fatura tutarı: 484.00 TL
```
]
)

#grid(
  columns: (auto, 23em),
  gutter: 10pt,
  align: top,
  [
    *Soru 2: İndirim Kuponu ve Üyelik Kontrolü*\
#soru_bilgi[Ünite 1 (Koşul Yapıları) · Konu: `.upper()`, iç içe `if` / `and` · Zorluk: Orta]

Kullanıcıdan alışveriş tutarını ve kupon kodunu isteyin. Kupon kodu `"INDIRIM20"` (büyük/küçük harf duyarsız) ise ve alışveriş tutarı 250 TL veya üzerindeyse `%20` indirim uygulayın; aksi halde indirimsiz tutarı yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Alışveriş tutarı (TL): 400
Kupon kodu: indirim20
İndirim uygulandı! Ödenecek tutar: 320.00 TL
```
]
)

#grid(
  columns: (auto, 16em),
  gutter: 10pt,
  align: top,
  [
    *Soru 3: Artık Yıl (Leap Year) Kontrolü*\
#soru_bilgi[Ünite 1 (Koşul Yapıları) · Konu: `%`, `and`, `or` mantıksal operatörleri · Zorluk: Orta]

Bir yılın artık yıl olması için `4`'e tam bölünüp `100`'e bölünmemesi veya doğrudan `400`'e tam bölünmesi gerekir. Kullanıcıdan alınan yılın artık yıl olup olmadığını yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Yıl giriniz: 2024
2024 bir artık yıldır.
```
]
)

#grid(
  columns: (auto, 19em),
  gutter: 10pt,
  align: top,
  [
    *Soru 4: Faktöriyel Hesaplama*\
#soru_bilgi[Ünite 2 (Döngü Yapıları) · Konu: `for`, `range()`, `*=` · Zorluk: Kolay]

Kullanıcıdan alınan pozitif tam sayının faktöriyelini\ ($n! = 1 times 2 times dots times n$) `for` döngüsü kullanarak hesaplayıp yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Faktöriyeli hesaplanacak sayı: 5
5! = 120
```
]
)

#grid(
  columns: (auto, 18em),
  gutter: 10pt,
  align: top,
  [
    *Soru 5: Sayı Tahmin Hakkı (3 Hak)*\
#soru_bilgi[Ünite 2 (Döngü Yapıları) · Konu: `while`, sayaç ve bayrak değişkeni · Zorluk: Orta]

Gizli sayıyı `42` olarak belirleyin. Kullanıcıya en fazla 3 tahmin hakkı tanıyın. Doğru bilirse `"Tebrikler, bildiniz!"` yazdırıp döngüyü sonlandırın; 3 hakta da bilemezse `"Hakkınız bitti, sayı 42 idi."` yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Tahmininiz (Kalan hak 3): 25
Tahmininiz (Kalan hak 2): 42
Tebrikler, bildiniz!
```
]
)

 *Soru 6: İç İçe Döngü ile Ters Yıldız Üçgeni*\
#soru_bilgi[Ünite 2 (Döngü Yapıları) · Konu: iç içe `for`, geriye `range()` · Zorluk: Orta]

İç içe `for` döngüsü kullanarak ilk satırda 5 yıldız, son satırda 1 yıldız olacak şekilde ters dik üçgen çizin.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
* * * * * 
* * * * 
* * * 
* * 
* 
```
]

#grid(
  columns: (auto, 23em),
  gutter: 10pt,
  align: top,
  [
    *Soru 7: Alışveriş Sepeti Yönetimi*\
#soru_bilgi[Ünite 3 (Liste İşlemleri) · Konu: `append()`, `remove()`, `len()` · Zorluk: Kolay]

`sepet = ["Ekmek", "Süt", "Yumurta"]` listesine `"Peynir"` ekleyin, `"Süt"` ürününü listeden çıkarın ve sepetin son hâli ile ürün sayısını yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Güncel sepet: ['Ekmek', 'Yumurta', 'Peynir']
Sepetteki ürün sayısı: 3
```
]
)

#grid(
  columns: (auto, 16em),
  gutter: 10pt,
  align: top,
  [
    *Soru 8: En Yüksek 3 Notu Bulma*\
#soru_bilgi[Ünite 3 (Liste İşlemleri) · Konu: `sort(reverse=True)`, liste dilimleme · Zorluk: Kolay]

`notlar = [55, 92, 74, 88, 63, 98, 70]` listesini büyükten küçüğe sıralayın ve dilimleme kullanarak en yüksek 3 notu ekrana yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
En yüksek 3 not: [98, 92, 88]
```
]
)

#grid(
  columns: (auto, 18em),
  gutter: 10pt,
  align: top,
  [
    *Soru 9: Tekrar Eden Kelimeyi Sayma*\
#soru_bilgi[Ünite 3 (Liste İşlemleri) · Konu: `count()`, `in`, `index()` · Zorluk: Orta]

`kelimeler = ["python", "kod", "python", "veri", "python", "döngü"]` listesinde `"python"` kelimesinin kaç kez geçtiğini ve ilk hangi indiste yer aldığını yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
'python' kelimesi 3 kez geçiyor.
İlk bulunduğu indis: 0
```
]
)

=== Karma Uygulamalar (Ünite 1, 2 ve 3 Birlikte)

#[
*Soru 10: Dinamik Not Girişi ve Geçen/Kalan Analizi*\
#soru_bilgi[Ünite 1 + 2 + 3 · Konu: `while`, liste, `append()`, `if-else`, filtreleme · Zorluk: Orta]

Kullanıcı `q` yazana kadar öğrenci notları alın (`while`). Girilen geçerli notları (`0–100` arası) bir listeye ekleyin; geçersiz notları uyarı vererek reddedin. Giriş bitince toplam öğrenci sayısını, sınıf ortalamasını ve `50` ve üzeri alan (geçen) notların listesini yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Not giriniz (Çıkış için q): 75
Not giriniz (Çıkış için q): 120
Geçersiz not! 0-100 arası giriniz.
Not giriniz (Çıkış için q): 40
Not giriniz (Çıkış için q): 85
Not giriniz (Çıkış için q): q
Toplam geçerli not: 3, Ortalama: 66.7
Geçen notlar: [75, 85]
```
]
]

#[
*Soru 11: Tek ve Çift Sayıları Ayırma ve Sıralama*\
#soru_bilgi[Ünite 1 + 2 + 3 · Konu: `for`, `%`, `if-else`, `append()`, `sort()` · Zorluk: Orta]

`sayilar = [45, 12, 7, 28, 33, 4, 19, 60]` listesini döngüyle tarayarak tek sayıları `tekler`, çift sayıları `ciftler` listesine ayırın. Her iki listeyi küçükten büyüğe sıralayıp yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Çiftler: [4, 12, 28, 60]
Tekler: [7, 19, 33, 45]
```
]
]

#[
*Soru 12: Günlük Harcama Takibi ve Bütçe Uyarısı*\
#soru_bilgi[Ünite 1 + 2 + 3 · Konu: `for`, `append()`, en büyük bulma, `if-else` · Zorluk: Orta]

Kullanıcıdan 5 günlük harcama tutarını alıp bir listeye kaydedin. Toplam harcamayı ve en yüksek harcamanın yapıldığı günü (1–5. gün) bulun. Toplam harcama `1000 TL` üzerindeyse `"Bütçe aşıldı!"`, değilse `"Bütçe kontrol altında."` yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
1. gün harcaması: 200
2. gün harcaması: 350
3. gün harcaması: 150
4. gün harcaması: 400
5. gün harcaması: 100
Toplam harcama: 1200.0 TL
En yüksek harcama: 4. gün (400.0 TL)
Bütçe aşıldı!
```
]
]

#[
*Soru 13: Etkileşimli Yapılacaklar Listesi Menüsü*\
#soru_bilgi[Ünite 1 + 2 + 3 · Konu: `while`, `if-elif-else`, `append()`, `remove()`, `in` · Zorluk: Zor]

Kullanıcıya `1-Ekle`, `2-Sil`, `3-Listele`, `4-Çıkış` seçeneklerini sunan bir menü oluşturun. Kullanıcı `4` girene kadar seçime göre görev listesini güncelleyin; silinecek görev listede yoksa uyarı verin.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
1-Ekle, 2-Sil, 3-Listele, 4-Çıkış: 1
Eklenecek görev: Matematik ödevi
1-Ekle, 2-Sil, 3-Listele, 4-Çıkış: 3
Görevler: ['Matematik ödevi']
1-Ekle, 2-Sil, 3-Listele, 4-Çıkış: 4
Programdan çıkılıyor.
```
]
]

#[
*Soru 14: Asal Sayı Kontrolü*\
#soru_bilgi[Ünite 1 + 2 · Konu: `for`, `%`, sayaç, `if-else` · Zorluk: Orta]

Kullanıcının girdiği pozitif tam sayının asal sayı olup olmadığını bulan programı yazın. Program, `i = 1`'den sayıya kadar tüm değerler için `sayi % i == 0` koşulunu kontrol ederek tam bölünenlerin adedini `toplam` değişkeninde saysın; `toplam == 2` ise `"Asal Sayı"`, aksi hâlde `"Asal Sayı Değil"` yazdırsın.

#not_block()[Yalnızca 1'e ve kendisine bölünebilen, 1'den büyük tam sayılara asal sayı denir.]
#output-box(title: "Örnek Ekran Çıktısı")[
```text
Bir sayı giriniz: 7
Asal Sayı

Bir sayı giriniz: 12
Asal Sayı Değil
```
]
]

#[
*Soru 15: Permütasyon Hesabı*\
#soru_bilgi[Ünite 2 (Döngü Yapıları) · Konu: `for`, `range()`, `*=`, `/` · Zorluk: Orta]

Kullanıcıdan `n` ve `r` değerlerini alarak $P(n, r) = n! / (n - r)!$ permütasyonunu hesaplayan programı yazın. `n!` için `fakt`, `(n - r)!` için `bolum` değişkenlerini iki ayrı döngüyle hesaplayın ve `fakt / bolum` sonucunu ekrana yazdırın.
#output-box(title: "Örnek Ekran Çıktısı")[
```text
n değeri: 5
r değeri: 2
P(5, 2) = 20
```
]
]

#grid(
  columns: (50%, 1fr),
  gutter: 10pt,
  align: horizon,
  image("../fibonacci.png"),
  [
*Soru 16: Fibonacci Sayıları*

Kullanıcının girdiği `n` üst sınırına kadar *Fibonacci sayılarını* ekrana yazdıran programı yazınız. `a = 0`, `b = 1` ile başlayın; `a < n` koşulu sağlandığı sürece `a` değerini yazdırın ve `temp = a`, `a = b`, `b = temp + b` adımlarıyla seriyi üretin. Aşağıdaki görsel, Fibonacci sayılarıyla oluşturulan altın spiralin karelerini ve her karenin kenar uzunluğunu göstermektedir.

#output-box(title: "Örnek Ekran Çıktısı")[
```text
Üst sınır (n): 150
0 1 1 2 3 5 8 13 21 34 55 89 144
```
]

  ]
)

#[
*Soru 17: Mükemmel Sayı Kontrolü*\
#soru_bilgi[Ünite 1 + 2 · Konu: `for` / `while`, `%`, `+=`, `if-else` · Zorluk: Orta]

Kullanıcının girdiği sayının mükemmel sayı olup olmadığını bulan programı yazın. (Kendisi hariç pozitif bölenlerinin toplamı kendisine eşit olan sayılara mükemmel sayı denir; `6 = 1 + 2 + 3` ve `28 = 1 + 2 + 4 + 7 + 14` örneklerindeki gibi.) `i = 1`'den `sayi - 1`'e kadar tüm değerleri kontrol edip tam bölünenleri `bolen_toplam` değişkeninde toplayın. `sayi == bolen_toplam` ise `"Mükemmel Sayı"`, aksi hâlde `"Mükemmel Sayı Değil"` yazdırın.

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
]


