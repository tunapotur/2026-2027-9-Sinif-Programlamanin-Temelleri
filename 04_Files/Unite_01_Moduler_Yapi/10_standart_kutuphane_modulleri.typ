#import "/pageGeneralConfig.typ": *
#import "../../lib/not-block.typ": *
#import "../../lib/kod-bloklari.typ": *
#import "../../lib/icerik-tablo.typ": *
#import "../../lib/yardimcilar.typ": *

=== Standart Kütüphane Modülleri (math, random)

Python kurulumuyla birlikte gelen ve ek kurulum gerektirmeden doğrudan `import` edilebilen zengin modül koleksiyonuna *Standart Kütüphane (Standard Library)* denir. En sık kullanılan iki temel modül `math` ve `random` modülleridir:

- *`math` Modülü:* Karekök (`sqrt`), üs alma (`pow`), yukarı/aşağı yuvarlama (`ceil`, `floor`) ve pi sabiti (`math.pi`) gibi gelişmiş matematiksel araçlar sunar.
- *`random` Modülü:* Rastgele tam sayı üretme (`randint(a, b)`), listeden rastgele eleman seçme (`choice(liste)`) gibi oyun ve simülasyonlarda kullanılan araçlar içerir.

#kod-cikti(columns: (60%, 40%), baslik: "math ve random Kullanımı", baslik-yeri: "sag")[
  #kod-blok(width: 100%)[
  ```python
  import math
  import random

  yaricap = 5
  alan = math.pi * math.pow(yaricap, 2)
  print(f"Daire Alanı: {alan:.2f}")

  zar = random.randint(1, 6)
  print(f"Atılan Zar: {zar}")
  ```
  ]
][
  ```text
  Daire Alanı: 78.54
  Atılan Zar: 4
  ```
]

#not_block(title: "Not:")[
  `random.randint(a, b)` her iki sınırı da dâhil eder; `random.randint(1, 6)` için sonuç 1, 2, 3, 4, 5 veya 6 olabilir. `random.choice(liste)` listenin indeksini değil, rastgele seçtiği *elemanı* döndürür. Bu nedenle `random` içeren örneklerin çıktısı her çalıştırmada farklı olabilir; yukarıdaki zar değeri yalnızca örnek bir çıktıdır.
]
