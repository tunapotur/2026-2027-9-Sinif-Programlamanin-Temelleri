#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

== Üniteleri Birleştiren Uygulama

=== Üniteler Arası Proje: Metin Dosyasından Veri Okuyup Sözlüklerle İşleyerek JSON Raporu Oluşturma

Bu projede bir metin dosyasındaki öğrenci kayıtları okunacak, karakter metotlarıyla temizlenip parçalanacak, sözlükler ve listelerle işlenecek ve elde edilen sonuçlar JSON dosyasına kaydedilecektir. Böylece karakter dizileri, sözlük veri yapısı ve dosya işlemleri ünitelerinde öğrenilenler tek bir programda birlikte kullanılır.

==== Projenin Amacı ve Kullanılacak Konular

Program aşağıdaki işlem zincirini uygular:

+ Metin dosyasını UTF-8 ile açar ve içeriği `splitlines()` ile satırlara ayırır.
+ Her satırdaki gereksiz boşlukları `strip()` ile temizler; boş satırları atlar.
+ Öğrenci adı, sınıfı ve notları `split()` ile ayırır.
+ Her öğrenciyi bir sözlükte, bütün öğrencileri ise sözlüklerden oluşan bir listede saklar.
+ Öğrenci ortalamalarını hesaplar; sınıf özetlerini `setdefault()` ile oluşturur.
+ Öğrencileri ortalamaya göre `sorted()` ile azalan sırada sıralar.
+ Raporu `json.dump()` ile kaydeder ve `json.load()` ile geri okuyup ekrana yazdırır.

==== Başlangıç Verisi

Çalışma klasöründe `ogrenciler.txt` adlı bir dosya oluşturun. Her satırda `ad;sınıf;notlar` düzenini kullanın; notları virgülle ayırın:

#output-box(title: "ogrenciler.txt İçeriği")[
```text
Elif;9-A;80,90,85
Mert;9-B;70,75,80
Çağla;9-A;95,100,90
Deniz;9-B;60,80
```
]

Bu dosyadaki her satır bir öğrenci kaydıdır. Örneğin `Elif;9-A;80,90,85` satırında öğrencinin adı `Elif`, sınıfı `9-A`, notları ise `80`, `90` ve `85`tir.

==== İstenen Çalışma

+ Dosya bulunamazsa kullanıcıya anlaşılır bir hata mesajı gösterin ve programı kontrollü biçimde sonlandırın.
+ Geçersiz satırları programı durdurmadan atlayın; satır numarasıyla uyarı verin.
+ Her öğrenci için `ad`, `sinif`, `notlar` ve `ortalama` anahtarlarından oluşan bir sözlük üretin.
+ Her sınıf için öğrenci sayısını ve sınıf ortalamasını hesaplayın.
+ Öğrencileri ortalaması en yüksekten en düşüğe doğru sıralayın.
+ Bütün sonuçları `rapor.json` dosyasına `ensure_ascii=False` ve `indent=4` ile kaydedin.
+ Dosyayı yeniden okuyarak sıralı öğrenci listesini, sınıf özetlerini ve genel ortalamayı yazdırın.

#not_block(title: "Beklenen Veri Akışı:")[
  `ogrenciler.txt` → satırlar → temizlenmiş alanlar → öğrenci sözlükleri → sınıf özetleri → sıralı rapor → `rapor.json`
]

==== Örnek Çözüm

Aşağıdaki çözümde dosya okuma, metin işleme, sözlüklerle gruplama, sıralama ve JSON'a kaydetme adımları aynı programda gösterilmiştir. Kod, okunabilirlik için iki bölüm hâlinde verilmiştir:

*1. Dosyadan Okuma ve Sınıf Verilerini Toplama*

#kod-blok(width: 100%, breakable: true)[
```python
import json
from pathlib import Path

KAYNAK = Path("ogrenciler.txt")
RAPOR = Path("rapor.json")


def ogrencileri_oku(yol):
    kayitlar = []

    with yol.open("r", encoding="utf-8") as dosya:
        satirlar = dosya.read().splitlines()

    
    for satir_no, satir in enumerate(satirlar, start=1):
        satir = satir.strip()
        if not satir:
            continue

        try:
            ad, sinif, notlar_metni = satir.split(";")
            notlar = [int(notu.strip()) for notu in notlar_metni.split(",")]
        except ValueError:
            print(f"Satır {satir_no} atlandı: geçersiz kayıt.")
            continue

        kayitlar.append({
            "ad": ad.strip(),
            "sinif": sinif.strip(),
            "notlar": notlar,
            "ortalama": round(sum(notlar) / len(notlar), 2),
        })

    return kayitlar


try:
    ogrenciler = ogrencileri_oku(KAYNAK)
except FileNotFoundError:
    print(f"Hata: {KAYNAK} bulunamadı.")
    raise SystemExit(1)

if not ogrenciler:
    print("İşlenecek geçerli öğrenci kaydı bulunamadı.")
    raise SystemExit(1)

sinif_ozetleri = {}
for kayit in ogrenciler:
    ozet = sinif_ozetleri.setdefault(
        kayit["sinif"],
        {"ogrenci_sayisi": 0, "ortalama_toplami": 0.0},
    )
    ozet["ogrenci_sayisi"] += 1
    ozet["ortalama_toplami"] += kayit["ortalama"]
```
]

*2. Raporu Sıralama, JSON'a Kaydetme ve Yazdırma*

#kod-blok(width: 100%, breakable: true)[
```python
for ozet in sinif_ozetleri.values():
    ozet["sinif_ortalamasi"] = round(
        ozet.pop("ortalama_toplami") / ozet["ogrenci_sayisi"], 2
    )

sirali_ogrenciler = sorted(
    ogrenciler,
    key=lambda kayit: kayit["ortalama"],
    reverse=True,
)
genel_ortalama = round(
    sum(kayit["ortalama"] for kayit in ogrenciler) / len(ogrenciler), 2
)
rapor = {
    "ogrenciler": sirali_ogrenciler,
    "sinif_ozetleri": sinif_ozetleri,
    "genel_ortalama": genel_ortalama,
}

try:
    with RAPOR.open("w", encoding="utf-8") as dosya:
        json.dump(rapor, dosya, ensure_ascii=False, indent=4)

    with RAPOR.open("r", encoding="utf-8") as dosya:
        okunan_rapor = json.load(dosya)


except OSError as hata:
    print(f"Dosya işlemi başarısız: {hata}")
    raise SystemExit(1)

print(f"{len(okunan_rapor['ogrenciler'])} öğrenci işlendi.")
for kayit in okunan_rapor["ogrenciler"]:
    print(f"{kayit['ad']} | {kayit['sinif']} | Ortalama: {kayit['ortalama']:.2f}")

for sinif, ozet in okunan_rapor["sinif_ozetleri"].items():
    print(
        f"{sinif} | Öğrenci: {ozet['ogrenci_sayisi']} | "
        f"Sınıf ortalaması: {ozet['sinif_ortalamasi']:.2f}"
    )

print(f"Genel ortalama: {okunan_rapor['genel_ortalama']:.2f}")
print(f"Rapor dosyası: {RAPOR}")
```
]

==== Örnek Ekran Çıktısı

#output-box(title: "Terminal Çıktısı")[
```text
4 öğrenci işlendi.
Çağla | 9-A | Ortalama: 95.00
Elif | 9-A | Ortalama: 85.00
Mert | 9-B | Ortalama: 75.00
Deniz | 9-B | Ortalama: 70.00
9-A | Öğrenci: 2 | Sınıf ortalaması: 90.00
9-B | Öğrenci: 2 | Sınıf ortalaması: 72.50
Genel ortalama: 81.25
Rapor dosyası: rapor.json
```
]

Oluşan JSON dosyasındaki sınıf özetleri bölümü şu yapıdadır:

#output-box(title: "rapor.json İçeriğinden Bir Bölüm")[
```json
"sinif_ozetleri": {
    "9-A": {
        "ogrenci_sayisi": 2,
        "sinif_ortalamasi": 90.0
    },
    "9-B": {
        "ogrenci_sayisi": 2,
        "sinif_ortalamasi": 72.5
    }
}
```
]

==== Çözümün Açıklaması

- `read()` bütün dosyayı tek metin olarak alır; `splitlines()` bu metni satır listesine dönüştürür. Satır sonu karakterleri listeye eklenmez.
- `satir.strip()` satırın başındaki ve sonundaki boşlukları temizler. Boş satır kalmışsa `continue` ile bir sonraki satıra geçilir.
- `split(";")` üç alanı, `split(",")` ise notları ayırır. Not metinleri `int()` ile sayıya dönüştürülür.
- Her öğrenci için oluşturulan sözlük, ilgili öğrencinin bütün verilerini tek bir kayıt altında toplar.
- `setdefault()` sınıf anahtarı yoksa başlangıç özetini oluşturur; anahtar zaten varsa mevcut özeti koruyarak döndürür.
- `sorted()` özgün listeyi değiştirmeden ortalamaya göre sıralanmış yeni bir liste üretir.
- `pop("ortalama_toplami")`, hesaplama sırasında kullanılan ara toplamı sözlükten çıkarır ve sınıf ortalamasını hesaplamak için döndürür.
- `json.dump()` raporu kalıcı hâle getirir; `json.load()` ile geri okunan veri ekran çıktısında kullanılır.

==== Kontrol Listesi ve Geliştirme Önerileri

+ `ogrenciler.txt` dosyasını geçici olarak yeniden adlandırarak `FileNotFoundError` durumunu test edin.
+ Dosyaya boş satır ve hatalı bir kayıt ekleyerek programın uygun satırları atladığını doğrulayın.
+ `rapor.json` içinde Türkçe karakterlerin kaçış dizilerine dönüşmeden saklandığını inceleyin.
+ Öğrencilerin özgün listedeki sırasıyla JSON'daki sırasını karşılaştırarak `sorted()` sonucunu kontrol edin.
+ İsteğe bağlı olarak en yüksek ortalamalı öğrenciyi, not aralığı filtrelemeyi veya sınıfa göre öğrenci listeleme özelliğini ekleyin.
