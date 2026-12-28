# Türkiye'de Ölümlülük Değişimi: Hayat Tabloları, Annüiteler ve Hayat Sigortası Fiyatlaması

**Akademik Proje – Aktüerya Bilimleri**

## 1. Proje Hakkında

Bu proje, Türkiye'deki ölümlülük değişimini resmî hayat tablosu verileri üzerinden incelemektedir. Ayrıca ölümlülük varsayımlarının aktüeryal hesaplamalar üzerindeki etkisi, özellikle annüite ve hayat sigortası fiyatlaması kapsamında ele alınmaktadır.

Ölümlülük olasılıkları, belirli bir yaşta kişinin ölüm olasılığını ifade eder. Bu olasılıklar aktüerya biliminde önemlidir; çünkü hayat sigortası ve annüite ürünlerinin maliyeti, kişilerin ne kadar süre yaşayacağına ilişkin varsayımlara bağlıdır.

Veri düzenleme, istatistiksel analiz, aktüeryal hesaplamalar ve görselleştirmeler R kullanılarak gerçekleştirilmiştir.

## 2. Araştırma Soruları

Projenin temel araştırma soruları şunlardır:

- 2021–2023 ve 2022–2024 dönemleri arasında yaşa özel ölüm olasılıkları nasıl değişmiştir?
- Kadın ve erkeklerin ölümlülük örüntüleri arasında farklılık var mıdır?
- Doğuşta beklenen yaşam süresi nasıl değişmiştir?
- Güncel TÜİK hayat tabloları, TRH-2010 hayat tablosuyla nasıl karşılaştırılabilir?
- Ölümlülük varsayımları annüite ve hayat sigortası primlerini nasıl etkilemektedir?
- Eğitim düzeyine göre beklenen yaşam süresi nasıl farklılaşmaktadır?
- Günlük yaşamı kısıtlayan sağlık sorunları olmadan geçirilmesi beklenen yaşam süresi ne kadardır?

## 3. Veri Kaynakları

Projede aşağıdaki veriler kullanılmıştır:

| Veri | Dönem | Kullanım Amacı |
|---|---|---|
| TÜİK tek yaş hayat tabloları | 2021–2023 | Ölümlülük analizi |
| TÜİK tek yaş hayat tabloları | 2022–2024 | Ölümlülük ve fiyatlama hesaplamaları |
| TRH-2010 hayat tablosu | Tarihsel referans | Karşılaştırma |
| Yıllık ölüm istatistikleri | 2009–2025 | Yıllık ölüm sayılarındaki değişim |
| Eğitim düzeyine göre yaşam süresi | 2022–2024 | Eğitim analizi |
| Sağlıklı yaşam süresi | 2022–2024 | Sağlıklı yaşam süresi analizi |

Hayat tabloları toplam nüfus, kadın ve erkek ayrımını içermektedir. Tablolarda 0–99 yaş aralığı ile 100 ve üzeri açık yaş grubu yer almaktadır. Hesaplamalarda 100.000 başlangıç nüfusu (radix) kullanılmıştır.

## 4. Yöntem

Analizler R programlama dili kullanılarak gerçekleştirilmiştir. Çalışma aşağıdaki aşamalardan oluşmaktadır:

1. Ham verilerin içe aktarılması ve düzenlenmesi.
2. Veri temizleme ve veri kontrollerinin yapılması.
3. Yaşa özel ölüm olasılıklarının hesaplanması ve karşılaştırılması.
4. Doğuşta ve farklı yaşlardaki beklenen yaşam süresinin incelenmesi.
5. Güncel TÜİK sonuçlarının tarihsel TRH-2010 tablosuyla karşılaştırılması.
6. Yıllık ölüm istatistiklerinin analiz edilmesi.
7. Farklı varsayımlar altında annüite fiyatlaması yapılması.
8. Vadeli hayat sigortası için net tek prim hesaplanması.
9. Eğitim düzeyine göre yaşam süresinin incelenmesi.
10. Sağlıklı yaşam süresinin analiz edilmesi.
11. Aktüeryal hesaplama sonuçlarının kontrol edilmesi ve karşılaştırılması.

## 5. Temel Bulgular

### 5.1. Beklenen Yaşam Süresi

TÜİK hayat tablolarına göre iki dönem arasında doğuşta beklenen yaşam süresi artmıştır.

| Nüfus | 2021–2023 | 2022–2024 |
|---|---:|---:|
| Toplam | 77,3 | 78,1 |
| Erkek | 74,7 | 75,5 |
| Kadın | 80,0 | 80,7 |

Her iki cinsiyet grubunda da beklenen yaşam süresi artmıştır. Kadınların beklenen yaşam süresi her iki dönemde de erkeklerden daha yüksektir.

![Yaşa göre beklenen yaşam süresi](outputs/figures/life_expectancy_by_age.png)

### 5.2. Ölüm Olasılıkları

Ölüm olasılıkları yaş ve cinsiyet ayrımında incelenmiştir. Analiz, ölüm olasılıklarının yaş gruplarına ve iki dönem arasındaki değişimine odaklanmaktadır.

![Cinsiyete göre ölüm olasılıkları](outputs/figures/qx_gender.png)

![Toplam ölüm olasılıkları](outputs/figures/qx_total.png)

### 5.3. TRH-2010 ile Karşılaştırma

2022–2024 TÜİK hayat tablosu, tarihsel referans olarak TRH-2010 hayat tablosuyla karşılaştırılmıştır.

| Nüfus | TÜİK 2022–2024 | TRH-2010 |
|---|---:|---:|
| Kadın | 80,7 | 78,0 |
| Erkek | 75,5 | 71,9 |

Güncel TÜİK hayat tablosundaki beklenen yaşam süresi değerleri her iki cinsiyet için de daha yüksektir. Ancak tablolar farklı dönemleri kapsamakta ve farklı varsayımlar içerebilmektedir. Bu nedenle karşılaştırma, hangi tablonun doğru olduğunu test etmek amacıyla değil, tarihsel değişimi incelemek amacıyla sunulmuştur.

![Beklenen yaşam süresi karşılaştırması](outputs/figures/trh_tuik_ex_comparison.png)

![Ölüm olasılığı karşılaştırması](outputs/figures/trh_tuik_qx_comparison.png)

### 5.4. Yıllık Ölüm İstatistikleri

2009–2025 dönemindeki yıllık ölüm istatistikleri, zaman içerisindeki değişimi incelemek amacıyla analiz edilmiştir.

Ölüm sayıları nüfus büyüklüğünden ve yaş yapısından etkilenmektedir. Bu nedenle yıllık ölüm sayıları, yaşa özel ölüm olasılıklarıyla aynı şekilde yorumlanmamalıdır.

![Yıllık ölüm sayıları](outputs/figures/annual_deaths.png)

![Yıllık ölüm sayılarındaki değişim](outputs/figures/annual_death_changes.png)

### 5.5. Annüite Fiyatlaması

Annüite hesaplamaları 2022–2024 dönemine ait ölümlülük tablosu kullanılarak gerçekleştirilmiştir.

Giriş yaşı, cinsiyet ve faiz oranına göre 24 farklı senaryo incelenmiştir. Ödemelerin, kişinin hayatta olması koşuluyla, her yılın sonunda yapıldığı varsayılmıştır.

Hesaplamalar 100 yaşında sona ermektedir. Bu nedenle sonuçlar, 100 yaş sonrasındaki ödemeleri kapsamamaktadır.

![Annüite fiyatlaması](outputs/figures/annuity_pricing.png)

### 5.6. Hayat Sigortası Fiyatlaması

Farklı varsayımlar altında vadeli hayat sigortası için net tek prim hesaplamaları yapılmıştır.

Prim sözleşmenin başlangıcında bir defada ödenmektedir. Sigorta, teminat süresi sona ermeden önce ölüm gerçekleşmesi durumunda ödeme yapılmasını kapsamaktadır. Teminatın 100 yaşında sona erdiği varsayılmıştır.

Hesaplamalara giderler, kâr marjı ve vergiler dâhil edilmemiştir.

![Hayat sigortası net tek primleri](outputs/figures/life_insurance_net_single_premiums.png)

### 5.7. Eğitim Düzeyi ve Beklenen Yaşam Süresi

2022–2024 dönemi için beklenen yaşam süresi eğitim düzeyi, yaş ve cinsiyet ayrımında incelenmiştir.

Bulgular, eğitim grupları arasındaki farklılıkları betimlemektedir. Ancak eğitim düzeyinin yaşam süresi farklılıklarına doğrudan neden olduğunu kanıtlamamaktadır.

![Eğitim düzeyi ve beklenen yaşam süresi](outputs/figures/education_life_expectancy.png)

### 5.8. Sağlıklı Yaşam Süresi

Proje kapsamında sağlıklı yaşam süresi de yaş grupları ve cinsiyet ayrımında incelenmiştir.

Bu gösterge, günlük yaşamı kısıtlayan sağlık sorunları olmadan geçirilmesi beklenen süreye odaklanmaktadır.

![Sağlıklı yaşam süresi](outputs/figures/healthy_life_years.png)

## 6. Aktüeryal Açıdan Önemi

Ölümlülük varsayımları, hayat sigortası ve emeklilik hesaplamalarında önemli bir yere sahiptir.

- Hayat sigortası fiyatlaması, teminat süresi içerisindeki ölüm olasılığına bağlıdır.
- Annüite fiyatlaması, hayatta kalma olasılığına ve beklenen ödeme süresine bağlıdır.
- Beklenen yaşam süresindeki değişimler, uzun vadeli sigorta ürünlerinin maliyetlerini ve finansal planlamayı etkileyebilir.

Bu proje, resmî ölümlülük verilerinin temel aktüeryal fiyatlama hesaplamalarında nasıl kullanılabileceğini göstermektedir.

## 7. Sınırlılıklar

- İki TÜİK hayat tablosu birbiriyle örtüşen üç yıllık dönemleri kapsamaktadır.
- TRH-2010 tarihsel bir referanstır ve dönem veya yöntem açısından farklılık gösterebilir.
- Yayımlanan ölüm olasılıklarının yuvarlanmış olması küçük hesaplama farklılıklarına neden olabilir.
- Annüite hesaplamaları 100 yaşında sona ermektedir.
- Hayat sigortası hesaplamalarına giderler, kâr marjları ve vergiler dâhil edilmemiştir.
- Genel nüfusa ait hayat tabloları, sigortalı nüfusun ölümlülük deneyimini doğrudan temsil etmeyebilir.
- Sonuçlar kullanılan veri ve varsayımlara bağlıdır.

Bu çalışma akademik amaçlıdır; ticari bir fiyatlama sistemi değildir.

## 8. Gelecek Çalışmalar

Gelecekteki çalışmalarda:

- Daha güncel hayat tabloları analize eklenebilir.
- Uzun dönemli ölümlülük eğilimleri incelenebilir.
- Farklı faiz oranları test edilebilir.
- Farklı ölümlülük modelleri karşılaştırılabilir.
- Annüite ve hayat sigortası senaryoları genişletilebilir.

## 9. Depo Yapısı

```text
Turkiye-hayat-tablolari-aktuerya/
├── R/
├── data/
├── docs/
├── excel/
├── outputs/
│   ├── figures/
│   └── tables/
├── .gitignore
├── README.md
└── README.tr.md
```

## 10. Kullanılan Araçlar

- R
- RStudio
- Excel
- Git
- GitHub

---

**Akademik Proje – Aktüerya Bilimleri**