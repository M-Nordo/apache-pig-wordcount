-- 1. Veri Yükleme: Ham metin satır bazlı yüklenir.
input_data = LOAD '/input/data.txt' AS (line:chararray);

-- 2. Tokenization: Satırlar kelimelere parçalanır (Map aşaması).
words = FOREACH input_data GENERATE FLATTEN(TOKENIZE(line)) AS word;

-- 3. Gruplama: Aynı kelimeler bir araya toplanır (Shuffle aşaması).
grouped_words = GROUP words BY word;

-- 4. Sayım: Her gruptaki kelime sayısı hesaplanır (Reduce aşaması).
word_counts = FOREACH grouped_words GENERATE group, COUNT(words);

-- 5. Depolama: Sonuçlar output dizinine yazılır.
STORE word_counts INTO '/output/results';