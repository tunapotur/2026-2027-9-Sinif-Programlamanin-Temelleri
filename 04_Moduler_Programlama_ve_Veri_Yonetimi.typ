#import "pageGeneralConfig.typ": *

/* #show: conf

#outline(title: "İçindekiler", indent: 12pt)
#pagebreak(to: "odd")
#counter(page).update(1)
#set page(numbering: "1") */

#include "04_Files/bolum_baslik.typ"

// Unite 01 Fonksiyon Tanımı ve Moduler Yapi
#include "04_Files/Unite_01_Moduler_Yapi/01_kullanici_tanimli_fonksiyon.typ"
#include "04_Files/Unite_01_Moduler_Yapi/02_fonksiyon_tanimlama_standartlari.typ"
#include "04_Files/Unite_01_Moduler_Yapi/03_parametre_yonetimi_ve_veri_aktarimi.typ"
#include "04_Files/Unite_01_Moduler_Yapi/04_donus_degeri_ifadesi.typ"
#include "04_Files/Unite_01_Moduler_Yapi/05_varsayilan_degerli_parametreler.typ"
#include "04_Files/Unite_01_Moduler_Yapi/06_degisken_etki_alani.typ"
#include "04_Files/Unite_01_Moduler_Yapi/07_modul_olusturma_ve_ice_aktarma.typ"
#include "04_Files/Unite_01_Moduler_Yapi/08_belirli_bilesenleri_ice_aktarma.typ"
#include "04_Files/Unite_01_Moduler_Yapi/09_modullere_takma_isim_vermek.typ"
#include "04_Files/Unite_01_Moduler_Yapi/10_standart_kutuphane_modulleri.typ"
#include "04_Files/Unite_01_Moduler_Yapi/11_Uygulama_Sorulari.typ"
#include "04_Files/Unite_01_Moduler_Yapi/12_Uygulama_Sorulari_Cevaplari.typ"
#include "04_Files/Unite_01_Moduler_Yapi/13_infografik_moduler_yapi.typ"
#pagebreak()

// Unite 02 Istisna Yonetimi
#include "04_Files/Unite_02_Istisna_Yonetimi/01_hata_turleri_ve_istisna_kavrami.typ"
#include "04_Files/Unite_02_Istisna_Yonetimi/02_try_except_yapisi.typ"
#include "04_Files/Unite_02_Istisna_Yonetimi/03_yaygin_istisna_turleri.typ"
#include "04_Files/Unite_02_Istisna_Yonetimi/04_else_ve_finally_bloklari.typ"
#include "04_Files/Unite_02_Istisna_Yonetimi/05_kontrollu_hata_firlatma.typ"
#include "04_Files/Unite_02_Istisna_Yonetimi/06_Uygulama_Sorulari.typ"
#include "04_Files/Unite_02_Istisna_Yonetimi/07_Uygulama_Sorulari_Cevaplari.typ"
#include "04_Files/Unite_02_Istisna_Yonetimi/08_infografik_istisna_yonetimi.typ"
#pagebreak()

// Unite 03 Karakter Dizileri (string) Veri Tipi
#include "04_Files/Unite_03_Karakter_Dizileri/01_karakter_dizisi_olusturma.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/02_tirnak_kullanimi.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/03_kacis_karakterleri.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/04_len_ve_in_operatoru.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/05_indeks_ile_erisim.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/06_indexerror.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/07_dilimleme.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/08_degistirilemezlik.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/09_birlestirme_ve_tekrarlama.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/10_for_ile_gezinme.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/11_karsilastirma_ve_harf_duyarliligi.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/12_karakter_metotlari.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/13_splitlines_metodu.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/14_casefold_metodu.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/15_Uygulama_Sorulari.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/16_Uygulama_Sorulari_Cevaplari.typ"
#include "04_Files/Unite_03_Karakter_Dizileri/17_infografik_karakter_dizileri.typ"
#pagebreak()

// Unite 04 Sözlük Veri Yapısı (Dictionary)
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/01_sozluk_olusturma.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/02_erisim_keyerror_ve_get.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/03_veri_ekleme_ve_guncelleme.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/04_veri_silme.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/05_in_ve_len.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/06_keys_values_items.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/07_for_ile_gezinme.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/08_ic_ice_veri_modelleme.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/09_sozluk_kopyalama.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/10_setdefault_metodu.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/11_sozluk_siralama.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/12_Uygulama_Sorulari.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/13_Uygulama_Sorulari_Cevaplari.typ"
#include "04_Files/Unite_04_Sozluk_Veri_Yapisi/14_infografik_sozluk_veri_yapisi.typ"
#pagebreak()

// Unite 05 Dosya İşlemleri (I/O) ve Veri Kalıcılığı
#include "04_Files/Unite_05_Dosya_Islemleri/01_temel_mantik_ve_open.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/02_dosya_modlari_ve_encoding.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/03_dosya_yolu_yonetimi.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/04_with_open_baglam_yoneticisi.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/05_dosyadan_veri_okuma.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/06_dosyaya_yazma_ve_ekleme.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/07_filenotfounderror_ve_varlik_kontrolu.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/08_json_dump_ve_load.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/09_ic_ice_veri_yapilari_json.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/10_Uygulama_Sorulari.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/11_Uygulama_Sorulari_Cevaplari.typ"
#include "04_Files/Unite_05_Dosya_Islemleri/12_infografik_dosya_islemleri.typ"
#pagebreak()

// Unite 06 Bolum Kod Uygulamalari
#include "04_Files/Unite_06_Uygulama_Sorulari/01_Uygulama_Sorulari.typ"
#include "04_Files/Unite_06_Uygulama_Sorulari/02_Uygulama_Sorulari_Cevaplari.typ"
#pagebreak()

// Unite 07 Üniteleri Birleştiren Uygulama
#include "04_Files/Unite_07_Uniteler_Arasi_Proje/01_metin_sozluk_json_projesi.typ"
