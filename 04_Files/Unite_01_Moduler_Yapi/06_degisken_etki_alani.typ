#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Değişken Etki Alanı

Program içinde tanımlanan bir değişkenin hangi satırlardan erişilebilir olduğunu belirleyen sınırlara *etki alanı (scope)* denir. Python'da değişkenler tanımlandıkları yere göre ikiye ayrılır:

- *Küresel Değişkenler (Global Variables):* Fonksiyon dışında tanımlanır; aynı modüldeki tüm fonksiyonlar tarafından okunabilir.
- *Yerel Değişkenler (Local Variables):* Fonksiyon içinde (4 boşluk girintili alanda) tanımlanır. Yalnızca fonksiyon çalıştığı sürece RAM'de tutulur; fonksiyon bittiğinde bellekten silinir. Fonksiyon dışından yerel değişkene erişmeye çalışmak `NameError` hatasına yol açar.

#kod-cikti(columns: (60%, 40%), baslik: "Yerel ve Küresel Değişken", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  kurum = "Bilişim Lisesi"  # Küresel değişken

  def duyuru_yaz():
      mesaj = "Sınav haftası başladı."  # Yerel
      print(f"{kurum}: {mesaj}")

  duyuru_yaz()
  print(kurum)
  # print(mesaj)  -> NameError verir!
  ```
  ]
][
  ```text
  Bilişim Lisesi: Sınav haftası başladı.
  Bilişim Lisesi
  ```
]

#not_block(title: "Not:")[
  Bir fonksiyonun içinde, dışarıdaki küresel değişkenle *aynı isimde* yeni bir değişken tanımlanırsa Python fonksiyon içinde yerel olanı kullanır; dışarıdaki küresel değişkenin değeri değişmez (*gizleme / shadowing*). Küresel değişkeni fonksiyon içinden değiştirmek için `global degisken_adi` ifadesi gerekir, ancak temiz kod için değerleri `return` ile döndürmek tercih edilir.
]
