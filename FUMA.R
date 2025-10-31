# مسیر فایل
file_path <- "D:/Dr.Vaez.experiment/excercise6/GCST90310294.tsv.gz"

# خواندن فقط 1 سطر اول برای دیدن نام ستون‌ها
data <- read.table(file_path, header = TRUE, sep = "\t", nrows = 1)

# نمایش نام ستون‌ها
colnames(data)
