#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

== İstisna Yönetimi

Programlar her zaman ideal koşullarda çalışmaz; kullanıcı sayı yerine metin girebilir, bir sayı sıfıra bölünmek istenebilir veya aranan bir dosya bulunamayabilir. Bu beklenmedik durumların programın çökmesine neden olmadan kontrollü biçimde ele alınmasına *istisna yönetimi (exception handling)* denir.

=== Programlamada Hata Türleri ve İstisna Kavramı

Python'da karşılaşılan hatalar üç temel grupta incelenir:

+ *Sözdizimi Hataları (Syntax Errors):* Python yazım kurallarına uyulmadığında (örneğin `:` unutulduğunda veya girinti yanlış yapıldığında) program hiç çalışmaya başlamadan verilen hatalardır.
+ *Çalışma Zamanı Hataları / İstisnalar (Runtime Errors / Exceptions):* Kodun yazımı doğrudur; ancak program çalışırken beklenmeyen bir durumla karşılaşıldığında ortaya çıkar (örneğin sıfıra bölme veya `int("abc")` dönüşümü).
+ *Mantık Hataları (Logic Errors):* Program hata vermeden çalışır; ancak formül veya koşul yanlış kurulduğu için beklenen sonucu üretmez (örneğin ortalamayı toplama yerine fark üzerinden hesaplamak).

#not_block(title: "Not:")[
  İstisna yönetimi (`try-except`), program çalışırken ortaya çıkan *çalışma zamanı hatalarını (istisnaları)* yakalamak için kullanılır. Sözdizimi hataları program çalışmadan önce düzeltilmelidir. `try-except`, hata vermeyen yanlış sonuçları yani *mantık hatalarını* bulamaz; bunlar örnek girdilerle test edilerek ve kod gözden geçirilerek fark edilir.
]

==== Hata Mesajını (Traceback) Okuma

Yakalanmayan bir istisna oluştuğunda Python bir *traceback* (geri izleme) mesajı gösterir. Bu mesajda hatanın oluştuğu satır ve istisnanın türü yer alır:

#kod-blok(width: 100%, satir-no: false)[
```python
sayi = int("abc")
```
]

#output-box(title: "Örnek Hata Mesajı")[
```text
Traceback (most recent call last):
  File "main.py", line 1, in <module>
    sayi = int("abc")
ValueError: invalid literal for int() with base 10: 'abc'
```
]

Mesajın son satırındaki `ValueError`, istisnanın türünü; devamındaki metin ise hatanın açıklamasını verir. Doğru `except` blokunu yazabilmek için önce istisna türünü belirlemek gerekir.
