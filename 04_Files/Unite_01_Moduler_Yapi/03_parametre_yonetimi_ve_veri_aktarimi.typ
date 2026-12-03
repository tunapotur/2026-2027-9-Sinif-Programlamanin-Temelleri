#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Parametre Yönetimi ve Veri Aktarımı (Girdi)

Fonksiyonların her çağrıda farklı verilerle çalışabilmesi için dışarıdan veri alması gerekir. Bu veri aktarımı *parametre* ve *argüman* kavramlarıyla sağlanır:

- *Parametre:* Fonksiyon tanımlanırken parantez içine yazılan, gelecek veriyi temsil eden yerel değişkendir (`parametre_1`, `parametre_2`).
- *Argüman:* Fonksiyon çağrılırken parantez içine gönderilen gerçek değerdir. Örneğin `fonksiyon_adi(25, 40)` çağrısında `25` ve `40` birer argümandır.

Birden fazla parametre varsa aralarına virgül (`,`) konur ve fonksiyon çağrılırken argümanlar parametrelerle aynı sırada gönderilir.

#kod-cikti(columns: (60%, 40%), baslik: "Parametreli Fonksiyon Kullanımı", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  def ogrenci_bilgi(ad, sinif, puan):
      print(f"Öğrenci: {ad} ({sinif})")
      print(f"Sınav Puanı: {puan}")

  ogrenci_bilgi("Zeynep", "9-A", 92)
  ```
  ]
][
  ```text
  Öğrenci: Zeynep (9-A)
  Sınav Puanı: 92
  ```
]

==== İsimli Argümanlar (Keyword Arguments)

Argümanlar parametre sırasına göre değil, parametre adıyla eşleştirilerek de gönderilebilir. Bu kullanıma *isimli argüman* denir. İsimli argümanlarda `parametre_adi=deger` yazılır ve argümanların sırası sonucu değiştirmez:

#kod-cikti(columns: (60%, 40%), baslik: "Aynı Fonksiyonun İsimli Argümanlarla Çağrılması", baslik-yeri: "sol")[
  #kod-blok(width: 100%)[
  ```python
  def ogrenci_bilgi(ad, sinif, puan):
      print(f"Öğrenci: {ad} ({sinif})")
      print(f"Sınav Puanı: {puan}")

  ogrenci_bilgi(puan=92, ad="Zeynep", sinif="9-A")
  ogrenci_bilgi(sinif="9-B", puan=85, ad="Ali")
  ```
  ]
][
  ```text
  Öğrenci: Zeynep (9-A)
  Sınav Puanı: 92
  Öğrenci: Ali (9-B)
  Sınav Puanı: 85
  ```
]

#not_block(title: "Dikkat:")[
  - Fonksiyon kaç parametre bekliyorsa çağrılırken de o sayıda argüman gönderilmelidir; eksik veya fazla argüman `TypeError` hatasına yol açar.
  - Sıralı ve isimli argümanlar aynı çağrıda birlikte kullanılacaksa, sıralı argümanlar her zaman önce yazılmalıdır (örneğin `ogrenci_bilgi("Zeynep", puan=92, sinif="9-A")`).
]
