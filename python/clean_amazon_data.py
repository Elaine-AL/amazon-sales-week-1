from inspect_dataset import df

#clean the column names
df.columns = (df.columns
 .str.strip()
 .str.lower()
 .str.replace(" ", "_", regex=False)
)

#remove all characters in the two numeric columns 
for col in ["discounted_price", "actual_price"]:
 df[col] = (
 df[col]
 .astype(str)
 .str.replace(r"[^0-9.]", "", regex=True)
 )
 df[col] = pd.to_numeric(df[col], errors="coerce")
 df[["discounted_price", "actual_price"]].head()

 #clean the percentage column by removing the % sign and converting to numeric
df["discount_percentage"] = (
 df["discount_percentage"]
 .astype(str)
 .str.replace("%", "", regex=False)
)
df["discount_percentage"] = pd.to_numeric(df["discount_percentage"], errors="coerce")
df["discount_percentage"].head()

#clean the rating and rating_count columns by converting to numeric and removing commas
df["rating"] = pd.to_numeric(df["rating"], errors="coerce")
df["rating_count"] = (
 df["rating_count"]
 .astype(str)
 .str.replace(",", "", regex=False)
)
df["rating_count"] = pd.to_numeric(df["rating_count"], errors="coerce")

df[["rating", "rating_count"]].head()

#create a new column for discount amount and main category
df["discount_amount"] = df["actual_price"] - df["discounted_price"]
df["main_category"] = df["category"].astype(str).str.split("|").str[0]

df[["discount_amount", "main_category"]].head()

#save the cleaned DataFrame to a CSV file
df.to_csv(clean_path, index=False)
print("Cleaned file saved to", clean_path)