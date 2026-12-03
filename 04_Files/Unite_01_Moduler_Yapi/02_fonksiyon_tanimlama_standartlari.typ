#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Fonksiyon Tanımlama Standartları (def Anahtar Kelimesi)

Python'da yeni bir fonksiyon tanımlamak için `def` (*define* — tanımla) anahtar kelimesi kullanılır. Fonksiyon adları, `snake_case` kuralına göre küçük harflerle ve kelimeler arasına alt çizgi (`_`) konularak yazılır; yapılan işi açıkça belirtmelidir (`not_hesapla`, `kullanici_selamla` gibi). İsimden sonra parametreler için `()`, ardından blok başlangıcını gösteren `:` eklenir. Gövde satırları *4 boşluk* içeriden yazılır.

#grid(
  columns: (auto,auto),
  gutter: 10pt,
  align: horizon,
  kod-blok(width: 100%)[
```python
# Fonksiyon Tanımlama Şablonu
def fonksiyon_adi(parametre_1, parametre_2):
    # Fonksiyon Gövdesi (4 boşluk girinti)
    islem_sonucu = parametre_1 + parametre_2
    return islem_sonucu
```
],
not_block(title: "Dikkat:")[
  Python kodları yukarıdan aşağıya doğru yorumlar. Bu nedenle bir fonksiyonu çağırmadan *önce* `def` ile tanımlamış olmalısınız; aksi hâlde `NameError` hatası alırsınız.
]
  )

#kod-cikti(columns: (62%, 38%), baslik: [Parametresiz Fonksiyon Tanımlama\ ve Çağırma (Call)], baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  # 1. AŞAMA: Fonksiyonun Tanımlanması
  def asistan_karsilama():
      print("=== Sistemine Hoş Geldiniz ===")
      print("Güvenlik Protokolleri Aktif.")
      print("Modüler Yapı Başlatılıyor...")
      print("Komut Bekleniyor...")
      print("------------------------------")

  # 2. AŞAMA: Fonksiyonun Çağrılması
  asistan_karsilama()
  ```
  ]
][
  ```text
  === Sistemine Hoş Geldiniz ===
  Güvenlik Protokolleri Aktif.
  Modüler Yapı Başlatılıyor...
  Komut Bekleniyor...
  ------------------------------
  ```
]
