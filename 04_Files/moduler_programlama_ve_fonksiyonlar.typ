#import "/pageGeneralConfig.typ": *
#import "/lib/kod-bloklari.typ": *
#import "/lib/not-block.typ": *

#show: conf


#icindekiler()
#pagebreak(to: "odd")
#counter(page).update(1)
#set page(numbering: "1")

= Modüler Yapı ve İstisna Yönetimi
== Modüler Yapı

=== Kullanıcı Tanımlı Fonksiyon
=== Fonksiyon Tanımlama Standartları (def Anahtar Kelimesi)

Fonksiyon adları, `snake_case` kuralına göre küçük harflerle ve kelimeler arasına alt çizgi (`_`) konularak yazılır; yapılan işi açıkça belirtmelidir. İsimden sonra parametreler için `()`, ardından blok başlangıcını gösteren `:` eklenir. Gövde satırları *4 boşluk* içeriden yazılır.

#kod-blok(width: 100%)[
```python
# Fonksiyon Tanımlama Şablonu
def fonksiyon_adi(parametre_1, parametre_2):
    # Fonksiyon Gövdesi (4 boşluk girinti)
    islem_sonucu = parametre_1 + parametre_2
    return islem_sonucu
```
]

#ornek_baslik[Örnek 1: Parametresiz Temel Fonksiyon ve Çağırma (Call)]

Standart selamlama mesajını tek bir fonksiyonda toplayıp çağırma:

#kod-cikti(columns: (62%, 38%), baslik: "Fonksiyon Tanımlama ve Kullanma", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  # 1. AŞAMA: Fonksiyonun Tanımlanması
  def asistan_karsilama():
      print("=== Sistemine Hoş Geldiniz ===")
      print("Güvenlik Protokolleri Aktif.")
      print("------------------------------")

  # 2. AŞAMA: Fonksiyonun Çağrılması
  asistan_karsilama()
  ```
  ]
][
  ```text
  === Sistemine Hoş Geldiniz ===
  Güvenlik Protokolleri Aktif.
  ------------------------------
  ```
]

=== Parametre Yönetimi ve Veri Aktarımı (Girdi)

- *Parametre:* Fonksiyon tanımlanırken parantez içine yazılan, gelecek veriyi temsil eden yerel değişkendir (`parametre_1`, `parametre_2`).
- *Argüman:* Fonksiyon çağrılırken parantez içine gönderilen gerçek değerdir. Örneğin `fonksiyon_adi(25, 40)` çağrısında `25` ve `40` birer argümandır.

=== Dönüş Değeri İfadesinin Veri Aktarma Rolü (Çıktı)

Fonksiyonun ürettiği sonucu çağrıldığı yere döndürmek için `return` anahtar kelimesi kullanılır. `return` çalıştığında fonksiyon sonlanır; aynı yürütme yolunda `return` sonrasında kalan ve hiç çalışmayan satırlara *ölü kod (dead code)* denir.

=== Varsayılan Değerli Parametreler

Fonksiyon tanımlanırken parametreye `=` ile varsayılan değer atanabilir. Varsayılan değerli parametreler her zaman parantezin *en sağında* yer almalıdır; aksi hâlde Python `SyntaxError` hatası verir.

#ornek_baslik[Örnek 2: Varsayılan Parametreli Fatura Hesaplama]

#kod-blok(width: 100%)[
```python
def fatura_kes(tutar, indirim_orani=10):
    net_tutar = tutar - (tutar * indirim_orani / 100)
    return net_tutar

kurumsal_fatura = fatura_kes(1000, 20)
print(f"1. Senaryo (Yönetici İndirimi %20) -> Ödenecek Tutar: {kurumsal_fatura:.2f} TL")

standart_fatura = fatura_kes(1000)
print(f"2. Senaryo (Standart İndirim %10) -> Ödenecek Tutar: {standart_fatura:.2f} TL")
```
]

#output-box(title: "Terminal Çıktısı")[
```text
1. Senaryo (Yönetici İndirimi %20) -> Ödenecek Tutar: 800.00 TL
2. Senaryo (Standart İndirim %10) -> Ödenecek Tutar: 900.00 TL
```
]

=== Değişken Etki Alanı

- *Küresel Değişkenler (Global Variables):* Fonksiyon dışında tanımlanır; aynı modüldeki tüm fonksiyonlar tarafından okunabilir.
- *Yerel Değişkenler (Local Variables):* Fonksiyon içinde (4 boşluk girintili alanda) tanımlanır. Yalnızca fonksiyon çalıştığı sürece RAM'de tutulur; fonksiyon bittiğinde bellekten silinir.

=== Kodun Fiziksel Parçalanması: Modül Oluşturma ve İçe Aktarma

Büyüyen projelerde kod karmaşasını önlemek için ilişkili fonksiyonlar bağımsız `.py` dosyalarına bölünür; bu dosyalara *modül* denir. Başka bir dosyadaki modülü kullanmak için `import` komutu kullanılır:
+ Fonksiyonlar ayrı bir dosyaya (örneğin `hesaplama_motoru.py`) kaydedilir.
+ Ana dosyanın en üstüne `import hesaplama_motoru` yazılır.
+ Fonksiyon, modül adı ve nokta (`.`) operatörü ile çağrılır (`hesaplama_motoru.indirim_yap()`).

Bu yapı, kodun farklı projelerde yeniden kullanılabilmesini (*reusability*) sağlar.

=== Belirli Bileşenleri İçe Aktarma (from ... import)

=== Modüllere ve Fonksiyonlara Takma İsim Vermek

Uzun modül veya fonksiyon adlarını kısaltmak için `as` anahtar kelimesiyle takma isim (*aliasing*) verilir: `import modul_adi as yeni_isim`. Bu durumda modüle yalnızca yeni takma isimle erişilir.

#kod-blok(width: 100%)[
```python
# Standart içe aktarma yerine takma isim (alias) kullanımı
import asistan_finans as finans

# Fonksiyon artık kısa ad alanı üzerinden çağrılır:
finans.net_tutar_hesapla(1000, 10)
```
]

Modülün tamamı yerine yalnızca tek bir fonksiyonu takma isimle almak için `from modul_adi import fonksiyon as yeni_isim` kalıbı kullanılır; böylece fonksiyon nokta (`.`) olmadan doğrudan çağrılabilir.

=== Standart Kütüphane Modülleri (math, random)

== İstisna Yönetimi

=== Programlamada Hata Türleri ve İstisna Kavramı

=== Try-Except Yapısı

Hata oluşturabilecek kodlar `try`, hata yakalandığında çalışacak kodlar `except`, hata oluşsa da oluşmasa da en sonda çalışacak temizlik kodları `finally` blokuna yazılır:

#kod-blok(width: 100%)[
```python
try:
    riskli_gorev_satiri_1
    riskli_gorev_satiri_2
except BeklenenHataTuru as e:
    hata_uyarisi_ve_kurtarma_satiri
finally:
    temizlik_ve_kapanis_satiri
```
]

#ornek_baslik[Örnek 3: Çoklu İstisna Yönetimi (Güvenli Bölme İşlemi)]

Kullanıcının sayı yerine harf girmesi (`ValueError`) veya böleni `0` girmesi (`ZeroDivisionError`) durumlarını yöneten örnek:

#kod-blok(width: 100%)[
```python
print("--- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---")
try:
    # Hata riski taşıyan veri alma ve matematiksel işlem blokları
    bolunen = int(input("Bölünecek sayıyı giriniz: "))
    bolen = int(input("Bölen sayıyı giriniz: "))
    sonuc = bolunen / bolen
    print(f"İşlem Başarılı! Sonuç: {sonuc:.2f}")
# 1. Kalkan: Kullanıcı sayı yerine metin girerse devreye girer.
except ValueError as e:
    print(f"[SİSTEM UYARISI] Lütfen geçerli bir tam sayı giriniz! Detay: {e}")
# 2. Kalkan: Kullanıcı bölen olarak 0 (sıfır) girerse devreye girer.
except ZeroDivisionError as e:
    print(f"[SİSTEM UYARISI] Bir sayı sıfıra bölünemez! Detay: {e}")
# Ne olursa olsun en son çalışacak temizlik bloku
finally:
    print("Bölme işlemi denemesi sonlandı.")
```
]

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  output-box(title: "Terminal Çıktısı (Harf Girildiğinde)")[
  ```text
  --- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---
  Bölünecek sayıyı giriniz: on beş
  [SİSTEM UYARISI] Lütfen geçerli bir tam sayı giriniz! Detay: invalid literal for int() with base 10: 'on beş'
  Bölme işlemi denemesi sonlandı.
  ```
  ],
  output-box(title: "Terminal Çıktısı (Bölen 0 Girildiğinde)")[
  ```text
  --- GÜVENLİ BÖLME İŞLEMİ MODÜLÜ ---
  Bölünecek sayıyı giriniz: 12
  Bölen sayıyı giriniz: 0
  [SİSTEM UYARISI] Bir sayı sıfıra bölünemez! Detay: division by zero
  Bölme işlemi denemesi sonlandı.
  ```
  ],
)

=== Yaygın İstisna Türleri

=== Else ve Finally Blokları

=== Kontrollü Hata Fırlatma (raise Anahtar Kelimesi)
