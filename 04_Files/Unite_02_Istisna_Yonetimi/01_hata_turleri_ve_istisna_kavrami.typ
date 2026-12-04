#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

== İstisna Yönetimi (Exception Handling)

=== Programlamada Hata Türleri ve İstisna Kavramı

Programlama dillerinde karşılaşılan hatalar üç temel grupta incelenir:

+ *Sözdizimi Hataları (Syntax Errors):* Programlama dillerinde yazım kurallarına uyulmadığında ortaya çıkan hatalardır. Kodun içinde bu tip bir hata varsa kod derlenmez.
+ *Çalışma Zamanı Hataları / İstisnalar (Runtime Errors / Exceptions):* Program çalışırken beklenmeyen bir durumla karşılaşıldığında ortaya çıkan hatalardır. Sıfıra bölme veya `int("abc")` dönüşümü bu hatalara örnek verilebilir. Kodun yazımı doğru olduğu için kod derlenir; ancak program çalışırken ilgili satırda hata oluşur.
+ *Mantık Hataları (Logic Errors):* Program hata vermeden çalışır; ancak formül veya koşul yanlış kurulduğu için beklenen sonucu üretmez. Kodun içinde toplama yerine çarpma kullanmak gibi matematiksel hatalar bu tip hatalara örnek verilebilir. Bu hatalar derleyici tarafından tespit edilemez ve kod hatasız bir şekilde derlenir. Bu tip hatalar ancak yazılımı geliştiren ve test eden mühendisler ile programın kullanıcıları tarafından fark edilebilir.

*İstisna yönetimi (exception handling)*, programların çalışması sırasında ortaya çıkabilecek hataları yakalayıp kontrollü biçimde yöneterek çökmelerini engeller.

==== Hata Mesajını (Traceback) Okuma

Yakalanmayan bir istisna oluştuğunda Python bir *traceback* (geri izleme) mesajı gösterir. Bu mesajda hatanın oluştuğu satır ve istisnanın türü yer alır:

#kod-cikti(columns: (1fr, 1.4fr), baslik: "Hata Mesajı (Traceback)", baslik-yeri: "sol", aciklama: [Mesajın son satırındaki `ValueError`, istisnanın türünü; devamındaki metin ise hatanın açıklamasını verir. Doğru `except` blokunu yazabilmek için önce istisna türünü belirlemek gerekir.])[
```python
yas = int(input("Yaşınız: "))
```
][
```text
Yaşınız: yirmi
Traceback (most recent call last):
  File "main.py", line 1, in <module>
    yas = int(input("Yaşınız: "))
ValueError: invalid literal for int() with base 10: 'yirmi'
```
]
