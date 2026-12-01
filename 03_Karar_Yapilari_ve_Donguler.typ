#import "pageGeneralConfig.typ": *
// #import "lib/qr_code.typ": *

#show: conf

#set document(title: "2026-2027 9. Sınıf Programlamanın Temelleri")
#align(center)[
  #title()
]

#outline(title: "İçindekiler", indent: 12pt)
#pagebreak(to: "odd")
#counter(page).update(1)
#set page(numbering: "1")

#include "03_Files/bolum_baslik.typ"

// Unite 01 Kosul Yapilari
#include "03_Files/Unite_01_Kosul_Yapilari/01_programin_akisi.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/02_kod_bloklari_ve_girinti.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/03_if_tek_yonlu_karar.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/04_if_else_cift_yonlu_karar.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/05_ornek_uygulamalar.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/06_if_elif_else_cok_kriterli.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/07_ic_ice_kosul_yapilari.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/08_karsilastirma_ve_mantiksal_operatorler.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/09_ic_ice_mi_mantiksal_mi.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/10_okunabilirlik_ve_kisa_devre.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/11_Uygulama_Sorulari.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/12_Uygulama_Sorulari_Cevaplari.typ"
#include "03_Files/Unite_01_Kosul_Yapilari/13_infografik_kosul_yapilari.typ"
#pagebreak()

// Unite 02 Dongu Yapilari ve Liste Islemleri
#include "03_Files/Unite_02_Dongu_Yapilari/01_donguye_neden_ihtiyac_duyariz.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/02_range_fonksiyonu.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/02_01_indekslerin_0_dan_baslamasi.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/03_for_dongusu.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/04_baslangic_bitis_adim.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/05_while_dongusu.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/06_sonsuz_dongu.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/07_ornek_uygulamalar.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/08_for_mu_while_mi.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/09_dongu_kontrol_ifadeleri.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/10_ic_ice_donguler.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/11_degiskenlerin_omru.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/12_Uygulama_Sorulari.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/13_Uygulama_Sorulari_Cevaplari.typ"
#include "03_Files/Unite_02_Dongu_Yapilari/14_infografik_dongu_yapilari.typ"
#pagebreak()

// Unite 03 Liste Islemleri
#include "03_Files/Unite_03_Liste_Islemleri/01_liste_kavrami_ve_olusturma.typ"
#include "03_Files/Unite_03_Liste_Islemleri/02_indis_ile_erisim_ve_degistirme.typ"
#include "03_Files/Unite_03_Liste_Islemleri/03_liste_dilimleme.typ"
#include "03_Files/Unite_03_Liste_Islemleri/04_len_ve_in_operatoru.typ"
#include "03_Files/Unite_03_Liste_Islemleri/05_dongu_ile_listede_gezinme.typ"
#include "03_Files/Unite_03_Liste_Islemleri/06_toplam_ortalama_en_buyuk_en_kucuk.typ"
#include "03_Files/Unite_03_Liste_Islemleri/07_liste_metotlari.typ"
#include "03_Files/Unite_03_Liste_Islemleri/08_Uygulama_Sorulari.typ"
#include "03_Files/Unite_03_Liste_Islemleri/09_Uygulama_Sorulari_Cevaplari.typ"
#include "03_Files/Unite_03_Liste_Islemleri/10_infografik_liste_islemleri.typ"
#pagebreak()

// Unite 04 Grafiksel Gorsellestirme
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/01_turtle_nedir.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/02_turtle_dahil_etme.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/03_cizim_ekrani_ve_koordinat_sistemi.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/04_hareket_ve_yon_komutlari.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/05_kalem_renk_ve_dolgu.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/06_dongulerle_duzgun_cokgen.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/07_ic_ice_dongulerle_desenler.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/08_sekli_dondurerek_tekrarlama.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/09_izgara_desenleri.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/10_kosul_ve_listelerle_renkli_desenler.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/11_Uygulama_Sorulari.typ"
#include "03_Files/Unite_04_Grafiksel_Gorsellestirme/12_Uygulama_Sorulari_Cevaplari.typ"
#pagebreak()

// Unite 05 Bolum Kod Uygulamalari
#include "03_Files/Unite_05_Uygulama_Sorulari/01_Uygulama_Sorulari.typ"
#include "03_Files/Unite_05_Uygulama_Sorulari/02_Uygulama_Sorulari_Cevaplari.typ"
