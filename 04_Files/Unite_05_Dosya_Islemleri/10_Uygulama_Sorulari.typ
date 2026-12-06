#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *
#import "../../lib/sorular.typ": soru_bilgi

#let soru-genislik = 1fr
#let cikti-genislik = 18em
#let ara-bosluk = 12pt
#let hizalama = horizon

=== Dosya İşlemleri (I/O) ve Veri Kalıcılığı Ünitesi Uygulama Soruları

#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 1: İlk Metin Dosyam*\
#soru_bilgi[Konu: `open()`, `with`, `read()`, UTF-8 · Zorluk: Kolay]

`selam.txt` dosyasını `with open()` ve `"w"` moduyla oluşturun. Dosyaya UTF-8 kullanarak `Merhaba, dünya!` metnini ve satır sonu karakterini yazın. Ardından dosyayı `"r"` modunda açıp `read()` ile okuyun ve ekranda fazladan boş satır oluşmadan yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Merhaba, dünya!
```
]
)

#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 2: Sıfırlama mı, Ekleme mi?*\
#soru_bilgi[Konu: `"w"` ve `"a"` modları · Zorluk: Kolay]

`gunluk.txt` dosyasını önce `"w"` ile açıp `Eski kayıt` satırını yazın. Dosyayı ikinci kez `"w"` ile açarak `Yeni günlük` satırını yazın ve eski içeriğin silindiğini gözlemleyin. Sonra `"a"` modunda `Ek kayıt` satırını ekleyin. Her metnin sonuna `\n` koyun. Son dosya içeriğini okuyup yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı / Dosya İçeriği")[
```text
Yeni günlük
Ek kayıt
```
]
)

#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 3: pathlib ile Veri Klasörü*\
#soru_bilgi[Konu: Göreceli yol, `Path`, `/` işleci · Zorluk: Orta]

Çalışma klasörüne bağlı `veriler` adlı bir klasörü `pathlib.Path` ve `mkdir(parents=True, exist_ok=True)` ile oluşturun. Bu klasörde `dersler.txt` dosyasına `Bilişim` satırını UTF-8 olarak kaydedin. Dosya yolunu `as_posix()` ile, ardından dosya içeriğini ekrana yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Kayıt yolu: veriler/dersler.txt
Dosya içeriği: Bilişim
```
]
)

#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 4: readline() ve readlines() Birlikte*\
#soru_bilgi[Konu: Dosya imleci, satır sonları, liste · Zorluk: Orta]

`notlar.txt` dosyasına `Matematik`, `Fizik` ve `Bilişim` satırlarını yazın; her satır `\n` ile bitsin. Dosyayı yeniden açarak ilk satırı `readline()` ile okuyup satır sonunu temizleyin ve yazdırın. Kalan satırları `readlines()` ile bir listeye alıp doğrudan yazdırarak `\n` karakterlerinin korunduğunu gösterin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Birinci satır: Matematik
Kalan satırlar: ['Fizik\n', 'Bilişim\n']
```
]
)

#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 5: Takım Listesini Kaydetme*\
#soru_bilgi[Konu: `writelines()`, `for` ile okuma · Zorluk: Orta]

`takim = ["Elif\n", "Can\n", "Su\n"]` listesini `takim.txt` dosyasına `writelines()` ile kaydedin. Dosyayı yeniden açıp satır satır `for` döngüsüyle okuyun. Satır sonlarını `strip()` ile temizleyerek her ismin başına `1.` ile başlayan sıra numarası ekleyin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
1. Elif
2. Can
3. Su
```
]
)

#pagebreak()
#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 6: Eksik Dosyaya Karşı Güvenli Program*\
#soru_bilgi[Konu: `Path.is_file()`, `FileNotFoundError` · Zorluk: Orta]

Çalışma klasöründe `olmayan_notlar.txt` bulunmadığı varsayılacaktır. Önce `Path.is_file()` sonucunu `Dosya kontrolü: ...` biçiminde yazdırın. Ardından dosyayı `try-except` içinde okumaya çalışın; `FileNotFoundError` oluşursa `Hata: olmayan_notlar.txt bulunamadı.` mesajını verin. Programın sonunda `Program tamamlandı.` yazısını gösterin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Dosya kontrolü: False
Hata: olmayan_notlar.txt bulunamadı.
Program tamamlandı.
```
]
)

#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 7: Öğrenci Bilgisini JSON'a Kaydetme*\
#soru_bilgi[Konu: `json.dump()`, `json.load()`, `ensure_ascii=False` · Zorluk: Orta]

`{"ad": "Şükran", "numara": 125, "aktif": True, "notlar": [85, 90]}` sözlüğünü `ogrenci.json` dosyasına `ensure_ascii=False` ve `indent=4` ile kaydedin. Dosyayı geri okuyup öğrencinin adını, numarasının türünü ve not sayısını ekrana yazdırın. JSON dosyasında `aktif` alanının `true` olarak göründüğünü inceleyin.
  ],
  [
    #output-box(title: "Örnek Ekran Çıktısı")[
```text
Ad: Şükran
Numara türü: <class 'int'>
Not sayısı: 2
```
    ]
    #v(6pt)
    #output-box(title: "ogrenci.json İçeriği")[
```json
{
    "ad": "Şükran",
    "numara": 125,
    "aktif": true,
    "notlar": [
        85,
        90
    ]
}
```
    ]
  ]
)

#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 8: JSON Tür Dönüşümlerini İzleme*\
#soru_bilgi[Konu: Metin anahtarlar, `tuple`, `True`, `None` · Zorluk: Orta]

`veri = {"puanlar": (70, 80), "gecti": True, "ozel": None, 7: "Yedinci"}` verisini `turler.json` dosyasına kaydedip geri okuyun. Puan listesini ve türünü, `gecti` ile `ozel` değerlerini ve son anahtarı `repr()` ile yazdırın. Demetin listeye, sayısal anahtarın metne dönüştüğünü gözlemleyin.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Puanlar: [70, 80]
Puan türü: <class 'list'>
Geçti: True
Özel: None
Son anahtar: '7'
```
]
)

#pagebreak()
#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 9: Sınıf Notlarını Güncelleme*\
#soru_bilgi[Konu: İç içe sözlük/liste, JSON güncelleme · Zorluk: Zor]

`sinif.json` içinde saklanacak başlangıç verisi `{"ad": "9-B", "ogrenciler": [{"ad": "Eylül", "notlar": [80, 90]}, {"ad": "Arda", "notlar": [75, 85]}]}` olsun. Python'da Eylül'e `95` notunu, öğrenci listesine ise `{"ad": "Derin", "notlar": [100]}` kaydını ekleyin. Bütün veriyi `indent=4` ve `ensure_ascii=False` ile kaydedip geri okuyun; sınıf adını ve her öğrencinin ortalamasını bir ondalık basamakla yazdırın.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Sınıf: 9-B
Eylül: 88.3
Arda: 80.0
Derin: 100.0
```
]
)

#grid(
  columns: (soru-genislik, cikti-genislik),
  gutter: ara-bosluk,
  align: hizalama,
  [
    *Soru 10: Kalıcı Kitaplık Uygulaması*\
#soru_bilgi[Konu: JSON, iç içe veri, hata kontrolü, oku–değiştir–kaydet · Zorluk: Zor]

`kitaplik.json` dosyasını kullanan kapsamlı bir program yazın:
+ Dosya varsa `json.load()` ile yükleyin; yoksa `Beyaz Diş` ve `Sefiller` kitaplarını içeren `{"kitaplar": [...]}` yapısı oluşturun. Her kitapta `ad`, `yazar` ve `odunc` alanları bulunsun.
+ `Küçük Prens` kitabını yazarıyla birlikte ekleyin; aynı adlı kitap zaten varsa ikinci kopyayı eklemeyin.
+ Listenin ilk kitabını ödünç verilmiş (`odunc=True`) yapın ve bütün veriyi `ensure_ascii=False`, `indent=4` ile yeniden kaydedin.
+ Kitapları `Ödünçte` veya `Rafta` durumuyla ve toplam kitap sayısını ekrana yazdırın. Bozuk JSON hatasında dosyayı silmeyin; kullanıcıyı bilgilendirip programdan çıkın.

Örnek çıktı, veri dosyasının *ilk kez oluşturulduğu* çalıştırmaya aittir.
  ],
  output-box(title: "Örnek Ekran Çıktısı")[
```text
Yeni kitaplık oluşturuldu.
Küçük Prens eklendi.
--- KİTAP LİSTESİ ---
Beyaz Diş | Ödünçte
Sefiller | Rafta
Küçük Prens | Rafta
Toplam: 3 kitap
```
]
)
