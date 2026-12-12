#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== Uygulama Soruları Cevapları

*Soru 1: Karakter Sayısı ve İndeksleme*
#kod-blok(width: 100%)[
```python
metin = "PROGRAMLAMA"
print("Karakter sayısı:", len(metin))
print("İlk karakter:", metin[0])
print("Dördüncü karakter:", metin[3])
print("Son karakter:", metin[-1])
```
]

*Soru 2: Dilimleme ile Metin Parçalama*
#kod-blok(width: 100%)[
```python
metin = "PROGRAMLAMA"
print("İlk 7 karakter:", metin[:7])
print("Son 4 karakter:", metin[-4:])
print("İkişer adımla:", metin[::2])
print("Ters metin:", metin[::-1])
```
]

*Soru 3: Değiştirilemezlik ve Yeni Metin Üretme*
#kod-blok(width: 100%)[
```python
ad = "DENİZ"
yeni_ad = "C" + ad[1:]
print("Eski metin:", ad)
print("Yeni metin:", yeni_ad)
```
]
#block(breakable: false)[
*Soru 4: Döngü ile Sesli Harf ve İndeks Analizi*
#kod-blok(width: 100%)[
```python
kelime = "programlama"
sesliler = "aeiou"
sesli_adedi = 0
a_indeksleri = []

for indeks in range(len(kelime)):
    karakter = kelime[indeks]
    if karakter in sesliler:
        sesli_adedi += 1
    if karakter == "a":
        a_indeksleri.append(str(indeks))

print("Sesli harf sayısı:", sesli_adedi)
print("a harflerinin indeksleri:", ", ".join(a_indeksleri))
```
]
]

#block(breakable: false)[
*Soru 5: Metni Temizleme ve Yeniden Birleştirme*
#kod-blok(width: 100%)[
```python
ham = "  Python,ile,kodlama,öğreniyorum  "
temiz = ham.strip()
kelimeler = temiz.split(",")

print("Temiz metin:", temiz)
print("Kelime sayısı:", len(kelimeler))
print("Boşlukla:", " ".join(kelimeler))
print("Tireyle:", "-".join(kelimeler))
```
]
]

#block()[
*Soru 6: Kayıt Verisi İçerik Kontrolü*
#kod-blok(width: 100%)[
```python
ad = "Çiğdem"
numara = "1453"
sinif_kodu = "9A"
parola = "python"
```
]
#kod-blok(width: 100%)[
```python
mesaj = " \t"
print("Ad yalnızca harf mi:", ad.isalpha())
print("Numara yalnızca rakam mı:", numara.isdigit())
print("Sınıf kodu harf/rakam mı:", sinif_kodu.isalnum())
print("Parola küçük harf mi:", parola.islower())
print("Mesaj yalnızca boşluk mu:", mesaj.isspace())
```
]
]

*Soru 7: Biçimlendirilmiş Öğrenci Kartı*
#kod-blok(width: 100%)[
```python
ad = "ece yılmaz"
numara = 42
puan = 92.5

print(ad.title().center(24, "*"))
print("Numara: {}".format(str(numara).zfill(4)))
print("Puan".ljust(10, ".") + f"{puan:.1f}".rjust(7))
```
]

*Soru 8: Güvenli Arama ve Sayım*
#kod-blok(width: 100%)[
```python
metin = "programlama"

for aranan in ["a", "x"]:
    print(f"{aranan} için find sonucu: {metin.find(aranan)}")
    try:
        print(f"{aranan} için index sonucu: {metin.index(aranan)}")
    except ValueError:
        print(f"{aranan} için index hatası: ValueError")
    print(f"{aranan} harfi adedi: {metin.count(aranan)}")
```
]

#block(breakable: false)[
*Soru 9: Rapor Dosyalarını Süzme ve Adlarını Ayıklama*
#kod-blok(width: 100%)[
```python
dosyalar = ["rapor_final.pdf", "ödev.txt", "rapor_deneme.pdf"]

for dosya in dosyalar:
    if dosya.startswith("rapor_") and dosya.endswith(".pdf"):
        rapor_adi = dosya.removeprefix("rapor_").removesuffix(".pdf")
        print("Rapor adı:", rapor_adi)
    else:
        print("Atlandı:", dosya)
```
]
]

#[
*Soru 10: Kapsamlı Metin Analizi Raporu*
#kod-blok(width: 100%)[
```python
metin = input("Metin giriniz: ")
temiz = metin.strip()
kucuk = temiz.lower()
kelimeler = kucuk.split()
bosluksuz = kucuk.replace(" ", "")
sesli_adedi = 0

for karakter in bosluksuz:
    if karakter in "aeiou":
        sesli_adedi += 1

if bosluksuz == bosluksuz[::-1]:
    palindrom = "Evet"
else:
    palindrom = "Hayır"

print("Temiz metin:", temiz)
print("Kelime sayısı:", len(kelimeler))
print("Boşluksuz uzunluk:", len(bosluksuz))
print("Sesli harf sayısı:", sesli_adedi)
```
]

#kod-blok(width: 100%)[
```python
print("a harfi sayısı:", kucuk.count("a"))
print("Ters metin:", kucuk[::-1])
print("Palindrom mu:", palindrom)
```
]
]

#block(breakable: false)[
*Soru 11: Metin Sıralaması ve Normalize Kullanıcı Karşılaştırması*
#kod-blok(width: 100%)[
```python
metin1 = "10"
metin2 = "2"
kayitli = "Python"
giris = "  pYTHON  "

print('Metin sıralaması ("10" < "2"):', metin1 < metin2)
print("Sayısal sıralama (10 < 2):", int(metin1) < int(metin2))
print("Doğrudan kullanıcı eşleşmesi:", giris == kayitli)
normalize_giris = giris.strip().lower()
normalize_kayit = kayitli.strip().lower()
print("Normalize kullanıcı eşleşmesi:", normalize_giris == normalize_kayit)
```
]
]

*Soru 12: Farklı Satır Sonlarını ve Boş Satırları İşleme*
#kod-blok(width: 100%)[
```python
metin = "Birinci\nİkinci\r\nÜçüncü\rDördüncü"
satirlar = metin.splitlines()
print("Satırlar:", satirlar)
print("Satır sayısı:", len(satirlar))
print("Satır sonlarıyla:", metin.splitlines(keepends=True))

ornek = "Başlık\n\nGövde\n"
print("Boş satır örneği:", ornek.splitlines())
```
]

#block(breakable: false)[
*Soru 13: casefold() ile Harf Duyarsız Eşleştirme*
#kod-blok(width: 100%)[
```python
birinci = "Straße"
ikinci = "STRASSE"
kayitli = "Python"
giris = "  pYTHON  "

print("lower eşitliği:", birinci.lower() == ikinci.lower())
print("casefold eşitliği:", birinci.casefold() == ikinci.casefold())
normalize_giris = giris.strip().casefold()
normalize_kayit = kayitli.strip().casefold()
print("Normalize kullanıcı eşleşmesi:", normalize_giris == normalize_kayit)
print("İ casefold:", ascii("İ".casefold()))
print("İ ile i eşleşmesi:", "İ".casefold() == "i".casefold())
print("I ile ı eşleşmesi:", "I".casefold() == "ı".casefold())
```
]
]
