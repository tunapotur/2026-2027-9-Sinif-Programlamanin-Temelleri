#import "../../pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "/02_Files/Unite_03_Operatorler/diagrams/bolme-islemi.typ": *
#import "diagrams/degisken_guncelleme_satir_1.typ": degisken_guncelleme_satir_1
#import "diagrams/degisken_guncelleme_satir_2.typ": degisken_guncelleme_satir_2

// #show: conf

== Operatörler ve İşlem Önceliği
*Operatör*, bir veya birden fazla değer üzerinde *matematiksel*, *karşılaştırma* veya *mantıksal* işlemler yürüterek sonuç üreten *sembol* ya da *anahtar kelimelerdir*. Operatörün üzerinde işlem yaptığı değerlere veya değişkenlere *operand* (işlenen) denir.

#align(center)[
#grid(
    columns: (auto, auto, auto),
    gutter: 20pt,
    align: horizon,
    [#text(size:11pt, weight: "semibold")[
      #kod-blok()[
  ```python
  sonuc = 5 + 3
  ```]
    ]
  ],      
  align(left)[
- *`5`* ve *`3`* → *operand* (işlenen değerler)
- *`+`* → *operatör* (işlemi yapan sembol)
]
,
  align(left)[
- *`=`* → *atama operatörü* (sonucu `sonuc` değişkenine yerleştirir)]
)]

#icerik-tablo(
  tablo_baslik: "Python'daki operatörleri dört ana grupta inceleyeceğiz",
  sutunlar: (auto, auto, auto),
  sutun_basliklari: ("Grup", "Ne işe yarar?", "Operatörler"),
  sutun_baslik_hizalama: (center + horizon),
  icerik_hizalama: (center + horizon, left + horizon, left + horizon),
  dikey-bosluk: 6pt,
  baslik-boyut: 9pt,
  [*Atama*], [Bir değişkene değer yerleştirir.], [#oprt-goster(size:12pt)[`= += -= *= /= //= %= **=`]],
  [*Aritmetik*], [Matematiksel hesap yapar.], [#oprt-goster(size:12pt)[`+ - * / // % **`]],
  [*Karşılaştırma*], [İki değeri kıyaslar; sonuç `True` veya `False` olur.], [#oprt-goster(size:12pt)[`== != > < >= <=`]],
  [*Mantıksal*], [Koşulları birleştirir veya tersine çevirir.], [#oprt-goster(size:12pt)[`and or not`]],
)

=== Atama Operatörleri: Değişken Oluşturma ve Güncelleme
Atama operatörü, sağ tarafındaki değeri veya işlemin sonucunu sol tarafındaki değişkene aktarır. Değişken daha önce tanımlanmamışsa bellekte yeni bir alan açar ve ilk değeri buraya yerleştirir.

#kod-blok(width: 100%)[
  ```python
  yas = 15          # yas değişkeni oluştu, bellekte 15 değeri saklandı
  isim = "Ayşe"     # isim değişkeni oluştu, bellekte "Ayşe" saklandı
  pi_sayisi = 3.14  # pi_sayisi değişkeni oluştu, bellekte 3.14 saklandı
  ```
]

Var olan bir değişkene yeniden değer atandığında, bellekteki eski değerin üzerine yeni değer yazılır.

#kod-cikti(columns: (auto, 9.8em))[
 ```python
puan = 50 # puan oluşturuldu, bellekte 50 değeri saklandı
print("Puan:", puan) # puan'ın gösterdiği 50 değeri bellekten çağrıldı
puan = 75 # puan'ın gösterdiği alana 75 değeri yazıldı (güncellendi)
print("Güncel puan:", puan) # puan'ın gösterdiği 75 değeri bellekten çağrıldı
        ```
][
  ```
  Puan: 50 
  Güncel puan: 75
  ```
]

#grid(
    columns: (19em,auto),
    gutter: 16pt,
    align: horizon,
    [Güncelleme yaparken sağ tarafta değişkenin önceki değeri ile hesaplama yapılır, sonra sonuç değişkene atanır.
    ],
    [
      #kod-blok(width: 100%)[
  ```python
  puan = 50
  puan = puan + 25 # 50 + 25 = 75 hesaplanır, puan'a atanır
  print(sayac)  # 75
  ```
]
    ]
)

  #grid(
    columns: (19em,auto),
    gutter: 16pt,
    align: horizon,
    [Python'da tür bilgisi değere bağlı olduğu için, değişken yeni atanan değerin türünü alır:],
    [
      #kod-blok(width: 100%)[
  ```python
  puan = 50     # int
  puan = 55.43  # artık float
  puan = "elli" # artık str
  ```
]
      ]
    
)
#not_block(title: "Atama Her Zaman Sağdan Sola Çalışır:")[
  Eğer bir hesaplama işlemi yapılıyorsa, önce operatörün sağ tarafı hesaplanır; ardından elde edilen sonuç soldaki değişkene atanır.
]

#align(center)[
*Bellekte Değerin Güncellenmesi*
// #v(0.5em)
]

#degisken_guncelleme_satir_1
#v(6pt)
#degisken_guncelleme_satir_2

#v(1em)
==== Bileşik Atama Operatörleri
#oprt-goster(size: 12pt)[`sayac = sayac + 1`] gibi #text(weight: "semibold")["değişkeni kendi değeriyle işleme sokup tekrar kendisine yazma"] işlemi o kadar sık yapılır ki bunun için kısaltmalar vardır:

#let icerik-boyut = 12pt
#icerik-tablo(
  tablo_baslik: "Bileşik Atama Operatörleri",
  sutunlar: (auto, auto, auto, auto),
  sutun_basliklari: ("Operatör", "Kısa Yazım", "Uzun Karşılığı", [`a = 10` iken sonuç]),
  baslik-boyut: 10pt,
  boyut: 12pt,
  dikey-bosluk: 6pt,
  [`+=`], [`a += 3`], [`a = a + 3`], [`13`],
  [`-=`], [`a -= 3`], [`a = a - 3`], [`7`],
  [`*=`], [`a *= 3`], [`a = a * 3`], [`30`],
  [`/=`], [`a /= 4`], [`a = a / 4`], [`2.5`],
  [`//=`], [`a //= 4`], [`a = a // 4`], [`2`],
  [`%=`], [`a %= 4`], [`a = a % 4`], [`2`],
  [`**=`], [`a **= 2`], [`a = a ** 2`], [`100`],
)

#kod-cikti(baslik: [Bileşik Atama Operatörleri Örnekleri #v(2.5em)], baslik-yeri: "sag")[
        ```python
        bakiye = 100
        bakiye += 50
        bakiye -= 30
        bakiye *= 2

        print("Bakiye:", bakiye)

        mesaj = "Merhaba"
        mesaj += " Dünya"

        print(mesaj)
        ```
][
        ```
        Bakiye: 240 
        Merhaba Dünya
        ```
]

=== Aritmetik Operatörler

#icerik-tablo(
  tablo_baslik: "Python Aritmetik Operatörleri: Matematiksel İşlemleri Yapar",
  sutunlar: (auto, auto, auto, auto, auto),
  sutun_basliklari: ("Operatör", "Adı", "Örnek", "Sonuç", "Açıklama"),
  icerik_hizalama: (center + horizon, left + horizon, center + horizon, center + horizon, left + horizon),
  sutun_baslik_hizalama: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  boyut: 10pt,
  dikey-bosluk: 6pt,
  bolunebilir: true,
  [#oprt-goster()[`+`]], [Toplama], [`10 + 3`], [`13`], [İki sayıyı toplar.],
  [#oprt-goster()[`-`]], [Çıkarma], [`10 - 3`], [`7`], [Soldakinden sağdakini çıkarır.],
  [#oprt-goster()[`*`]], [Çarpma], [`10 * 3`], [`30`], [İki sayıyı çarpar.],
  [#oprt-goster()[`/`]], [Bölme], [`10 / 4`], [`2.5`], [Sonuç her zaman `float` olur.],
  [#oprt-goster()[`//`]], [Tam bölme], [`10 // 4`], [`2`], [Bölümün tam sayı kısmını verir (küsuratı atar).],
  [#oprt-goster()[`%`]], [Mod (kalan)], [`10 % 4`], [`2`], [Bölmeden kalanı verir.],
  [#oprt-goster()[`**`]], [Üs alma], [`2 ** 3`], [`8`], [Soldaki sayının sağdaki kuvvetini alır.],
)

#kod-cikti(baslik: [Aritmetik operatörlerin sonuçları], baslik-yeri: "sag")[
        ```python
        a = 17
        b = 5

        print("Toplam:", a + b)
        print("Fark:", a - b)
        print("Çarpım:", a * b)
        print("Bölüm:", a / b)
        print("Tam bölüm:", a // b)
        print("Kalan:", a % b)
        ```
][
  ```
  Toplam: 22
  Fark: 12
  Çarpım: 85
  Bölüm: 3.4
  Tam bölüm: 3
  Kalan: 2
  ```
]

==== Kesirli Bölme İşlemi (` / `)

#align(center)[
#iki_hucreli_satir(
  columns: (auto, auto),
  gutter: 3em,
  align: horizon,
  [
    
    #kod-blok()[
      ```Python
      kesirli_bolme = 17 / 5
      print(kesirli_bolme) # 3.4
      ```
    ]
    
  ],
  [
    #kesir-sekli(17, 5)
    
  ]
)

]

==== Tam Bölme, Mod Alma(` // % `)

#block(
    width: 100%,
    stroke: 1pt + rgb("#cbd5e1"),
    radius: 8pt,
    fill: rgb("#ffffff"),
    clip: true,
    breakable: false,
  )[
    // 1) Üst Başlık Bandı
    #block(
      width: 100%,
      fill: rgb("#16325c"),
      inset: (x: 14pt, y: 10pt),
    )[
      #align(center)[
        #text(weight: "bold", size: 11pt, fill: white)[Bölme İşleminin Temel Elemanları (Bölünen, Bölen, Bölüm, Kalan)]
      ]
    ]

    #pad(x: 20pt, top: 18pt, bottom: 8pt)[

      #align(center)[
      #bolme-sekli(17, 5, 3, 2)
      ]

      // Alt Bilgi Bandı: Matematiksel Denklem ve Altın Kural (17 ve 5 ile)
      #block(
        width: 100%,
        fill: rgb("#f1f5f9"),
        stroke: 1pt + rgb("#cbd5e1"),
        radius: 6pt,
        inset: (x: 12pt, y: 3pt),
      )[
        #grid(
          columns: (1.2fr, 1fr),
          gutter: 14pt,
          align: horizon,
          [
            #align(center)[
              #text(size: 8.5pt, weight: "bold", fill: rgb("#475569"))[Bölme İşleminin Matematiksel Sağlaması:]
              // #v(3pt)
              #text(size: 12pt, weight: "bold", fill: rgb("#0f172a"))[
                $ "Bölünen" = ("Bölen" times "Bölüm") + "Kalan" $
              ]
              // #v(2pt)
              #text(size: 10.5pt, fill: rgb("#1d4ed8"), weight: "bold")[
                $ 17 = (5 times 3) + 2 $
              ]
            ]
          ],
          [
            #block(
              fill: white,
              stroke: 1pt + rgb("#e2e8f0"),
              radius: 5pt,
              inset: (x: 10pt, y: 8pt),
            )[
              #text(size: 8pt, weight: "bold", fill: rgb("#0f172a"))[💡 Unutmayınız (Altın Kural):]
              // #v(2pt)
              #text(size: 7.5pt, fill: rgb("#334155"))[
                Bir bölme işleminde *kalan* daima sıfır veya sıfırdan büyük, ancak *bölenden kesinlikle küçük* olmak zorundadır:
              ]
              // #v(3pt)
              #align(center)[
                #text(size: 9.5pt, weight: "bold", fill: rgb("#d97706"))[
                  $ 0 <= "Kalan" < "Bölen" quad (0 <= 2 < 5) $
                ]
              ]
            ]
          ]
        )
      ]
    ]
  ]


#align(center)[
#iki_hucreli_satir(
  columns: (auto, auto),
  gutter: 3em,
  align: horizon,
  [
    
    #kod-blok()[
      ```Python
      bolum = 17 // 5
      kalan = 17 % 5
      print(f"{bolum=}") # bolum=3
      print(f"{kalan=}") # kalan=2
      ```
    ]
    
  ],
  [
    #python-aciklama(17, 5)
    
  ]
)

]

#icerik-tablo(
  tablo_baslik: "Tam Bölme ve Mod Örnekleri",
  sutunlar: (auto, auto, auto, auto),
  sutun_basliklari: ("Bölünen ve Bölen", [`//` (bölüm)], [`%` (kalan)], "Kontrol"),
  dikey-bosluk: 6pt,
  [`17` ve `5`], [`3`], [`2`], [`3 * 5 + 2 = 17`],
  [`20` ve `4`], [`5`], [`0`], [`5 * 4 + 0 = 20`],
  [`100` ve `30`], [`3`], [`10`], [`3 * 30 + 10 = 100`],
)

#kod-blok(width: 100%)[
  ```python
  # 1) Tek mi çift mi?
  sayi = 7
  print(sayi % 2)    # 1  -> kalan 1 ise sayı tektir
  print(10 % 2)      # 0  -> kalan 0 ise sayı çifttir

  # 2) Bir sayı diğerine tam bölünüyor mu?
  print(15 % 5)      # 0  -> 15, 5'e tam bölünür
  print(15 % 4)      # 3  -> tam bölünmez
  ```
]

#kod-cikti(baslik: [Dakikayı saat ve dakikayı çevirme], baslik-yeri: "sag",columns: (30em,auto))[
```python
toplam_dakika = 135
saat = toplam_dakika // 60
dakika = toplam_dakika % 60
print(saat, "saat", dakika, "dakika")
```
][
```
2 saat 15 dakika
```   
]

==== Üs Alma (`**`)

#kod-blok(width: 100%)[
  ```python
  print(2 ** 3)     # 8       (2 × 2 × 2)
  print(5 ** 2)     # 25
  print(9 ** 0.5)   # 3.0     (karekök almak: 0.5 kuvveti)
  ```


#not_block(title:"Metinlerle `+` ve `*`:")[\ #oprt-goster()[`+`] operatörü metinleri birleştirir, #oprt-goster()[`*`] operatörü bir metni belirtilen sayı kadar tekrarlar]

#kod-cikti()[
  
        ```python
        ad = "Ali"
        soyad = "Yılmaz"

        print(ad + " " + soyad)
        print("Ha" * 3)
        print("-" * 20)
        ```
][
Ali Yılmaz\
HaHaHa\
#("-" * 20)
]
]

=== Aritmetik Operatörlerde İşlem Önceliği
Bir ifadede birden fazla operatör varsa Python işlemleri işlem önceliğine göre matematikteki sırayla yapar. Önceliği yüksek olan işlem önce hesaplanır. *Eşit öncelikli operatörler soldan sağa işlenir.*

#icerik-tablo(
  tablo_baslik: "Aritmetik Operatörlerin İşlem Önceliği",
  sutunlar: (auto, auto, auto),
  sutun_basliklari: ("Öncelik", "Operatör", "Açıklama"),
  icerik_hizalama: (center + horizon, center + horizon, left + horizon),
  dikey-bosluk: 5pt,
  [1 (en yüksek)], [`( )`], [Parantez içi her zaman önce hesaplanır.],
  [2], [`**`], [Üs alma],
  [3], [`-x`], [Tek operandlı eksi (negatif işareti)],
  [4], [`*` `/` `//` `%`], [Çarpma, bölme, tam bölme, mod (kendi aralarında eşit öncelikli)],
  [5 (en düşük)], [`+` `-`], [Toplama, çıkarma (kendi aralarında eşit öncelikli)],
)

#grid(
  columns: (auto,auto),
  gutter: 10pt,
  align: horizon,
  [
    #kod-blok(width: 100%)[
  ```python
  print(10 - 4 - 3)   # 3    ((10 - 4) - 3)

  print(100 / 10 * 5) # 50.0 ((100 / 10) * 5)
  ```
]
  ],
  [
#kod-blok(width: 100%)[
  ```python
  print(20 - 8 + 4)   # 16   ((20 - 8) + 4)

  print(25 // 4 % 4)  # 2    ((25 // 4) % 4)
  ```
]
  ]
)

  #grid(
    columns: (1fr, 1fr),
    gutter: 10pt,
    align: (horizon),
      kod-blok(width: 100%)[
        ```python
  print(2 + 3 * 4)         # 14
  # 1) 3 * 4 = 12
  # 2) 2 + 12 = 14
        ```
      ],
      kod-blok(width: 100%)[
        ```python
  print((2 + 3) * 4)       # 20
  # 1) (2 + 3) = 5
  # 2) 5 * 4 = 20
        ```
      ],
    )
  
  #grid(
    columns: (1fr, 1fr),
    gutter: 10pt,
    align: (horizon),
      kod-blok(width: 100%)[
        ```python
  print(2 + 3 ** 2 * 2)    # 20
  # 1) 3 ** 2 = 9
  # 2) 9 * 2 = 18
  # 3) 2 + 18 = 20
        ```
      ],
      kod-blok(width: 100%)[
        ```python
  print(7 + 9 / 3 * 2)    # 13.0
  # 1) 9 / 3 = 3.0
  # 2) 3.0 * 2 = 6.0
  # 3) 7 + 6.0 = 13.0
        ```
      ],
    )

#not_block(title: "İstisna: ")[
  Üs alma (#oprt-goster()[`**`]), eşit öncelikli işlemlerin aksine *sağdan sola* çalışır. Eksi işareti de `**` operatöründen daha düşük önceliklidir:
]

#grid(
  columns: (auto,auto),
  gutter: 10pt,
  align: horizon,
  [
    #kod-blok(width: 100%)[
    ```python
  print(10 - 4 - 3)    # 3     ((10 - 4) - 3)

  print(100 / 10 * 5)  # 50.0  ((100 / 10) * 5)

  print(20 - 8 + 4)    # 16    ((20 - 8) + 4)
    ```
  ]
  ],
  [
    #kod-blok(width: 100%)[
    ```python
  print(25 // 4 % 4)   # 2     ((25 // 4) % 4)

  print(3 * 7 // 2)    # 10    ((3 * 7) // 2)

  print(17 % 5 * 3)    # 6     ((17 % 5) * 3)
    ```
  ]
  ]
)

#not_block(title: "Pratik öneri: ")[
  Sıradan emin değilseniz *`()` parantez kullanın*. Parantez hem hatayı önler hem de kodu okuyan kişiye niyetinizi gösterir.
]

#kod-cikti(baslik: [Not ortalaması ve sıcaklık dönüşümü#v(2.5em)], baslik-yeri: "sag")[
        ```python
        n1 = 80
        n2 = 90
        n3 = 70

        ortalama = (n1 + n2 + n3) / 3
        print("Ortalama:", ortalama)

        c = 25
        f = c * 9 / 5 + 32

        print("Fahrenheit:", f)
        ```
][
  ```
  Ortalama: 80.0
  Fahrenheit: 77.0
  ```
]

#block(breakable: false)[
  #grid(
    columns: (auto, auto),
    gutter: 10pt,
    align: (horizon),
    [
      #kod-blok(width: 100%)[
  ```python
  # Dikdörtgenin alanı ve çevresi
  en = 6
  boy = 4
  alan = en * boy         # 24
  cevre = 2 * (en + boy)  # 20
  ```
]
      
    ],
    [
      #kod-blok(width: 100%)[
  ```python
  # Bir sayının son basamağı ve ilk üç basamağı
  sayi = 4827

  print(sayi % 10)    # 7
  print(sayi // 10)   # 482
  ```
]
      
    ]
  )
]



=== Matematik İşleminin Sonucunu Değişkene Atama (Önce İşlem, Sonra Atama)

Programlamada #oprt-goster()[`=`] işareti, matematikteki "eşittir" anlamından farklı olarak *atama* anlamında kullanılır. Eşittir operatörünün sağındaki ifade önce hesaplanır; elde edilen sonuç, sol taraftaki değişkene atanır. Yani önce işlem yapılır, sonra sonuç değişkene atanır.

#v(0.5em)
#grid(
  columns: (auto, auto, auto, auto),
  gutter: 8pt,
  align: horizon + left,
  islem-aciklama-cerceve(degisken: "x", ifade: "3 + 5 * 2", deger: "13", boyut: 12pt),
  islem-aciklama-cerceve(degisken: "x", ifade: "3 + 10", deger: "13", boyut: 12pt),
  islem-aciklama-cerceve(degisken: "x", ifade: "13", deger: "13", boyut: 12pt),
  [
    *Örnek 1: x = 3 + 5 \* 2* \
    `x = 3 + 5 * 2` örneğinde\
    `5 * 2 = 10` önce çarpma işlemi yapılır\ 
    `3 + 10 = 13` Ardından toplama yapılır:\
    `x = 13` Son olarak `13` değeri `x` değişkenine atanır.
  ]
)

#v(0.5em)
#grid(
  columns: (auto, auto, auto),
  gutter: 8pt,
  align: horizon + left,
  [
    *Örnek 2: ozkutle = kutle / hacim*
    #kod-blok(width: auto)[
  ```python
  kutle = 100
  hacim = 25

  ozkutle = kutle / hacim
  ```]
  ],
  islem-aciklama-cerceve(degisken: "ozkutle", ifade: "kutle / hacim", deger: "4.0", boyut: 10pt),
  [
    `kutle = 100` ve `hacim = 25` satırlarında değişkenlere değerleri atanır.\ 
    `ozkutle = kutle / hacim` satırında `kutle` ve `hacim` değişkenlerinin değerleri çağrılarak `100 / 25 = 4.0` işlemi yapılır ve sonuç `ozkutle`değişkenine atanır.
  ]
)

#v(0.5em)
#grid(
  columns: (auto, auto, auto),
  gutter: 8pt,
  align: horizon + left,
  [
    *Örnek 3: x = x \* 2 + 3*
    #v(0.5em)
    #align(center)[
    #kod-blok(width: auto)[
  ```python
  x = 5

  x = x * 2 + 3
  ```
]
	]
  ],
  islem-aciklama-cerceve(degisken: "x", ifade: "x * 2 + 3", deger: "13", boyut: 12pt),
  [
    `x = 5` satırıyla `x` değişkenine `5` değeri atanır.\
     `x = x * 2 + 3` satırı ise bir denklem değil, bir atama komutudur. Eşittir operatörünün sağındaki ifade önce hesaplanır; buradaki `x`, değişkenin o anki değeri olan `5`'tir.\
     `5 * 2 + 3 = 13` olduğundan yeni değer `13` olur ve bu değer yine `x` değişkenine atanır.
  ]
)


=== Karşılaştırma Operatörleri
Karşılaştırma operatörleri iki değeri kıyaslar ve sonuç olarak her zaman `True` (doğru) veya `False` (yanlış) üretir. Bu iki değer `bool` (mantıksal) veri türündedir.

#icerik-tablo(
  tablo_baslik: "Python Karşılaştırma Operatörleri",
  sutunlar: (auto, auto, auto, auto, auto),
  sutun_basliklari: ("Operatör", "Anlamı", "Örnek", "Sonuç", "Açıklama"),
  sutun_baslik_hizalama: center,
  icerik_hizalama: (center + horizon, left + horizon, center + horizon, center + horizon, left + horizon),
  dikey-bosluk: 8.4pt,
  [#oprt-goster()[`==`]], [Eşittir], [`5 == 5`], [`True`], [İki değer eşitse `True` olur.],
  [#oprt-goster()[`!=`]], [Eşit değildir], [`5 != 3`], [`True`], [İki değer farklıysa `True` olur.],
  [#oprt-goster()[`>`]], [Büyüktür], [`7 > 3`], [`True`], [Soldaki, sağdakinden büyükse `True` olur.],
  [#oprt-goster()[`<`]], [Küçüktür], [`7 < 3`], [`False`], [Soldaki, sağdakinden küçükse `True` olur.],
  [#oprt-goster()[`>=`]], [Büyük eşittir], [`5 >= 5`], [`True`], [Soldaki büyük *veya* eşitse `True` olur.],
  [#oprt-goster()[`<=`]], [Küçük eşittir], [`4 <= 3`], [`False`], [Soldaki küçük *veya* eşitse `True` olur.],
)

#kod-cikti(baslik:"Bir sayının çeşitli karşılaştırma sonuçları" )[
        ```python
        sayi = 15

        print(sayi > 10)
        print(sayi == 15)
        print(sayi != 15)
        print(sayi <= 14)
        print(sayi % 2 == 0)
        ```
][
        ```
        True
        True
        False
        False
        False
        ```
]

#not_block()[Karşılaştırmanın sonucu da bir değerdir; bir değişkende saklanabilir:]

#kod-blok(width: 100%)[
  ```python
  yas = 16
  resit_mi = yas >= 18

  print(resit_mi)   # False
  ```
]

#grid(
  columns: (1.25fr, 5fr),
  gutter: 10pt,
  align: horizon,
  not_block(title: "Dikkat: ")[
  `=` ve `==` aynı şey değildir.
],
kod-blok(width: 100%)[
    ```python
    x = 5 # ATAMA: x'e 5 değerini yerleştir
    x == 5  # KARŞILAŞTIRMA: x, 5'e eşit mi? -> True
    ```
  ]

)

*Metinleri Karşılaştırma*
Metinler de karşılaştırılabilir. `==` operatörü büyük/küçük harfe duyarlıdır:

#kod-blok(width: 100%)[
  ```python
  print("elma" == "elma")    # True
  print("elma" == "Elma")    # False  (büyük/küçük harf farklı)
  print("a" < "b")           # True   (alfabetik sıra / karakter kodu)
  print("Z" < "a")           # True   (büyük harf kodları küçük harflerden önce gelir)
  ```
]

*Farklı Türlerin Karşılaştırılması*
#kod-blok(width: 100%)[
  ```python
  print(3 == 3.0)        # True   (int ile float değer olarak eşit)
  print("5" == 5)        # False  (metin ile sayı aynı şey değildir)
  print(True == 1)       # True   (bool türü sayısal olarak 1'e eşittir)
  print("10" > 5)        # TypeError (metin ile sayı büyüklük olarak karşılaştırılamaz)
  ```
]

#not_block(title: "Ondalıklı sayılarda == kullanırken dikkat: ")[
  Bilgisayar ondalıklı sayıları tam kesinlikle saklayamaz. Bu yüzden `float` değerlerin `==` ile karşılaştırılması güvenilir değildir.
]

#kod-blok(width: 100%)[
    ```python
    print(0.1 + 0.2)           # 0.30000000000000004
    print(0.1 + 0.2 == 0.3)    # False
    ```
  ]


=== Mantıksal Operatörler
Mantıksal operatörler, `True` / `False` değerlerini ve karşılaştırma sonuçlarını birleştirmek veya tersine çevirmek için kullanılır. Üç tanedir: `and` (ve), `or` (veya), `not` (değil).

#icerik-tablo(
  tablo_baslik: "Python Mantıksal Operatörleri",
  sutunlar: (auto, auto, auto, 1fr),
  sutun_basliklari: ("Operatör", "Anlamı", "Ne zaman True olur?", "Günlük Hayattan Örnek"),
  icerik_hizalama: (center + horizon, center + horizon, left + horizon, left + horizon),
  dikey-bosluk: 4.5pt,
  boyut: 10pt,
  [#oprt-goster()[`and`]], [Ve], [İki koşul da `True` ise.], ["Hava güzel *ve* ödevim bitti ise parka giderim."],
  [#oprt-goster()[`or`]], [Veya], [En az bir koşul `True` ise.], ["Param *veya* kartım varsa alışveriş yapabilirim."],
  [#oprt-goster()[`not`]], [Değil], [Koşul `False` ise (tersine çevirir).], ["Yağmur yağmıyorsa dışarı çıkarım."],
)

#align(center)[
#block(breakable: false)[
  #align(center)[*Doğruluk Tabloları*#v(-0.5em)]
  #grid(
    columns: (auto, auto, auto, auto),
    gutter: 10pt,
    align: top,
      icerik-tablo(
        tablo_baslik: "and: Hepsi doğru olmalı",
        tablo_baslik_boyut: 8pt,
        sutunlar: (auto, auto, auto),
        dikey-bosluk: 6.5pt,
        boyut: 9pt,
        sutun_basliklari: ("A", "B", [`A and B`]),
        [`True`], [`True`], [*`True`*],
        [`True`], [`False`], [`False`],
        [`False`], [`True`], [`False`],
        [`False`], [`False`], [`False`],
      )
    ,
    icerik-tablo(
        tablo_baslik: "or: Biri doğru olsa yeter",
        tablo_baslik_boyut: 8pt,
        sutunlar: (auto, auto, auto),
        dikey-bosluk: 6.5pt,
        boyut: 9pt,
        sutun_basliklari: ("A", "B", [`A or B`]),
        [`True`], [`True`], [`True`],
        [`True`], [`False`], [`True`],
        [`False`], [`True`], [`True`],
        [`False`], [`False`], [*`False`*],
      )
    ,
    icerik-tablo(
        tablo_baslik: "not:Tersine çevirir",
        tablo_baslik_boyut: 8pt,
        sutunlar: (auto, auto),
        dikey-bosluk: 6.5pt,
        boyut: 9pt,
        sutun_basliklari: ("A", [`not A`]),
        [`True`], [`False`],
        [`False`], [`True`],
      ),
      align(center)[
        
        #text(size:8pt)[*Örnek Kod*]
        #v(-0.5em)
        
        #text(size:8.5pt)[      
        #kod-blok()[
  ```python
  print(True and True)  #True
  print(True and False) #False

  print(False or True) #True
  print(False or False) #False

  print(not True) #False
  print(not False) #True
  ```]
        ]
      ]
  )
]
]

#kod-cikti(baslik: [Karşılaştırma operatörleriyle birlikte kullanım], baslik-yeri: "sag")[
        ```python
        yas = 20
        ehliyet = True

        print(yas >= 18 and ehliyet)
        print(yas < 18 or yas > 60)
        print(not ehliyet)
        ```
][
        ```
        True
        False
        False
        ```
]

*Örnek: Aritmetik ve Mantıksal Koşulların Birlikte Kullanımı*
#v(-0.5em)
#kod-blok(width: 100%)[
  ```python
  sayi = 15
  print(sayi % 3 == 0 and sayi % 5 == 0)   # True  (hem 3'e hem 5'e bölünüyor)
  print(sayi % 2 == 0 or sayi > 10)        # True  (çift değil ama 10'dan büyük)
  ```
]

*Örnek: Adım adım mantıksal ifade*
#v(-0.5em)
#iki_hucreli_satir(columns: (1fr, 1fr),
 [
  #kod-blok(width: 100%)[
  ```python
  not_degeri = 65 
  devam = 20
  gecti = not_degeri >= 50 and devam <= 30

  print(gecti)   # True
  ```
]
 ],[
    #kod-blok(width: 100%, satir-no:false)[
  ```python
  # 1) not_degeri >= 50  ->  65 >= 50  ->  True

  # 2) devam <= 30       ->  20 <= 30  ->  True

  # 3) True and True     ->  True
  ```
]
 ]   
)

#not_block(title:"Kısa Devre (Short-Circuit): ")[
  Python mantıksal ifadeyi *gereksiz yere sonuna kadar hesaplamaz*.\ Bu özellik, hataya yol açabilecek bir işlemi önce kontrol etmek için çok kullanışlıdır.
- *`and`* ifadesinde soldaki *`False`* ise sonuç kesindir (*`False`*); sağ taraf hiç değerlendirilmez.
- *`or`* ifadesinde soldaki *`True`* ise sonuç kesindir (*`True`*); sağ taraf hiç değerlendirilmez.
]


#kod-blok(width: 100%)[
  ```python
x = 0
sayi = 12
metin = ""

# 1. Sıfıra bölme koruması: x != 0 False olduğu için sağdaki 20/x hiç çalışmaz (Hata vermez)
print(x != 0 and 20 / x > 2)          # False

# 2. Boş metin kontrolü: len(metin) > 0 False olduğu için metin[0] index hatası vermez
print(len(metin) > 0 and metin[0] == "A")  # False

# 3. Sol taraf True olunca and devam eder: Bu kez sağ taraf çalışır ve hesaplanır
print(sayi > 10 and sayi % 3 == 0)    # True

# 4. and zinciri: Sol taraf False olursa sonraki hiçbir işlem çalışmaz
print(x > 0 and sayi > 10)  # False
  ```
]


=== Operatörler Arası İşlem Önceliği
Bir ifadede aritmetik, karşılaştırma ve mantıksal operatörler birlikte bulunabilir. Python bunları şu sırayla işler: *önce aritmetik, sonra karşılaştırma, en son mantıksal*.

#icerik-tablo(
  tablo_baslik: "Operatörler Arası İşlem Önceliği",
  sutunlar: (auto, auto, auto, auto),
  sutun_basliklari: ("Sıra", "Grup", "Operatörler", "Not"),
  icerik_hizalama: (center + horizon, center + horizon, center + horizon, left + horizon),
  bolunebilir: false,
  dikey-bosluk: 6.3pt,
  boyut: 10pt,
  [1 (en yüksek)], [Parantez], [`( )`], [Her zaman en başta işlenir.],
  [2], [Aritmetik], [`**`], [Sağdan sola işlenir.],
  [3], [Aritmetik], [`-x`], [Tek operandlı eksi.],
  [4], [Aritmetik], [`*` `/` `//` `%`], [Soldan sağa işlenir.],
  [5], [Aritmetik], [`+` `-`], [Soldan sağa işlenir.],
  [6], [Karşılaştırma], [`==` `!=` `>` `<` `>=` `<=`], [Hepsi eşit öncelikli.],
  [7], [Mantıksal], [`not`], [Mantıksal operatörler içinde en yüksek öncelikli.],
  [8], [Mantıksal], [`and`], [`not` operatöründen sonra işlenir.],
  [9 (en düşük)], [Mantıksal], [`or`], [En son işlenir.],
  [En sonda], [Atama], [`=` `+=` `-=` ...], [Sağ taraf tamamen hesaplanır, sonra atanır.],
)

#kod-blok(width: 100%)[
        ```python
        yas = 15                          # Gerçek hayat, kampa katılım kuralı
        veli_izni = True
        saglik_raporu = False

        katilabilir = yas >= 14 and yas <= 17 and (veli_izni or saglik_raporu)
        # 1) yas >= 14                      ->  True
        # 2) yas <= 17                      ->  True
        # 3) (veli_izni or saglik_raporu)   ->  True or False  ->  True
        # 4) True and True and True         ->  True
        print(katilabilir)  #True
        ```
      ]

#not_block(title: "Özet: ",boyut: 9pt)[
  - Operatör, değerler üzerinde işlem yapan semboldür.
  - #oprt-goster()[`=`] bir *atama* operatörüdür: ilk atamada değişken oluşur, sonraki atamalarda değeri güncellenir.
  - Aritmetik operatörler sayısal sonuç, karşılaştırma ve mantıksal operatörler `bool` sonuç üretir.
  - İşlem önceliği sırası: *parantez $->$ aritmetik $->$ karşılaştırma $->$ `not` $->$ `and` $->$ `or`*.
  // - Emin olmadığınız yerde parantez kullanın.
]
