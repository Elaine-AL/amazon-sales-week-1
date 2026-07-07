import pandas as pd 
file_path = "data/raw/amazon.csv" 
df = pd.read_csv(file_path) 
clean_path = "data/processed/amazon_cleaned.csv"
df.head()
print("Rows and columns:", df.shape) 
print("Column names:", df.columns.tolist())
print(df.info())

print("Missing values by column:", df.isnull().sum())
print("Duplicate rows:", df.duplicated().sum())
print("Unique products:", df["product_id"].nunique())
print("Unique categories:", df["category"].nunique())

