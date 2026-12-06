#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Dosya Yolu (Path) Yönetimi: Mutlak ve Göreceli Yollar

*Dosya yolu (path)*, bir dosyanın depolama alanındaki konumunu ifade eder. Python'ın doğru dosyayı bulabilmesi için dosya adının ve gerekiyorsa klasörlerin doğru yazılması gerekir.

==== Mutlak Yol

*Mutlak (tam) yol*, dosyanın konumunu sürücü veya kök dizinden başlayarak eksiksiz belirtir. Örneğin Windows'ta `C:/Okul/Proje/notlar.txt` mutlak bir yoldur. Dosya başka bir çalışma klasöründen açılırken mutlak yol yararlı olabilir; ancak program farklı bir bilgisayara taşındığında bu yol geçersiz hâle gelebilir.

Windows yolunda ters eğik çizgi kullanılacaksa kaçış karakterleriyle karışmaması için başa `r` eklenerek ham metin (raw string) yazılabilir:

```python
mutlak_yol = r"C:\Okul\Proje\notlar.txt"
```

Buradaki `r`, yolu göreceliden mutlaka dönüştürmez; yalnızca `\n` gibi karakterlerin kaçış dizisi olarak yorumlanmasını önler. Python'da Windows yollarında `C:/Okul/Proje/notlar.txt` biçiminde normal eğik çizgi de kullanılabilir.

==== Göreceli Yol ve Çalışma Klasörü

*Göreceli yol*, dosyanın konumunu programın o anki *çalışma klasörüne (current working directory — cwd)* göre belirtir:

- `notlar.txt`: Çalışma klasöründeki dosya.
- `veriler/notlar.txt`: Çalışma klasörünün içindeki `veriler` klasöründe bulunan dosya.
- `../notlar.txt`: Çalışma klasörünün bir üst klasöründeki dosya. `..`, üst klasörü temsil eder.

#not_block(title: "En Sık Karıştırılan Kural:")[
  Göreceli yol, her zaman `.py` dosyasının bulunduğu klasöre göre çözümlenmez. Python onu *programın başlatıldığı çalışma klasörüne* göre değerlendirir. Aynı program farklı klasörden başlatıldığında aynı göreceli yol farklı dosyayı gösterebilir.
]

Aşağıdaki örnekte çalışma klasörünün Windows'ta `C:\Okul\Proje` olduğunu varsayalım:

#kod-cikti(columns: (1.2fr, 1fr), baslik: "Göreceli yolun tam karşılığı", aciklama: [`Path.cwd()` o anki çalışma klasörünü verir. `/` işleci, `pathlib` ile yol parçalarını birleştirir.])[
```python
from pathlib import Path

print("Çalışma klasörü:", Path.cwd())
yol = Path("veriler") / "notlar.txt"
print("Göreceli yol:", yol.as_posix())
print("Tam yol:", (Path.cwd() / yol).as_posix())
```
][
```text
Çalışma klasörü: C:\Okul\Proje
Göreceli yol: veriler/notlar.txt
Tam yol: C:/Okul/Proje/veriler/notlar.txt
```
]

Bu terminal çıktısı örnektir; kendi bilgisayarınızda klasör adları farklı görünür. `as_posix()` yolu eğik çizgili metin olarak gösterir ve özellikle ekran çıktılarında biçimi standartlaştırır.

==== pathlib ile Taşınabilir Yol Oluşturma

Standart kütüphanedeki `pathlib` modülünün `Path` sınıfı, işletim sistemine uygun yollar oluşturmayı kolaylaştırır:

#kod-blok(width: 100%)[
```python
from pathlib import Path

klasor = Path("veriler")
dosya_yolu = klasor / "ogrenciler.txt"

with dosya_yolu.open("w", encoding="utf-8") as dosya:
    dosya.write("Ece\n")
```
]

Burada `Path("veriler") / "ogrenciler.txt"` ifadesindeki `/`, matematiksel bölme değildir; iki yol parçasını birleştirir. `Path` nesnelerinin `open()` metodu da bulunur. `Path("veriler") / "ogrenciler.txt"` göreceli bir yoldur ve yine çalışma klasörüne bağlıdır.

==== Program Dosyasına Göre Yol Belirleme

Verilerin her durumda `.py` dosyasının yanındaki klasörden okunması isteniyorsa çalışma klasörü yerine program dosyasının konumu temel alınabilir:

#kod-blok(width: 100%)[
```python
from pathlib import Path

proje_klasoru = Path(__file__).resolve().parent
veri_klasoru = proje_klasoru / "veriler"
veri_klasoru.mkdir(parents=True, exist_ok=True)

dosya_yolu = veri_klasoru / "notlar.txt"
with dosya_yolu.open("a", encoding="utf-8") as dosya:
    dosya.write("Yeni not\n")
```
]

- `__file__`, çalışan `.py` dosyasının yolunu taşır.
- `resolve()` yolu mutlak hâle getirir; `parent` ise dosyanın bulunduğu klasörü verir.
- `mkdir(parents=True, exist_ok=True)` gerekli klasörleri oluşturur. Klasör zaten varsa hata vermez.
- Bu kullanım bir `.py` programı için uygundur; etkileşimli Python kabuğunda `__file__` tanımlı olmayabilir.

#not_block(title: "Güvenlik ve Düzen:")[
  Deneme dosyalarınızı `veriler` gibi ayrı bir klasörde tutun. Bilmediğiniz mutlak yollardaki dosyaları `"w"` ile açmayın. Dosya yolunu yazdırmak, yanlış klasöre yazma sorunlarını bulmanın en kolay yollarından biridir.
]
