#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Değişkenlerin Ömrü (Life Cycle) ve Blok Kapsamı

Programlama dillerinde bir değişkenin bellekte oluşturulduğu andan itibaren varlığını sürdürdüğü ve erişilebildiği süreye *değişken ömrü (life cycle)* veya *kapsam (scope)* adı verilir. Her değişken, tanımlandığı kod blokunun sınırları içinde yaşar.

Girinti (*indent*) ile içeri alınarak oluşturulan her kod bloku (`if`, `for`, `while` veya fonksiyon blokları), kendi içinde bir çalışma alanı oluşturur. Temel programlama kuralına göre *bir blok içinde tanımlanan değişkenler yalnızca o blok içinde hayatta kalır*; blok tamamlandığında görevleri sona erer ve *blok dışında kullanılamaz*.

==== Blok Dışında Kullanım Neden Sorunludur?

- *Hata Riski (`NameError`):* Koşul sağlanmadığında veya döngü hiç çalışmadığında blok içindeki kod yürütülmez ve değişken bellekte hiç oluşturulmaz. Blok dışında bu değişkene erişmeye çalışmak `NameError` hatasına yol açar.
- *Diğer Diller ve Fonksiyonlar:* C, Java, C\# gibi pek çok programlama dilinde ve Python'daki fonksiyon bloklarında, blok içinde tanımlanan değişken blok bittiği anda bellekten tamamen silinir ve dışarıdan kesinlikle erişilemez.
- *Doğru Tasarım:* Bir değişkenin değerini blok bittikten sonra da kullanmanız gerekiyorsa, o değişkeni blok içine girmeden *önce* (dış blokta) tanımlamalısınız.

#kod-cikti(baslik: [Hatalı Kullanım: Blok Çalışmazsa\ Değişken Oluşmaz], columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  sayi = -5

  if sayi > 0:
      mesaj = "Pozitif"   # Sadece if bloku içinde tanımlı

  print(mesaj)            # Blok dışında erişim hatası!
  ```
][
  ```text
  NameError: name 'mesaj' is not defined
  ```
]

#kod-cikti(baslik: "Doğru Kullanım: Dış Blokta Tanımlama", columns: (30em, auto), baslik-yeri: "sag")[
  ```python
  toplam = 0 # Blok dışında tanımlandı, her yerde yaşar

  for i in range(1, 4):
      kare = i * i # Döngü bloku içinde yaşar
      toplam += kare
      
  print(f"Toplam: {toplam}")
  ```
][
  ```text
  Toplam: 14
  ```
]

Yukarıdaki doğru örnekte `kare` değişkeni yalnızca `for` blokunun içinde üretilip kullanıldığı için ömrü blok içinde kalır. Döngü bittikten sonra da sonucuna ihtiyaç duyduğumuz `toplam` değişkeni ise döngüden önce tanımlandığı için blok dışında güvenle yazdırılabilir.

#not_block(title: "Altın Kural:")[
  *Blok içinde doğan değişken blok içinde kalır.* Bir değişkeni blok bittikten sonra da kullanacaksanız, o değişkeni mutlaka girintili bloktan önce tanımlayın.
]
