from clean_amazon_data import df

#lets do some basic analysis on the cleaned dataset
print("Total rows in the dataset:", len(df))
print("Unique products:", df["product_id"].nunique())
print("Unique main categories:", df["main_category"].nunique())
print("The average actual price:", round(df["actual_price"].mean(), 2))
print("The average discounted price:", round(df["discounted_price"].mean(), 2))
print("The average discount percentage:", df["discount_percentage"].mean())
print("The 10 products with highest rating count:", df[["product_name", "rating_count"]].nlargest(10, "rating_count"))
print("The 10 products with highest rating:", df[["product_name", "rating"]].nlargest(10, "rating"))
print("The main category with most products:", df["main_category"].value_counts().nlargest(10))
print("The main category with highest discount amount:", df.groupby("main_category")["discount_amount"].sum().nlargest(10))


#show the summary of the main categories with total products, average rating, average discount percentage, and total rating count
category_summary = (
 df.groupby("main_category")
 .agg(
 total_products=("product_id", "nunique"),
 avg_rating=("rating", "mean"),
 avg_discount=("discount_percentage", "mean"),
 total_rating_count=("rating_count", "sum")
 )
 .sort_values("total_products", ascending=False)
)
print(category_summary.head(10))