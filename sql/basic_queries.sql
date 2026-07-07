USE amazon;
GO

-- How many rows  and unique products are in the table?
select
 COUNT(*) AS total_rows,
 COUNT(DISTINCT product_id) AS unique_products
FROM dbo.amazon_products;
-- There are 1465 rows and 1351 unique products meaning there are duplicates in these records

--How many products exist in each main category?
SELECT
 main_category,
 COUNT(*) AS product_count
FROM amazon_products
GROUP BY main_category
ORDER BY product_count DESC;

-- What is the average actual price, discounted price, and discount percentage?
SELECT
 ROUND(AVG(actual_price), 2) AS avg_actual_price,
 ROUND(AVG(discounted_price), 2) AS avg_discounted_price,
 ROUND(AVG(discount_percentage), 2) AS avg_discount_percentage
FROM amazon_products;
-- Average actual price is 5,445. average discounted price is 3,125. average discount percentage is 47%

-- Which 10 products have the highest rating_count?
SELECT TOP 10
 product_name,
 main_category,
 ROUND(rating, 2) AS rating,
 rating_count
FROM amazon_products
WHERE rating_count IS NOT NULL
ORDER BY rating_count DESC;

-- Which 10 products have the highest discount percentage?
SELECT top 10
 product_name,
 actual_price,
 discounted_price,
 discount_amount,
 discount_percentage
FROM amazon_products
WHERE discount_amount IS NOT NULL
ORDER BY discount_percentage DESC;

-- Which 10 products have the highest discount amount?
SELECT top 10
 product_name,
 actual_price,
 discounted_price,
 discount_amount,
 discount_percentage
FROM amazon_products
WHERE discount_amount IS NOT NULL
ORDER BY discount_amount DESC;

-- What is the average rating and average discount percentage by main category?
SELECT
 main_category,
 COUNT(*) AS total_products,
 ROUND(AVG(rating), 2) AS avg_rating,
 ROUND(AVG(discount_percentage), 2) AS avg_discount_percentage,
 SUM(rating_count) AS total_rating_count
FROM amazon_products
GROUP BY main_category
ORDER BY total_products DESC;

-- Are there products with missing actual price, discounted price, rating, or rating_count?
SELECT
    SUM(CASE WHEN product_name IS NULL OR LTRIM(RTRIM(product_name)) = '' THEN 1 ELSE 0 END) AS product_name_missing,
    SUM(CASE WHEN category IS NULL OR LTRIM(RTRIM(category)) = '' THEN 1 ELSE 0 END) AS category_missing,
    SUM(CASE WHEN discounted_price IS NULL THEN 1 ELSE 0 END) AS discounted_price_missing,
    SUM(CASE WHEN actual_price IS NULL THEN 1 ELSE 0 END) AS actual_price_missing,
    SUM(CASE WHEN discount_amount IS NULL THEN 1 ELSE 0 END) AS discount_amount_missing,
    SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS rating_missing,
    SUM(CASE WHEN rating_count IS NULL THEN 1 ELSE 0 END) AS rating_count_missing,
    SUM(CASE WHEN about_product IS NULL OR LTRIM(RTRIM(about_product)) = '' THEN 1 ELSE 0 END) AS about_product_missing,
    SUM(CASE WHEN review_title IS NULL OR LTRIM(RTRIM(review_title)) = '' THEN 1 ELSE 0 END) AS review_title_missing,
    SUM(CASE WHEN review_content IS NULL OR LTRIM(RTRIM(review_content)) = '' THEN 1 ELSE 0 END) AS review_content_missing
FROM amazon_products;

-- None of the products is missing the actual price or a discounted price, but one product is missing a rating and two products dont have rating count

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'amazon_products'
ORDER BY ORDINAL_POSITION;

-- Show duplicated products
SELECT *
FROM amazon_products
WHERE product_name IN (
    SELECT product_name
    FROM amazon_products
    GROUP BY product_name
    HAVING COUNT(*) > 1
)
ORDER BY product_name;