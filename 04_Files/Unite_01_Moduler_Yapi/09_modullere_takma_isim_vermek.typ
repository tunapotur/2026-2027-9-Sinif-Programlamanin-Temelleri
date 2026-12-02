#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Modüllere ve Fonksiyonlara Takma İsim Vermek

Uzun modül veya fonksiyon adlarını kısaltmak ya da isim çakışmalarını önlemek için `as` anahtar kelimesiyle takma isim (*aliasing*) verilir: `import modul_adi as yeni_isim`. Bu durumda modüle yalnızca yeni takma isimle erişilir.

#kod-blok(width: 100%)[
```python
# Standart içe aktarma yerine takma isim (alias) kullanımı
import asistan_finans as finans

# Fonksiyon artık kısa ad alanı üzerinden çağrılır:
finans.net_tutar_hesapla(1000, 10)
```
]

Modülün tamamı yerine yalnızca tek bir fonksiyonu takma isimle almak için `from modul_adi import fonksiyon as yeni_isim` kalıbı kullanılır; böylece fonksiyon nokta (`.`) olmadan doğrudan yeni takma adıyla çağrılabilir.

#kod-blok(width: 100%)[
```python
from asistan_finans import net_tutar_hesapla as net_hesap

odeme = net_hesap(1000, 10)
print(f"Net Ödeme: {odeme:.2f} TL")
```
]
