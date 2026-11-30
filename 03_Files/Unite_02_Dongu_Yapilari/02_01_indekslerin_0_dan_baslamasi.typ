#import "/pageGeneralConfig.typ": *
#import "../../lib/islem-aciklama.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

==== Neden Saymaya 0'dan Başlanır? (Sıfır Tabanlı İndeksleme)

Günlük hayatta nesneleri sayarken her zaman *1*'den başlarız: "1. sıra, 2. sıra, 3. sıra…". Bu nedenle programlamaya yeni başlayan pek çok kişi `range(5)` ifadesinin `1, 2, 3, 4, 5` sayılarını üretmesini veya bir dizideki ilk elemanın konumunun `1` olmasını bekler. Ancak Python başta olmak üzere pek çok programlama dilinde sayma ve konumlandırma (*indeksleme*) *0*'dan başlar.

Bu durumun temel nedeni, bilgisayarların konumu *"kaçıncı eleman"* olarak değil, *"başlangıç noktasına olan uzaklık"* olarak düşünmesidir:

- *Cetvel örneği:* Bir cetvelde ölçüm 1 cm'den değil, *0 cm*'den başlar. 0 ile 1 arası ilk 1 cm'lik uzunluğu verir.
- *Bina katları örneği:* Zemin kat *0.* kattır. Başlangıç noktasında duruyorsanız 0 kat çıkmışsınızdır; 1 kat yukarı çıktığınızda 1. kata ulaşırsınız.
- *Bilgisayar belleği:* İlk eleman tam başlangıç noktasında yer aldığı için başlangıca uzaklığı *0* adımdır (indeksi `0`). İkinci eleman başlangıçtan *1* adım ileridedir (indeksi `1`), üçüncü eleman ise *2* adım ileridedir (indeksi `2`).

Bu mantık `range()` fonksiyonunda da aynı şekilde işler. Örneğin `range(5)` ifadesi `0, 1, 2, 3, 4` değerlerini üretir: sayılar 0'dan başlar, 5'e gelmeden durur ve toplamda *yine 5 adet* sayı elde edilir.

