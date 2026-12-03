#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Else ve Finally Blokları

`try-except` yapısında hata durumunu daha ayrıntılı yönetmek için iki yardımcı blok daha kullanılabilir:

- *`else` Bloku:* Yalnızca `try` bloku *hiç hata vermeden* tamamlandığında çalışır. Hata riski taşımayan devam işlemlerini `try` blokunun dışında tutarak kodun okunabilirliğini artırır.
- *`finally` Bloku:* `try` içinde hata oluşsa da oluşmasa da en sonda *kesinlikle* çalışır. Dosya kapatma, bağlantı sonlandırma veya kapanış mesajı yazdırma gibi temizlik işlemleri için kullanılır.

#kod-cikti(columns: (60%, 40%), baslik: "try-except-else-finally Akışı", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  try:
      yas = int(input("Yaşınız: "))
  except ValueError:
      print("Geçersiz giriş! Tam sayı yazın.")
  else:
      print(f"Kayıt başarılı. Yaş: {yas}")
  finally:
      print("Form kontrolü tamamlandı.")
  ```
  ]
][
  ```text
  Yaşınız: 15
  Kayıt başarılı. Yaş: 15
  Form kontrolü tamamlandı.
  ```
]

Hatalı girişte `else` blokunun atlandığına, ancak `finally` blokunun yine çalıştığına dikkat edin:

#output-box(title: "Terminal Çıktısı (Hatalı Giriş)")[
```text
Yaşınız: on beş
Geçersiz giriş! Tam sayı yazın.
Form kontrolü tamamlandı.
```
]
