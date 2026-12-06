#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Dosya İşlemleri (I/O) ve Veri Kalıcılığı Ünitesi Uygulama Soruları Cevapları

*Soru 1: İlk Metin Dosyam*
#kod-blok(width: 100%)[
```python
with open("selam.txt", "w", encoding="utf-8") as dosya:
    dosya.write("Merhaba, dünya!\n")

with open("selam.txt", "r", encoding="utf-8") as dosya:
    print(dosya.read(), end="")
```
]

*Soru 2: Sıfırlama mı, Ekleme mi?*
#kod-blok(width: 100%)[
```python
with open("gunluk.txt", "w", encoding="utf-8") as dosya:
    dosya.write("Eski kayıt\n")

with open("gunluk.txt", "w", encoding="utf-8") as dosya:
    dosya.write("Yeni günlük\n")

with open("gunluk.txt", "a", encoding="utf-8") as dosya:
    dosya.write("Ek kayıt\n")

with open("gunluk.txt", "r", encoding="utf-8") as dosya:
    print(dosya.read(), end="")
```
]

*Soru 3: pathlib ile Veri Klasörü*
#kod-blok(width: 100%)[
```python
from pathlib import Path

klasor = Path("veriler")
klasor.mkdir(parents=True, exist_ok=True)
yol = klasor / "dersler.txt"

with yol.open("w", encoding="utf-8") as dosya:
    dosya.write("Bilişim\n")

with yol.open("r", encoding="utf-8") as dosya:
    icerik = dosya.read().strip()

print("Kayıt yolu:", yol.as_posix())
print("Dosya içeriği:", icerik)
```
]

#pagebreak()
*Soru 4: readline() ve readlines() Birlikte*
#kod-blok(width: 100%)[
```python
with open("notlar.txt", "w", encoding="utf-8") as dosya:
    dosya.writelines(["Matematik\n", "Fizik\n", "Bilişim\n"])

with open("notlar.txt", "r", encoding="utf-8") as dosya:
    birinci_satir = dosya.readline().strip()
    kalan_satirlar = dosya.readlines()

print("Birinci satır:", birinci_satir)
print("Kalan satırlar:", kalan_satirlar)
```
]

*Soru 5: Takım Listesini Kaydetme*
#kod-blok(width: 100%)[
```python
takim = ["Elif\n", "Can\n", "Su\n"]

with open("takim.txt", "w", encoding="utf-8") as dosya:
    dosya.writelines(takim)

with open("takim.txt", "r", encoding="utf-8") as dosya:
    for sira, satir in enumerate(dosya, start=1):
        print(f"{sira}. {satir.strip()}")
```
]

*Soru 6: Eksik Dosyaya Karşı Güvenli Program*
#kod-blok(width: 100%)[
```python
from pathlib import Path

yol = Path("olmayan_notlar.txt")
print("Dosya kontrolü:", yol.is_file())

try:
    with yol.open("r", encoding="utf-8") as dosya:
        print(dosya.read(), end="")
except FileNotFoundError:
    print(f"Hata: {yol} bulunamadı.")

print("Program tamamlandı.")
```
]

*Soru 7: Öğrenci Bilgisini JSON'a Kaydetme*
#kod-blok(width: 100%)[
```python
import json

ogrenci = {
    "ad": "Şükran",
    "numara": 125,
    "aktif": True,
    "notlar": [85, 90],
}

with open("ogrenci.json", "w", encoding="utf-8") as dosya:
    json.dump(ogrenci, dosya, ensure_ascii=False, indent=4)

with open("ogrenci.json", "r", encoding="utf-8") as dosya:
    okunan = json.load(dosya)

print("Ad:", okunan["ad"])
print("Numara türü:", type(okunan["numara"]))
print("Not sayısı:", len(okunan["notlar"]))
```
]

*Soru 8: JSON Tür Dönüşümlerini İzleme*
#kod-blok(width: 100%)[
```python
import json

veri = {
    "puanlar": (70, 80),
    "gecti": True,
    "ozel": None,
    7: "Yedinci",
}

with open("turler.json", "w", encoding="utf-8") as dosya:
    json.dump(veri, dosya, ensure_ascii=False, indent=4)

with open("turler.json", "r", encoding="utf-8") as dosya:
    okunan = json.load(dosya)

print("Puanlar:", okunan["puanlar"])
print("Puan türü:", type(okunan["puanlar"]))
print("Geçti:", okunan["gecti"])
print("Özel:", okunan["ozel"])
print("Son anahtar:", repr(list(okunan)[-1]))
```
]

*Soru 9: Sınıf Notlarını Güncelleme*
#kod-blok(width: 100%)[
```python
import json

sinif = {
    "ad": "9-B",
    "ogrenciler": [
        {"ad": "Eylül", "notlar": [80, 90]},
        {"ad": "Arda", "notlar": [75, 85]},
    ],
}

sinif["ogrenciler"][0]["notlar"].append(95)
sinif["ogrenciler"].append({"ad": "Derin", "notlar": [100]})

with open("sinif.json", "w", encoding="utf-8") as dosya:
    json.dump(sinif, dosya, ensure_ascii=False, indent=4)

with open("sinif.json", "r", encoding="utf-8") as dosya:
    okunan = json.load(dosya)

print("Sınıf:", okunan["ad"])
for ogrenci in okunan["ogrenciler"]:
    notlar = ogrenci["notlar"]
    ortalama = sum(notlar) / len(notlar)
    print(f"{ogrenci['ad']}: {ortalama:.1f}")
```
]

#pagebreak()
*Soru 10: Kalıcı Kitaplık Uygulaması*
#kod-blok(width: 100%)[
```python
import json
from pathlib import Path


def kitaplik_yukle(yol):
    try:
        with yol.open("r", encoding="utf-8") as dosya:
            veri = json.load(dosya)
        print("Mevcut kitaplık yüklendi.")
        return veri
    except FileNotFoundError:
        print("Yeni kitaplık oluşturuldu.")
        return {
            "kitaplar": [
                {
                    "ad": "Beyaz Diş",
                    "yazar": "Jack London",
                    "odunc": False,
                },
                {
                    "ad": "Sefiller",
                    "yazar": "Victor Hugo",
                    "odunc": False,
                },
            ]
        }
    except json.JSONDecodeError:
        print("Hata: kitaplik.json bozuk; dosya korunmalıdır.")
        raise SystemExit(1)


def kitap_ekle(kitaplik, yeni_kitap):
    for kitap in kitaplik["kitaplar"]:
        if kitap["ad"] == yeni_kitap["ad"]:
            print(f"{yeni_kitap['ad']} zaten kayıtlı.")
            return

    kitaplik["kitaplar"].append(yeni_kitap)
    print(f"{yeni_kitap['ad']} eklendi.")


yol = Path("kitaplik.json")
kitaplik = kitaplik_yukle(yol)

yeni_kitap = {
    "ad": "Küçük Prens",
    "yazar": "Antoine de Saint-Exupéry",
    "odunc": False,
}
kitap_ekle(kitaplik, yeni_kitap)

if kitaplik["kitaplar"]:
    kitaplik["kitaplar"][0]["odunc"] = True

with yol.open("w", encoding="utf-8") as dosya:
    json.dump(kitaplik, dosya, ensure_ascii=False, indent=4)

print("--- KİTAP LİSTESİ ---")
for kitap in kitaplik["kitaplar"]:
    durum = "Ödünçte" if kitap["odunc"] else "Rafta"
    print(f"{kitap['ad']} | {durum}")

print("Toplam:", len(kitaplik["kitaplar"]), "kitap")
```
]
