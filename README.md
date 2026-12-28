\# Türkiye'de Ölümlülük Değişimi: Hayat Tabloları, Annüiteler ve Hayat Sigortası Fiyatlaması



\## Araştırma Motivasyonu ve Proje Amacı



Ölümlülük, bir kişinin belirli bir yaşta ölme olasılığı demektir. Sigorta şirketleri ve emeklilik sistemleri bunu her gün kullanır.



İnsanlar daha uzun yaşarsa sigortacılar daha çok yıl boyunca ödeme yapabilir. İnsanlar daha erken ölürse ölüm tazminatları daha erken ödenebilir. Bu değişimler şunları etkileyebilir:

\- beklenen yaşam süresi (bir kişinin ortalama kaç yıl yaşaması beklenir)

\- sigorta ödemelerinin ne kadar süreceği

\- annüitelerin değeri (kişi hayattayken yapılan düzenli ödemeler)

\- emeklilik planlarının uzun vadeli maliyeti

\- sigorta şirketlerinin riski

\- ileri yaşlar için finansal planlama



Türkiye İstatistik Kurumu (TÜİK) her yıl yeni hayat tabloları yayımlıyor. Bu tablolar güncel veri kullanıyor. Bu proje, ölümlülüğün nasıl değiştiğini ve bunun aktüeryal hesapları nasıl etkileyebileceğini incelemek için bu tabloları kullanıyor.



Yeni tabloları TRH-2010 ile de karşılaştırıyorum. TRH-2010, Türkiye için eski bir hayat tablosudur. Karşılaştırma, verilerin zaman içinde ne kadar değiştiğini gösteriyor.



Bu proje, aktüerya teorisini gerçek nüfus verileri ve pratik fiyatlama hesaplarıyla birleştirmek için geliştirildi.



\## Araştırma Soruları



1\. TÜİK 2021–2023 ve 2022–2024 hayat tabloları arasında ölüm olasılıkları nasıl değişti?

2\. Ölümlülük örüntüleri erkeklerde ve kadınlarda farklı mı?

3\. Bu dönemler arasında beklenen yaşam süresi nasıl değişiyor?

4\. Güncel TÜİK tabloları TRH-2010 ile nasıl karşılaştırılıyor?

5\. Ölümlülük ve faiz oranları annüite değerlerini nasıl etkiliyor?

6\. Ölümlülük ve faiz oranları vadeli hayat sigortası primlerini nasıl etkiliyor?

7\. Beklenen yaşam süresi eğitim düzeyine göre farklılaşıyor mu?

8\. Farklı yaş grupları için kaç sağlıklı yaşam yılı bildiriliyor?



\## Aktüerya Bilimi İçin Önemi



\- Hayat sigortası fiyatları ölüm olasılığına bağlıdır.

\- Annüite fiyatları hayatta kalma olasılığına bağlıdır.

\- Beklenen yaşam süresi değişirse uzun vadeli ödemeler de değişebilir.

\- Sigortacılar ve emeklilik planları ölümlülük varsayımları kullanır. Bunlar, insanların ne kadar yaşayacağına dair en iyi tahminleridir.

\- Yeni nüfus verileri, aktüerlerin eski varsayımların hâlâ iyi olup olmadığını kontrol etmesine yardımcı olabilir.

\- Eğitim ve sağlıklı yaşam yılları, gruplar arasındaki farklar hakkında ek bilgi verir.



Bu proje, bu değişimlerin tam parasal etkisini ölçmüyor. Yalnızca hesaplamaların gösterdiğini raporluyor.



\## Veri Kaynakları



Bu proje resmi nüfus verilerini ve tarihsel hayat tablosu verilerini kullanıyor.



| Veri | Dönem | Kullanım |

|---|---|---|

| TÜİK tek yaş hayat tabloları | 2021–2023 | Ölümlülük analizi |

| TÜİK tek yaş hayat tabloları | 2022–2024 | Ölümlülük analizi ve fiyatlama |

| TRH-2010 hayat tablosu | Tarihsel referans | Karşılaştırma |

| Yıllık ölüm istatistikleri (TÜİK, Temel ölümlülük göstergeleri) | 2009–2025 | Yıllık ölüm eğilimleri |

| Eğitim düzeyine göre beklenen yaşam süresi | 2022–2024 | Eğitim analizi |

| Sağlıklı yaşam yılları | 2022–2024 | Sağlıklı yaşam analizi |



TÜİK hayat tabloları toplam, erkek ve kadın verilerini içeriyor. Tablolar 0–99 yaşlarını ve 100+ açık yaş grubunu kapsıyor.

Tablolar başlangıç sayısı olarak 100.000 kişi kullanıyor (buna radix denir).



Yıllık ölümler (2009–2025): Türkiye İstatistik Kurumu (TÜİK), Ölüm ve Ölüm Nedeni İstatistikleri, 2025. Tablo: Temel ölümlülük göstergeleri, 2009–2025. \[Resmi kaynak](https://veriportali.tuik.gov.tr/Bulten/Index?p=Death-and-Causes-of-Death-Statistics-2025-58233)



Orijinal veri dosyaları `data/raw` içinde. Temizlenmiş veri dosyaları `data/processed` içinde.



\## Araştırma Tasarımı ve Analiz Süreci



1\. \*\*Veri aktarma:\*\* Resmi veri dosyalarını projeye aldım.

2\. \*\*Veri temizleme:\*\* İki TÜİK tablosunu aynı biçime getirip kontrol ettim.

3\. \*\*Ölümlülük analizi:\*\* Ölüm olasılıklarını yaş ve cinsiyete göre karşılaştırdım.

4\. \*\*Beklenen yaşam süresi:\*\* Farklı yaşlardaki değişimlere baktım.

5\. \*\*Tarihsel karşılaştırma:\*\* TÜİK'i TRH-2010 ile karşılaştırdım.

6\. \*\*Yıllık ölüm analizi:\*\* 2009'dan 2025'e yıllık ölüm sayılarını inceledim.

7\. \*\*Annüite fiyatlaması:\*\* Farklı yaşlar, cinsiyetler ve faiz oranları için annüite değerlerini hesapladım.

8\. \*\*Hayat sigortası fiyatlaması:\*\* Vadeli hayat sigortası net tek primlerini hesapladım.

9\. \*\*Eğitim analizi:\*\* Beklenen yaşam süresini eğitim düzeyine göre karşılaştırdım.

10\. \*\*Sağlıklı yaşam analizi:\*\* Yaş gruplarına göre sağlıklı yaşam yıllarına baktım.

11\. \*\*Doğrulama:\*\* Sonuçları ikinci bir yöntemle kontrol ettim.



R; temizleme, hesaplamalar, tablolar ve grafikler için kullanıldı.



\## Sonuçlar ve Yorum



\### 1. Ölüm olasılıkları

Bu bölüm, 2021–2023 ve 2022–2024 tablolarındaki ölüm olasılıklarını toplam nüfus, erkekler ve kadınlar için karşılaştırıyor.



0 yaşında olasılıklar iki dönemde neredeyse aynıydı. Toplam nüfus ve erkekler için biraz daha yüksekti. Kadınlar için biraz daha düşüktü. Farklar çok küçük. TÜİK bu değerleri beş ondalık basamağa yuvarlıyor.



\[KONTROL: 20, 40, 60, 65, 70, 75 ve 80 yaşlarının sonucunu, toplam, erkek ve kadın için CSV'yi kontrol ettikten sonra yaz.]



Bu önemli, çünkü hayat sigortası ve annüite fiyatları bu olasılıkları kullanır.



\### 2. Beklenen yaşam süresi



| Nüfus | 2021–2023 | 2022–2024 | Değişim |

|---|---|---|---|

| Toplam | 77,3 | 78,1 | +0,8 |

| Erkek | 74,7 | 75,5 | +0,8 |

| Kadın | 80,0 | 80,7 | +0,7 |



Doğuşta beklenen yaşam süresi, yeni dönemde üç grupta da daha yüksekti. Kadınlarda beklenen yaşam süresi iki dönemde de erkeklerden yüksekti.



İnsanlar daha uzun yaşadığında uzun vadeli ödemeler daha çok yıl devam edebilir. Bu, sigorta ve emeklilik için önemlidir.



\### 3. TRH-2010 ile karşılaştırma



| Nüfus | TÜİK 2022–2024 | TRH-2010 | Fark |

|---|---|---|---|

| Kadın | 80,7 | 78,0 | +2,7 |

| Erkek | 75,5 | 71,9 | +3,6 |



Doğuşta TÜİK değerleri TRH-2010 değerlerinden yüksek. Tablolar farklı dönemleri kapsıyor ve farklı yöntemler kullanmış olabilir. Bu yüzden bu bir tarihsel karşılaştırmadır. Hangi tablonun daha doğru olduğunu test etmez.



\### 4. Yıllık ölüm analizi

Bu bölüm, 2009'dan 2025'e Türkiye'deki ölüm sayılarına bakıyor.



Ölüm sayısı, nüfus büyüklüğünden ve yaş yapısından da etkilenir. Bu yüzden ölüm olasılığıyla aynı şey değildir.



\[KONTROL: CSV'nden 2–3 sayı ekle, örneğin 2009, 2021 ve 2025.]



\### 5. Annüite fiyatlaması

Projede 24 annüite senaryosu var. Bunlar giriş yaşı, cinsiyet, faiz oranı ve 2022–2024 tablosundaki hayatta kalma olasılıklarını kullanıyor. Model, kişi hayattaysa her yılın sonunda bir tutar ödüyor.



Ödemeler 100 yaşında duruyor. Model 100 yaşından sonraki ödemeleri saymıyor. Bu yüzden değerler tam ömür boyu annüiteden biraz daha düşük.



\[KONTROL: Sonuçları yalnızca `annuity\_pricing\_results.csv` ve `annuity\_validation.csv` dosyalarını kontrol ettikten sonra ekle.]



Dosyalar: `outputs/tables/annuity\_pricing\_results.csv`, `annuity\_summary.csv`, `annuity\_validation.csv`



\### 6. Vadeli hayat sigortası fiyatlaması

Projede 24 vadeli hayat sigortası senaryosu var. Bunlar giriş yaşı, cinsiyet, faiz oranı ve ölüm olasılıklarını kullanıyor.



Net tek prim, model varsayımlarına göre poliçenin başında bir kez ödenen tutardır. Teminat 100 yaşında bitiyor. Model, 100 yaşından önceki ölümü kapsıyor. Masrafları, kârı ve vergileri içermiyor.



\[KONTROL: Sonuçları yalnızca `life\_insurance\_net\_single\_premiums.csv` dosyasını kontrol ettikten sonra ekle.]



Dosyalar: `outputs/tables/life\_insurance\_net\_single\_premiums.csv`, `life\_insurance\_summary.csv`



\### 7. Eğitim düzeyine göre beklenen yaşam süresi

Bu bölüm, 2022–2024 için beklenen yaşam süresini eğitim düzeyi, yaş ve cinsiyete göre karşılaştırıyor.



Sonuçlar yalnızca veriyi tanımlar. Farkların tek nedeninin eğitim olduğunu göstermez.



\[KONTROL: `education\_life\_expectancy\_gap.csv` dosyasından sonuçları ekle.]



\### 8. Sağlıklı yaşam yılları

Sağlıklı yaşam yılları, günlük faaliyetleri sınırlayan bir sağlık sorunu olmadan yaşanması beklenen yıl sayısıdır.



Bu sayı sağlık ve yaşam kalitesi hakkında bilgi ekler. Beklenen yaşam süresi tek başına insanların kaç yılı iyi sağlıkla yaşadığını göstermez.



\[KONTROL: `healthy\_life\_years.csv` dosyasından sonuçları ekle.]



\## Ana Şekiller



\[KONTROL: Tüm görsel adları `outputs/figures` içindeki dosyalarla, büyük/küçük harf dahil, aynı olmalı.]



!\[Cinsiyete göre ölüm olasılıkları](outputs/figures/qx\_gender.png)

!\[Ölüm olasılıkları, toplam](outputs/figures/qx\_total.png)

!\[Yaşa göre beklenen yaşam süresi](outputs/figures/life\_expectancy\_by\_age.png)

!\[Yıllık ölümler](outputs/figures/annual\_deaths.png)

!\[Yıllık ölüm değişimleri](outputs/figures/annual\_death\_changes.png)

!\[TRH-2010 ve TÜİK beklenen yaşam süresi](outputs/figures/trh\_tuik\_ex\_comparison.png)

!\[TRH-2010 ve TÜİK ölüm olasılıkları](outputs/figures/trh\_tuik\_qx\_comparison.png)

!\[Annüite değerleri](outputs/figures/annuity\_pricing.png)

!\[Hayat sigortası net tek primleri](outputs/figures/life\_insurance\_net\_single\_premiums.png)

!\[Eğitime göre beklenen yaşam süresi](outputs/figures/education\_life\_expectancy.png)

!\[Sağlıklı yaşam yılları](outputs/figures/healthy\_life\_years.png)



\## Sınırlılıklar



\- İki TÜİK tablosu, üst üste binen üç yıllık dönemleri kapsıyor.

\- TÜİK 2023–2025 hayat tablosunu da yayımladı. Bu proje onu kullanmıyor.

\- TRH-2010 karşılaştırması tarihsel. Dönemler ve yöntemler farklı olabilir.

\- TÜİK ölüm olasılıklarını yuvarlıyor. Bu, hesaplarda küçük farklara neden olabilir.

\- Annüite modeli ödemeleri 100 yaşında durduruyor.

\- Sigorta modeli masrafları, kârı ve vergileri içermiyor.

\- Hayat tabloları genel nüfusu anlatıyor. Sigortalı kişileri doğrudan anlatmıyor.

\- Sonuçlar kullanılan veriye ve varsayımlara bağlı.

\- Bu bir akademik projedir. Ticari bir sigorta fiyatlama sistemi değildir.



\## Neler Öğrendim



Bu proje bana şu konularda pratik deneyim kazandırdı:

\- gerçek nüfus verilerini aktarmak ve temizlemek

\- hayat tablolarıyla çalışmak

\- ölüm olasılıklarını yaş ve cinsiyete göre karşılaştırmak

\- beklenen yaşam süresini hesaplamak ve açıklamak

\- ölümlülük verisini annüite ve hayat sigortası hesaplarında kullanmak

\- R ile tablo ve grafik hazırlamak

\- sonuçları kontrol etmek ve tam bir analiz projesini düzenlemek



Sonuçlar, nüfus verilerinin aktüeryal hesaplarda nasıl kullanıldığını anlamama yardımcı oldu.



\## Gelecekte Yapılabilecek Geliştirmeler



\- 2023–2025 TÜİK hayat tablosunu eklemek.

\- Daha uzun dönemli ölümlülük eğilimlerini incelemek.

\- Daha fazla faiz oranı denemek.

\- Farklı ölümlülük modellerini karşılaştırmak.

\- Daha fazla fiyatlama senaryosu eklemek.



\## Depo Yapısı



Turkiye-hayat-tablolari-aktuerya/

├── R/ (R betikleri 01–10)

├── data/ (ham ve işlenmiş)

├── outputs/ (şekiller ve tablolar)

├── docs/

├── excel/

├── .gitignore

├── README.md

└── README.tr.md



Akademik Proje – Aktüerya Bilimleri

\# Mortality Change in Türkiye: Life Tables, Annuities and Life Insurance Pricing



\*\*Academic Project – Actuarial Sciences\*\*



\## 1. Project Overview



This project examines mortality changes in Türkiye using official life table data. It also explores how mortality assumptions affect actuarial calculations, especially annuity and life insurance pricing.



Mortality rates describe the probability of death at different ages. These probabilities are important in actuarial science because life insurance and annuity products depend on how long people are expected to live.



The project uses R for data processing, statistical analysis, actuarial calculations and visualisation.



\## 2. Research Questions



The main questions of this project are:



\- How have mortality probabilities changed between the 2021–2023 and 2022–2024 periods?

\- Are there differences between male and female mortality patterns?

\- How has life expectancy at birth changed?

\- How do recent TÜİK life tables compare with the TRH-2010 life table?

\- How do mortality assumptions affect annuity and life insurance premiums?

\- How does life expectancy differ by education level?

\- How many years do people expect to live without health problems that limit daily activities?



\## 3. Data Sources



The project uses the following data:



| Data | Period | Purpose |

|---|---|---|

| TÜİK single-age life tables | 2021–2023 | Mortality analysis |

| TÜİK single-age life tables | 2022–2024 | Mortality and pricing calculations |

| TRH-2010 life table | Historical reference | Comparison |

| Annual death statistics | 2009–2025 | Changes in annual deaths |

| Life expectancy by education level | 2022–2024 | Education analysis



