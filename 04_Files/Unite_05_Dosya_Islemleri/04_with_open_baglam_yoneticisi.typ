#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== with open() Bağlam Yöneticisi

`with open()` yapısı, dosya işlemleri için kullanılan bir *bağlam yöneticisidir (context manager)*. Dosya blok içinde kullanılır; blok sona erdiğinde dosya Python tarafından *otomatik olarak kapatılır*. Bloktan normal şekilde çıkılması veya blok içinde bir hata oluşması bu kapanışı değiştirmez.

==== Temel Yazım

#kod-blok(width: 100%)[
```python
with open("dosya.txt", "r", encoding="utf-8") as dosya:
    icerik = dosya.read()
    # Dosya işlemleri bu girintili blokta yapılır.

# Blok bittiğinde dosya kapatılmıştır.
```
]

- `open("dosya.txt", "r", encoding="utf-8")` dosyayı açar.
- `as dosya`, açılan dosya nesnesine `dosya` adını verir.
- `:` işaretinden sonra gelen girintili blok dosyanın kullanıldığı alandır.
- Blok bittiğinde ayrıca `dosya.close()` yazmak gerekmez.

==== with Yapısının Çalışmasını Gözlemleme

Aşağıdaki `dersler.txt` dosyasının bulunduğunu ve son satırında da satır sonu karakteri olduğunu varsayalım:

#output-box(title: "dersler.txt İçeriği")[
```text
Matematik
Bilişim
```
]

#kod-cikti(columns: (1.2fr, 1fr), baslik: "Blok dışında dosya kapalıdır", aciklama: [`icerik` değişkeni blok dışında kullanılabilir; ancak kapanmış dosyadan yeniden okuma yapılamaz.])[
```python
with open("dersler.txt", "r", encoding="utf-8") as dosya:
    icerik = dosya.read()
    print("Blok içinde kapalı mı?", dosya.closed)

print(icerik, end="")
print("Blok dışında kapalı mı?", dosya.closed)
```
][
```text
Blok içinde kapalı mı? False
Matematik
Bilişim
Blok dışında kapalı mı? True
```
]

`dosya` değişkeni bloktan sonra da var olmaya devam eder; fakat temsil ettiği dosya artık kapalıdır. Bu nedenle `dosya.read()` çağrısı `ValueError: I/O operation on closed file.` hatası verir. Okunan metin ise `icerik` değişkeninde saklandığı için kullanılabilir.

==== Hata Oluşsa Bile Kapanış

Elle kapatılan bir dosyada, hata `close()` satırından önce oluşursa dosya açık kalabilir. `with` yapısında ise bloktan hata ile çıkılsa bile kapatma işlemi gerçekleştirilir:

#kod-cikti(columns: (1.25fr, 1fr))[
```python
try:
    with open("sayi.txt", "w", encoding="utf-8") as dosya:
        dosya.write("10\n")
        raise ValueError("Örnek hata")
except ValueError:
    print("Hata yakalandı.")

print("Dosya kapalı mı?", dosya.closed)
```
][
```text
Hata yakalandı.
Dosya kapalı mı? True
```
]

`raise ValueError(...)` burada yalnızca hatayla çıkış durumunu göstermek için kullanılmıştır. `with` dosyayı kapatır; oluşan istisnayı kendisi yutmaz. Bu yüzden örnekte hata `except ValueError` ile yakalanmıştır.

#not_block(title: "Önemli:")[
  `with` yapısı dosyayı otomatik kapatır, fakat her hatayı otomatik çözmez. Dosya bulunamıyorsa yine `FileNotFoundError`, yanlış modda yazma yapılırsa yine ilgili hata oluşur.
]

==== Elle Kapatma ile Karşılaştırma

#kod-cikti(columns: (1fr, 1fr), baslik: "Önerilen kısa ve güvenli kullanım", aciklama: [Aynı işi `open()` ve `close()` ile ayrı satırlarda yapmak mümkündür; ancak hata durumunda kapanışı yönetmek daha fazla kod gerektirir.])[
```python
# Önerilen:
with open("notlar.txt", "a", encoding="utf-8") as dosya:
    dosya.write("Yeni kayıt\n")

# Blok sonunda close() otomatik çağrılır.
print("Kayıt eklendi.")
```
][
```text
Kayıt eklendi.
```
]

Dosyadan okunan veri daha sonra da kullanılacaksa okuma sonucunu blok içinde bir değişkene alın; yalnızca dosya nesnesine güvenmeyin. Girintiyi doğru korumak, işlemlerin dosya açıkken yapılmasını sağlar.
