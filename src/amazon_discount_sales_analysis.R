amazon = read.csv("data/amazon.csv")

discount = as.numeric(gsub("%","", amazon$discount_percentage))

rating = as.numeric(gsub("[^0-9.]", "", amazon$rating))
rating_count = as.numeric(gsub(",","", amazon$rating_count))

low_discount = rating[discount <= 10]
high_discount = rating[discount >= 30]

mean_low = mean(low_discount, na.rm=TRUE)
mean_high = mean(high_discount, na.rm=TRUE)

mean_difference = mean_high - mean_low

breaks = seq(0, 100, by = 10)
labels = paste(breaks[-length(breaks)], breaks[-1], sep = "-")
bucket = cut(discount, breaks = breaks, include.lowest = TRUE)

par(mar = c(8,6,4,2) + 0.1)
par(las = 1)

png("images/discount_vs_ratingquality.png", width=1100, height=900)
par(mar = c(8,6,4,2) + 0.1)
par(las = 1)
bp = boxplot(rating ~ bucket,
             xlab="Discount Buckets (%)",
             ylab="Rating (1 to 5 Scale)",
             main="Discount vs Rating"
)
dev.off()

counts = table(bucket)

png("images/table_of_count_per_buckets.png", width = 1100, height = 900)

plot.new()
title("Count of Products per Discount Bucket")
text(0, 1, paste(capture.output(counts), collapse = "\n"),
     adj = c(0, 1), cex = 1.2)

dev.off()

log_rating_count = log1p(rating_count)   # log(1 + count) to reduce skew

png("images/discount_vs_ratingcount_boxplot.png", width = 1100, height = 900)
par(mar = c(8, 6, 4, 2) + 0.1)
par(las = 1)

boxplot(log_rating_count ~ bucket,
        xlab = "Discount Buckets (%)",
        ylab = "Number of Ratings (log scale)",
        main = "Discount vs Number of Ratings (log scale)")

box()
dev.off()






