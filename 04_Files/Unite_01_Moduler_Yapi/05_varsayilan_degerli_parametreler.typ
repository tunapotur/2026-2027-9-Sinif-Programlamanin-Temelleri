#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Varsayılan Değerli Parametreler

Fonksiyon tanımlanırken parametreye `=` ile başlangıç (varsayılan) değeri atanabilir. Bu sayede fonksiyon çağrılırken o parametre için argüman gönderilmezse Python otomatik olarak varsayılan değeri kullanır; yeni bir argüman gönderilirse varsayılan değerin yerine yeni değer geçer.

Varsayılan değerli bir parametreden sonra varsayılan değeri olmayan bir parametre yazılamaz. Örneğin `def fatura_kes(tutar, indirim_orani=10)` tanımı geçerlidir; ancak `def fatura_kes(tutar=1000, indirim_orani)` tanımı `SyntaxError` hatasına yol açar.

#ornek_baslik[Örnek 2: Varsayılan Parametreli Fatura Hesaplama]

#kod-blok(width: 100%)[
```python
def fatura_kes(tutar, indirim_orani=10):
    net_tutar = tutar - (tutar * indirim_orani / 100)
    return net_tutar

kurumsal_fatura = fatura_kes(1000, 20)
print(f"1. Senaryo (Yönetici İndirimi %20) -> Ödenecek Tutar: {kurumsal_fatura:.2f} TL")

standart_fatura = fatura_kes(1000)
print(f"2. Senaryo (Standart İndirim %10) -> Ödenecek Tutar: {standart_fatura:.2f} TL")
```
]

#output-box(title: "Terminal Çıktısı")[
```text
1. Senaryo (Yönetici İndirimi %20) -> Ödenecek Tutar: 800.00 TL
2. Senaryo (Standart İndirim %10) -> Ödenecek Tutar: 900.00 TL
```
]
