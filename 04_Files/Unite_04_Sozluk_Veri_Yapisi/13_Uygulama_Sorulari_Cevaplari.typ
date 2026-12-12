#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *

=== Uygulama Soruları Cevapları

*Soru 1: Öğrenci Kaydı Oluşturma ve Erişim*
#kod-blok(width: 100%)[
```python
ogrenci = {
    "ad": "Elif",
    "numara": 154,
    "notlar": [80, 90, 85],
    "aktif": True
}
print(f"Öğrenci: {ogrenci['ad']}, Numara: {ogrenci['numara']}")
print("Sözlük:", ogrenci)
print("Veri türü:", type(ogrenci))
print("İlk not:", ogrenci["notlar"][0])
```
]

*Soru 2: KeyError ve get() ile Güvenli Erişim*
#kod-blok(width: 100%)[
```python
kitap = {"ad": "Suç ve Ceza", "yazar": "Dostoyevski", "sayfa": 687}
print("Yazar:", kitap["yazar"])

try:
    print(kitap["yayinevi"])
except KeyError:
    print("KeyError yakalandı: yayinevi")

print("get() varsayılanı:", kitap.get("yayinevi"))
print("Yayınevi:", kitap.get("yayinevi", "Belirtilmemiş"))
print("Sayfa sayısı:", kitap.get("sayfa", 0))
```
]

*Soru 3: Ürün Bilgisi Ekleme ve Toplu Güncelleme*
#kod-blok(width: 100%)[
```python
urun = {"ad": "Defter", "fiyat": 40, "stok": 20}
urun["renk"] = "Mavi"
urun["stok"] += 5
urun.update({"fiyat": 45, "stok": 30, "marka": "Bilge"})
print("Güncel ürün:", urun)
```
]

*Soru 4: Oturum Verilerini Silme*
#kod-blok(width: 100%)[
```python
oturum = {
    "kullanici": "deniz",
    "tema": "koyu",
    "dil": "tr",
    "bildirim": True
}

del oturum["tema"]
kaldirilan_dil = oturum.pop("dil")
print("Kaldırılan dil:", kaldirilan_dil)
print("Ara durum:", oturum)
print("Varsayılan yetki:", oturum.pop("yetki", "standart"))
oturum.clear()
print("Temizlenmiş oturum:", oturum)
print("Öge sayısı:", len(oturum))
```
]

*Soru 5: Anahtar ve Değer Kontrolü*
#kod-blok(width: 100%)[
```python
stok = {"Kalem": 25, "Defter": 0, "Silgi": 8}
print("Kayıt sayısı:", len(stok))

if "Defter" in stok:
    print("Defter anahtarı var.")
    if stok["Defter"] == 0:
        print("Defter stoğu tükenmiş.")
else:
    print("Defter anahtarı yok.")

print("Kalemtıraş anahtarı var mı?", "Kalemtıraş" in stok)
print("25 değerler arasında mı?", 25 in stok.values())
```
]

*Soru 6: Ders Notlarının Görünümlerini Listeleme*
#kod-blok(width: 100%)[
```python
notlar = {"Matematik": 85, "Fizik": 90, "Bilişim": 100}
anahtarlar = list(notlar.keys())
degerler = list(notlar.values())
ogeler = list(notlar.items())

print("Anahtarlar:", anahtarlar)
print("Değerler:", degerler)
print("Ögeler:", ogeler)
```
]

*Soru 7: Döngüyle Rapor ve Filtreleme*
#kod-blok(width: 100%)[
```python
puanlar = {"Ali": 70, "Ayşe": 85, "Mehmet": 95}

for ad, puan in puanlar.items():
    print(f"{ad} -> {puan}")

toplam = 0
for puan in puanlar.values():
    toplam += puan

ortalama = toplam / len(puanlar)
print("Toplam:", toplam)
print(f"Ortalama: {ortalama:.2f}")

basarili = {}
for ad, puan in puanlar.items():
    if puan >= 80:
        basarili[ad] = puan
print("Başarılı öğrenciler:", basarili)
```
]

*Soru 8: Kelime Frekansı Sayacı*
#kod-blok(width: 100%)[
```python
kelimeler = ["elma", "armut", "elma", "kiraz", "armut", "elma"]
sayac = {}

for kelime in kelimeler:
    sayac[kelime] = sayac.get(kelime, 0) + 1

for kelime, adet in sayac.items():
    print(f"{kelime}: {adet}")

print("Farklı kelime sayısı:", len(sayac))
```
]

*Soru 9: İç İçe Sözlükle Sınıf Yönetimi*
#kod-blok(width: 100%)[
```python
siniflar = {
    "9/A": {"ogretmen": "Ayşe Yılmaz", "ogrenciler": ["Ali", "Ece"]},
    "9/B": {"ogretmen": "Mehmet Demir", "ogrenciler": ["Mert", "Zeynep", "Can"]}
}

print("9/B öğretmeni:", siniflar["9/B"]["ogretmen"])
print("9/A öğrenci sayısı:", len(siniflar["9/A"]["ogrenciler"]))

siniflar["9/A"]["ogrenciler"].append("Deniz")
print("Güncel 9/A:", siniflar["9/A"]["ogrenciler"])

siniflar["9/B"]["ogretmen"] = "Elif Kaya"
print("Yeni 9/B öğretmeni:", siniflar["9/B"]["ogretmen"])

ogretmen = siniflar.get("9/C", {}).get("ogretmen", "Kayıt yok")
print("9/C öğretmeni:", ogretmen)
```
]


#block(breakable: true)[
*Soru 10: Sözlük Listesiyle Kapsamlı Envanter Uygulaması*
#kod-blok(width: 100%, breakable: true)[
```python
urunler = [
    {"ad": "Kalem", "fiyat": 20, "stok": 10, "kategori": "Kırtasiye"},
    {"ad": "Defter", "fiyat": 50, "stok": 0, "kategori": "Kırtasiye"},
    {"ad": "Mouse", "fiyat": 300, "stok": 4, "kategori": "Elektronik"}
]

urunler[0].update({"fiyat": 25, "stok": 8})
urunler.append({
    "ad": "Silgi",
    "fiyat": 10,
    "stok": 20,
    "kategori": "Kırtasiye"
})

silinen = urunler.pop(1)
print("Silinen ürün:", silinen["ad"])

toplam_deger = 0
for urun in urunler:
    deger = urun["fiyat"] * urun["stok"]
    toplam_deger += deger
    print(
        f"{urun['ad']} | Fiyat: {urun['fiyat']} TL | "
        f"Stok: {urun['stok']} | Değer: {deger} TL"
    )

print(f"Toplam stok değeri: {toplam_deger:.2f} TL")

elektronik = []
for urun in urunler:
    if urun["kategori"] == "Elektronik":
        elektronik.append(urun["ad"])
print("Elektronik ürünler:", elektronik)
```
]
]

*Soru 11: Referans, Sığ Kopya ve Derin Kopya*
#kod-blok(width: 100%)[
```python
from copy import deepcopy

okul = {"ad": "Bilge", "siniflar": {"9/A": 30}}
referans = okul
sig = okul.copy()
derin = deepcopy(okul)

referans["aktif"] = True
sig["ad"] = "Bilim"
sig["siniflar"]["9/A"] = 32
derin["siniflar"]["9/A"] = 35

print("Okul:", okul)
print("Sığ kopya:", sig)
print("Derin kopya:", derin)
print("referans is okul:", referans is okul)
print("sig is okul:", sig is okul)
```
]

#block(breakable: true)[
*Soru 12: setdefault() ile Sınıf Grupları Oluşturma*
#kod-blok(width: 100%, breakable: true)[
```python
kayitlar = [("Ali", "9/A"), ("Mert", "9/B"), ("Ece", "9/A"), ("Can", "9/B"), ("Deniz", "9/C")]
siniflar = {}

for ad, sinif in kayitlar:
    siniflar.setdefault(sinif, []).append(ad)

mevcut = siniflar.setdefault("9/A", ["Yeni"])
yeni = siniflar.setdefault("9/D", [])
yeni.append("Elif")

print("Sınıflar:", siniflar)
print("Dönen mevcut liste:", mevcut)
```
]
]

#block(breakable: false)[
*Soru 13: Notları ve Stok Kayıtlarını Sıralama*
#kod-blok(width: 100%)[
```python
notlar = {"Mehmet": 75, "Ali": 90, "Ayşe": 85, "Deniz": 85}

print("Anahtar sırası:", sorted(notlar))
print("Öge sırası:", sorted(notlar.items()))

artan = sorted(notlar.items(), key=lambda oge: oge[1])
print("Artan notlar:", artan)

azalan = sorted(notlar.items(), key=lambda oge: oge[1], reverse=True)
azalan_sozluk = dict(azalan)
print("Azalan not sözlüğü:", azalan_sozluk)
print("Özgün sözlük:", notlar)

urunler = [
    {"ad": "Kalem", "stok": 25},
    {"ad": "Defter", "stok": 5},
    {"ad": "Silgi", "stok": 12}
]
stok_sirali = sorted(urunler, key=lambda urun: urun["stok"])
urun_adlari = []
for urun in stok_sirali:
    urun_adlari.append(urun["ad"])
print("Stok sırası:", urun_adlari)
```
]
]
