#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== İç İçe Veri Yapılarının JSON Formatında Yönetimi

Gerçek uygulamalarda veriler çoğunlukla tek bir sözlük düzeyinde kalmaz. Bir sınıfta birden çok öğrenci, her öğrencide birden çok not bulunabilir. Bu modeli *liste ve sözlüklerin iç içe kullanılmasıyla* oluşturabiliriz. JSON, desteklenen bu yapıları iç içe biçimde saklayabilir.

==== Veri Modelini Tasarlama

Aşağıdaki modelde en dışta bir sözlük, `ogrenciler` anahtarına bağlı bir liste ve listenin içinde her öğrenci için ayrı bir sözlük vardır:

#kod-blok(width: 100%)[
```python
okul = {
    "sinif": "9-A",
    "ogrenciler": [
        {"ad": "Ece", "notlar": [70, 85]},
        {"ad": "Mert", "notlar": [90, 95]},
    ],
}
```
]

Bu yapıdaki temel erişim yolları şöyledir:

#icerik-tablo(
  tablo_baslik: "İç İçe Yapıda Erişim",
  sutunlar: (1.5fr, 1.5fr),
  sutun_basliklari: ("İfade", "Sonuç"),
  icerik_hizalama: left,
  [`okul["sinif"]`], [`"9-A"`],
  [`okul["ogrenciler"]`], [Öğrenci sözlüklerinin listesi],
  [`okul["ogrenciler"][0]`], [Ece'nin sözlüğü],
  [`okul["ogrenciler"][0]["ad"]`], [`"Ece"`],
  [`okul["ogrenciler"][1]["notlar"]`], [`[90, 95]`],
)

Köşeli parantezler soldan sağa doğru izlenir: Önce `ogrenciler` listesine, sonra listedeki indekse, en son sözlükteki anahtara ulaşılır.

==== Oku — Değiştir — Kaydet Akışı

İç içe JSON verileriyle çalışırken genel akış şöyledir:

+ `json.load()` ile bütün veriyi Python yapısına alın.
+ Liste ve sözlük işlemleriyle gereken ekleme veya güncellemeyi yapın.
+ Değiştirilen bütün yapıyı `json.dump()` ile aynı dosyaya yeniden kaydedin.

Aşağıdaki program Mert'e yeni not ekler, listeye yeni bir öğrenci ekler, veriyi JSON dosyasına kaydeder ve dosyadan geri okuyarak ortalamaları hesaplar:

#kod-cikti(columns: (1.35fr, 1fr), baslik: "İç içe veriyi güncelleme ve kalıcı saklama")[
```python
import json

okul = {
    "sinif": "9-A",
    "ogrenciler": [
        {"ad": "Ece", "notlar": [70, 85]},
        {"ad": "Mert", "notlar": [90, 95]},
    ],
}

okul["ogrenciler"][1]["notlar"].append(100)
okul["ogrenciler"].append({"ad": "İpek", "notlar": [80]})

with open("sinif.json", "w", encoding="utf-8") as dosya:
    json.dump(okul, dosya, ensure_ascii=False, indent=4)

with open("sinif.json", "r", encoding="utf-8") as dosya:
    okunan = json.load(dosya)

print("Sınıf:", okunan["sinif"])
for ogrenci in okunan["ogrenciler"]:
    notlar = ogrenci["notlar"]
    ortalama = sum(notlar) / len(notlar)
    print(f"{ogrenci['ad']}: {ortalama:.1f}")
```
][
```text
Sınıf: 9-A
Ece: 77.5
Mert: 95.0
İpek: 80.0
```
]

Burada `append(100)` mevcut not listesini değiştirirken ikinci `append(...)` öğrenci listesine yeni bir sözlük ekler. `json.dump()` çağrısında yalnızca `okul["ogrenciler"]` yerine en dıştaki `okul` verisinin kaydedilmesi, sınıf bilgisinin de korunmasını sağlar.

==== JSON Dosyası Neden a Modunda Güncellenmez?

JSON dosyası genellikle *tek bir bütün belgedir*. Yeni öğrenci eklemek için dosyanın sonuna `"a"` modunda ikinci bir sözlük yazmak, öğrenciyi mevcut listenin içine eklemez. Örneğin art arda yazılmış `{...}{...}` metni tek bir geçerli JSON belgesi değildir.

Bu nedenle değişikliklerde oku — değiştir — `"w"` ile yeniden kaydet akışı kullanılır. Buradaki `"w"` kullanımı bilinçlidir: Amaç eski JSON belgesini güncel ve eksiksiz belgeyle değiştirmektir. Küçük uygulamalarda bu yöntem yeterlidir; önemli verilerde önce yedek almak iyi bir alışkanlıktır.

#not_block(title: "Önemli Ayrım:")[
  Metin günlüğüne yeni satır eklemek için `"a"` uygundur. Ancak JSON nesnesinin içindeki bir listeye kayıt eklemek için önce `json.load()`, ardından Python'da `append()`, son olarak bütün veriyle `json.dump()` gerekir.
]

==== Eksik veya Bozuk JSON Dosyasını Yönetme

Bir veri dosyasının bulunmaması ile içeriğinin bozuk JSON olması farklı durumlardır. Bu hataları ayrı ayrı yakalamak kullanıcıya daha doğru bilgi verir:

#kod-blok(width: 100%)[
```python
import json
from pathlib import Path

yol = Path("sinif.json")

try:
    with yol.open("r", encoding="utf-8") as dosya:
        okul = json.load(dosya)
except FileNotFoundError:
    print("Veri dosyası bulunamadı; yeni kayıt oluşturabilirsiniz.")
except json.JSONDecodeError:
    print("JSON biçimi bozuk; dosyayı silmeden önce içeriğini kontrol edin.")
else:
    print("Öğrenci sayısı:", len(okul["ogrenciler"]))
```
]

Dosya yokken otomatik olarak boş bir yapı oluşturulabilir; ancak bozuk dosyayı sessizce boş veriyle değiştirmek veri kaybına neden olabilir. Hata mesajını görüp dosyayı incelemek daha güvenlidir.

==== Yönetim Kuralları

- Her seviyenin sözlük mü liste mi olduğunu belirleyin; sözlükte anahtar, listede indeks kullanın.
- Anahtar adlarını tutarlı tutun: Bir öğrencide `"ad"`, diğerinde `"isim"` kullanmak ortak döngüleri zorlaştırır.
- Boş not listesinde `sum(notlar) / len(notlar)` işlemi `ZeroDivisionError` oluşturur; gerçek uygulamada listenin boş olup olmadığını kontrol edin.
- Kullanıcıdan gelen sayısal notları `int()` veya `float()` ile dönüştürün; aksi hâlde JSON'da metin olarak saklanır ve sayısal işlemler zorlaşır.
- Her kayıttan sonra veriyi geri okuyup alanları kontrol etmek, kaydetme biçimindeki hataları erken fark etmenizi sağlar.
