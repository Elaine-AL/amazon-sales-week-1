## Observations
1. The dataset had duplicates; 1465 total records but 1351 unique products
2. All the 16 columns were stored as character datatype, yet there were numerical variables. This was because of presence of special character '|', space (""), commas, % symbols and currency symbols that was making python interpret the columns to be as strings.
3. Each row represents listing details of a product on amazon, including their names, category, their prices (discount and actual), percentage discount offered, rating and its rating count, information about the product, image and link to the product and also reviews of the product.

## Findings
- There are 9 main categories in the listings with actual price averaging 5,445 and average discount percentage at 47%
- The listings are mainly made up of electronics, home/kitchen products and computer accessories, and are also the most popular
- Despite electronics having the most rating count (most popular), computer accessories have a higher average rating because of the higher average discount percentages offered on their products.

## Limitations of the dataset
Although the analysis is on sales of amazon products, the dataset does not have transactional data, that is, confirmation of whether the product was sold or not. The dataset only contains information about the products' listing details. This makes it difficult to calculate the actual revenue generated from each product. We can only tell the popularity of the product based on rating counts and ratings.