CREATE TABLE amazon_products_stage (
 product_id NVARCHAR(50),
 product_name NVARCHAR(MAX),
 category NVARCHAR(MAX),
 discounted_price NUMERIC,
 actual_price NUMERIC,
 discount_percentage NUMERIC,
 rating INT,
 rating_count INT,
 about_product NVARCHAR(MAX),
 user_id NVARCHAR(100),
 user_name NVARCHAR(MAX),
 review_id NVARCHAR(100),
 review_title NVARCHAR(MAX),
 review_content NVARCHAR(MAX),
 img_link NVARCHAR(MAX),
 product_link NVARCHAR(MAX),
 discount_amount NUMERIC,
 main_category NVARCHAR(100)
);

BULK INSERT amazon_products_stage
FROM 'D:\DataEngProgram\data\processed\amazon_cleaned.csv'
WITH (
    FIRSTROW = 2,              -- skips header row
    FIELDTERMINATOR = ',',     -- comma separated
    ROWTERMINATOR = '\n',      -- new line
    TABLOCK
);

select * from amazon_products_stage;