#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== Olmayan Dosyayı Açmak: FileNotFoundError ve Dosya Varlığını Kontrol Etmek

Okuma (`"r"`) modunda açılmak istenen dosya yoksa Python `FileNotFoundError` istisnası oluşturur. Aynı hata, dosya adı yanlış yazıldığında, dosya başka klasörde olduğunda veya göreceli yol beklenenden farklı bir çalışma klasöründe arandığında da ortaya çıkabilir.

==== FileNotFoundError Hatasını Yakalama

`try-except` kullanarak programın hata iletisiyle aniden durmasını önleyebilir ve kullanıcıya anlaşılır bir mesaj verebiliriz. Aşağıdaki örnekte çalışma klasöründe `olmayan_notlar.txt` bulunmadığını varsayalım:

#kod-cikti(columns: (1.5fr, 1fr), baslik: "Eksik dosyayı kontrollü karşılama", baslik-yeri: "sag")[
```python
from pathlib import Path

yol = Path("olmayan_notlar.txt")

try:
    with yol.open("r", encoding="utf-8") as dosya:
        print(dosya.read())
except FileNotFoundError:
    print(f"Hata: {yol} bulunamadı.")

print("Program çalışmaya devam ediyor.")
```
][
```text
Hata: olmayan_notlar.txt bulunamadı.
Program çalışmaya devam ediyor.
```
]

Hata oluştuğunda `with` gövdesindeki `print()` çalışmaz; `except FileNotFoundError` bloğu çalışır. Son satır ise hata yakalandığı için normal biçimde yürütülür.

#not_block(title: "Hata Türünü Doğru Seçin:")[
  Yalnızca `except FileNotFoundError` yazmak, eksik dosya dışındaki sorunları gizlemez. Örneğin dosya var ancak erişim izni yoksa `PermissionError` oluşabilir. Bütün hataları nedensiz biçimde yakalayan genel bir `except:` kullanmak gerçek sorunu bulmayı zorlaştırır.
]

==== pathlib ile Dosya Varlığını Kontrol Etme

Bazı durumlarda dosya yoksa hata almak yerine varsayılan bir içerik oluşturmak veya kullanıcıya seçenek sunmak isteriz. `pathlib.Path` bu kontrol için iki yararlı metot sağlar:

- `yol.exists()`: Belirtilen yolda bir dosya *veya klasör* varsa `True` döndürür.
- `yol.is_file()`: Yol varsa ve gerçekten bir dosyaya işaret ediyorsa `True` döndürür. Aynı adlı bir klasör varsa `False` döndürür.

Dosya açmadan önce yalnızca metin dosyasının varlığını kontrol etmek için genellikle `is_file()` daha açık bir seçimdir:

#kod-cikti(columns: (1.25fr, 1fr), baslik: "Dosya varsa oku, yoksa bilgilendir", aciklama: [Bu örnekte `ogrenci.txt` dosyasının bulunmadığı varsayılmıştır. Dosya varsa `else` yerine `if` bloğu çalışır.],baslik-yeri: "sag")[
```python
from pathlib import Path

yol = Path("ogrenci.txt")
print("Yol var mı?", yol.exists())
print("Bir dosya mı?", yol.is_file())

if yol.is_file():
    with yol.open("r", encoding="utf-8") as dosya:
        print(dosya.read(), end="")
else:
    print("Henüz öğrenci kaydı oluşturulmadı.")
```
][
```text
Yol var mı? False
Bir dosya mı? False
Henüz öğrenci kaydı oluşturulmadı.
```
]

#not_block(title: "İki Kontrolün Farkı:")[
  `exists()` yolda bir dosya ya da klasör varsa `True`, `is_file()` ise yalnızca gerçek bir dosya varsa `True` döndürür. Dosya mevcutken iki kontrol de `True` olur; yol bir klasöre işaret ediyorsa yalnızca `exists()` `True` kalır. Bu nedenle metin dosyalarında `is_file()` kullanmak, klasörün yanlışlıkla dosya gibi açılmaya çalışılmasını önler.
]

==== Klasör Yoksa Oluşabilecek Hata

`"w"` ve `"a"` modları dosyayı oluşturabilir; ancak *yol içindeki eksik klasörleri otomatik oluşturmaz*. `veriler` klasörü yokken `open("veriler/notlar.txt", "w")` çağrısı `FileNotFoundError` verebilir. Gerekli klasörü önceden oluşturabilirsiniz:

#kod-blok(width: 100%)[
```python
from pathlib import Path

klasor = Path("veriler")
klasor.mkdir(parents=True, exist_ok=True)

yol = klasor / "notlar.txt"
with yol.open("a", encoding="utf-8") as dosya:
    dosya.write("İlk not\n")

print(f"Kayıt yolu: {yol.as_posix()}")
```
]

`exist_ok=True`, klasör zaten varsa hata oluşmasını önler; `parents=True` ise gerekiyorsa üst klasörlerin de oluşturulmasını sağlar.

==== Kontrol ile Açma Arasındaki Fark

`is_file()` kontrolü kullanışlıdır; fakat kontrolden hemen sonra başka bir program dosyayı silebilir veya erişim koşulları değişebilir. Bu nedenle dosyanın gerçekten açılması gereken kritik işlemlerde `try-except FileNotFoundError` kullanmak hâlâ yararlıdır. Varlık kontrolü program akışını planlamaya, istisna yönetimi ise beklenmeyen açma sorunlarını karşılamaya yarar.

#not_block(title: "Sorun Giderme Sırası:")[
  `FileNotFoundError` aldığınızda önce dosya adını ve uzantısını, ardından `Path.cwd()` ile çalışma klasörünü ve oluşturduğunuz tam yolu yazdırarak kontrol edin. Dosya gerçekten başka yerdeyse rastgele `"w"` ile yeni dosya oluşturmak yerine yolu düzeltin.
]
