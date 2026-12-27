## Veri Kaynakları

### 1. Ana veri kaynağı

- **Kurum:** Türkiye İstatistik Kurumu (TÜİK)
- **Veri seti:** Cinsiyete göre Türkiye tek yaş hayat tablosu
- **Dönemler:** 2021–2023 ve 2022–2024 (birbiriyle örtüşen üç yıllık dönemler)
- **Yaş aralığı:** 0 – 100+
- **Gruplar:** Toplam, Erkek, Kadın
- **Değişkenler:**
  - m(x,n): x ile x+n yaşları arasındaki yaşam tablosu ölüm hızı
  - q(x,n): x yaşının başında hayatta olanların x+n yaşına kadar ölme olasılığı
  - l(x): x yaşının başında hayatta kalanların sayısı
  - e(x): x yaşından sonra yaşanması beklenen süre
- **Kaynak:** [TÜİK Veri Portalı](https://veriportali.tuik.gov.tr/api/tr/data/table/74feb0a6-86cc-468c-9df1-7fadb37f7ce7/download?ts=1798108536373)
- **Erişim tarihi:** 27 Aralık 2026
- **Orijinal dosya:** `data/raw/Cinsiyete göre Türkiye tek yaş hayat tablosu (1).xls`

### 2. Verinin kullanımı

TÜİK hayat tabloları; ölümlülük analizi, uzun yaşam riski değerlendirmesi, anüite değerlemesi ve hayat sigortası fiyatlaması için ana veri kaynağıdır. İndirilen orijinal dosya `data/raw/` klasöründe değiştirilmeden saklanır. Veri işleme ve analiz çalışmaları ayrıca yürütülür.

Notlar:
- İki dönem iki yıl örtüşür. Bu yüzden bağımsız gözlemler olarak değerlendirilmemelidir.
- 100+ açık uçlu yaş grubunda q(x,n) değeri, tablonun yapısı gereği 1'dir.

### 3. Ek referans

TRH-2010 ölüm tablosu, karşılaştırmalı aktüeryal analiz için tarihsel referans olarak kullanılacaktır. TÜİK gözlem dönemlerinin doğrudan yerine geçen bir veri olarak ele alınmayacaktır. Kaynak: [kaynak ve dosya yolunu ekleyin].
## Data Sources

### 1. Main data source

- **Institution:** Turkish Statistical Institute (TÜİK)
- **Dataset:** Single-age life tables for Türkiye, by sex
- **Periods:** 2021–2023 and 2022–2024 (the two periods share two years)
- **Ages:** 0 to 100+
- **Groups:** Total, Male, Female
- **Variables:**
  - m(x,n): death rate between age x and age x+n
  - q(x,n): chance of dying between age x and age x+n
  - l(x): number of people still alive at age x
  - e(x): number of years a person at age x is expected to live
- **Source:** [TÜİK Data Portal](https://veriportali.tuik.gov.tr/api/tr/data/table/74feb0a6-86cc-468c-9df1-7fadb37f7ce7/download?ts=1798108536373)
- **Download date:** 27 December 2026
- **Original file:** `data/raw/Cinsiyete göre Türkiye tek yaş hayat tablosu (1).xls`

### 2. How the data is used

The TÜİK life tables are the main data source for this project. They are used for:
- mortality analysis
- longevity risk
- annuity valuation
- life insurance pricing

The original file is kept in `data/raw/` and is not changed. Data cleaning and analysis are done in separate steps.

Notes:
- The two periods share two years, so they are not independent.
- For the age group 100+, q(x,n) is always 1. This is how the table is built.

### 3. Extra reference

The TRH-2010 mortality table is used as a historical reference to compare with the TÜİK tables. It is not a replacement for the TÜİK periods. Source: [add source and file path].
