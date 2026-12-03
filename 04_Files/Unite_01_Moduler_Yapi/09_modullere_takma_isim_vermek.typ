#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Modüllere ve Fonksiyonlara Takma İsim Vermek

Uzun modül veya fonksiyon adlarını kısaltmak ya da isim çakışmalarını önlemek için `as` anahtar kelimesiyle takma isim (*aliasing*) verilir: `import modul_adi as yeni_isim`. Bu durumda modüle yalnızca yeni takma isimle erişilir.

#kod-blok(width: 100%)[
```python
# Önceki örnekte oluşturulan hesaplama_motoru.py modülü
import hesaplama_motoru as hm

son_fiyat = hm.indirim_yap(1000, 10)
print(f"İndirimli Fiyat: {son_fiyat:.2f} TL")
```
]

Modülün tamamı yerine yalnızca tek bir fonksiyonu takma isimle almak için `from modul_adi import fonksiyon as yeni_isim` kalıbı kullanılır; böylece fonksiyon nokta (`.`) olmadan doğrudan yeni takma adıyla çağrılabilir.

#kod-blok(width: 100%)[
```python
from hesaplama_motoru import indirim_yap as indirim

son_fiyat = indirim(1000, 10)
print(f"İndirimli Fiyat: {son_fiyat:.2f} TL")
```
]

#output-box(title: "Terminal Çıktısı")[
```text
İndirimli Fiyat: 900.00 TL
```
]
