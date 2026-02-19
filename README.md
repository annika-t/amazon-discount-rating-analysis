# Analysis of Amazon Product: Discount vs Quality/Number of Rating

Dataset (Kaggle): https://www.kaggle.com/datasets/karkavelrajaj/amazon-sales-dataset

## About Project
- Using the dataset of Amazon Sales:
  - Comparing if there's any correlation between a product's discount and it's rating. Do higher discounted products have a better rating?
  - Comparing if there's any correlation between a product's discount and the number of ratings.

## Analysis/Findings
- Rating quality (From boxplot)
  - The median ratings stay roughly around 4 across discount buckets. 
  - Distributions overlap heavily meaning no strong relationship between discount and rating quality.
- Number of Ratings (From boxplot)
  - There is no relationship between discounts and rating counts either from the boxplot. 

Note:
- Extreme buckets like in the 90-100% discount contain far fewer products, so their summaries are less stable.
- For rating count graph, since the count is very skewed, making the graph hard to read (squished at the bottom), so it was changed to a log scale, so more about relative differences

## How to run
Open the RStudio project and run the R script in `src/`

## Output (All Images)
- Boxplot of rating quality distribution by discount bucket 
![Discount vs Rating](images/discount_vs_ratingquality.png)

- Boxplot of number of ratings by discount buckets
![Discount vs Number of Ratings](images/discount_vs_ratingcount_boxplot.png)

- Table of how many products are in each bucket
![Count of Products per Discount Bucket](images/table_of_count_per_buckets.png)

