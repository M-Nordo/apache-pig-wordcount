# Dockerized Apache Pig WordCount Project - Docker kullanarak Apache Pig ile Kelime Sayma Projesi
This project demonstrates a simple WordCount and grouping operation using **Apache Pig** running on a **Docker** environment.

Bu proje, **Docker** ortamında çalışan **Apache Pig** kullanarak basit bir Kelime Sayma (WordCount) ve gruplama işleminin nasıl yapıldığını göstermektedir.

## 🔧 Technologies Used / Kullanılan Teknolojiler
**Docker & Docker Compose:** For containerization.

**Apache Pig 0.17.0:** For big data processing.

**Java 8 (Amazon Corretto):** Runtime environment.

**Python:** For generating initial synthetic data.

## 📁 Project Structure / Proje Yapısı
```text
pig-wordcount/
├── Dockerfile          # Custom Pig environment (Amazon Corretto 8)
├── docker-compose.yml  # Container orchestration
├── data/
│   └── data.txt        # Generated raw data
├── scripts/
│   ├── generate_data.py # Data generation script (Python)
│   └── wordcount.pig    # Pig Latin script
└── output/
    └── results/        # Analysis results (part-r-00000)
```

## 🚀 How to Run / Nasıl Çalıştırılır?
**1. Generate Data / Veri Oluşturma**

First, generate the 100-line sample dataset using Python:

Öncelikle, Python kullanarak 100 satırlık örnek veri setini oluşturun:

```
python scripts/generate_data.py
```
**2. Build and Run Pig / Pig'i İnşa Et ve Çalıştır**

Run the Pig script inside a Docker container:

Pig scriptini bir Docker konteyneri içinde çalıştırın:

```
docker-compose up --build
```

## 🛠️ Pig Latin Script Analysis / Script Analizi
The following Pig Latin logic was used to process the data:

Veriyi işlemek için aşağıdaki Pig Latin mantığı kullanılmıştır:

```
-- Load the data from the volume / Veriyi yükle
input_data = LOAD '/input/data.txt' AS (line:chararray);

-- Tokenize lines into individual words / Satırları kelimelere parçala
words = FOREACH input_data GENERATE FLATTEN(TOKENIZE(line)) AS word;

-- Group by word / Kelimeye göre grupla
grouped_words = GROUP words BY word;

-- Count occurrences / Sayıları hesapla
word_counts = FOREACH grouped_words GENERATE group, COUNT(words);

-- Store results / Sonuçları kaydet
STORE word_counts INTO '/output/results';
```

## 📊 Results / Sonuçlar
After execution, the results can be found in output/results/part-r-00000.

İşlem tamamlandıktan sonra sonuçlar output/results/part-r-00000 dosyasında bulunabilir.

**Sample Output / Örnek Çıktı:**
```
date    100
apple   200
banana  100
cherry  100
```
