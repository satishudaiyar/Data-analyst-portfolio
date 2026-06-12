# =============================================================================
# Retail Sales - Exploratory Data Analysis (EDA)
# Author  : Satish Udaiyar
# Tools   : Python, Pandas, NumPy, Matplotlib, Seaborn
# Dataset : retail_store_sales.csv (12,575 rows x 11 columns)
# GitHub  : https://github.com/satishudaiyar/Data-analyst-portfolio
# =============================================================================

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

# =============================================================================
# STEP 1 - LOAD DATA
# =============================================================================

df = pd.read_csv("retail_store_sales.csv")

print("Dataset loaded successfully.")
print("Shape:", df.shape)          # (12575, 11)
print("\nFirst 5 rows:")
print(df.head())

# =============================================================================
# STEP 2 - BASIC EXPLORATION
# =============================================================================

print("\n--- Dataset Info ---")
df.info()

print("\n--- Statistical Summary ---")
print(df.describe())

print("\n--- Column Names ---")
print(df.columns.tolist())

# =============================================================================
# STEP 3 - CHECK NULL VALUES
# =============================================================================

print("\n--- Null Values per Column ---")
print(df.isnull().sum())

# =============================================================================
# STEP 4 - CHECK DUPLICATE ROWS
# =============================================================================

print("\n--- Duplicate Rows ---")
print("Total duplicates:", df.duplicated().sum())   # Output: 0

# =============================================================================
# STEP 5 - HANDLE NULL VALUES
# =============================================================================

# Fill categorical null values with 'unknown'
df["Item"].fillna("Item_unknown", inplace=True)
df["Discount Applied"].fillna("unknown", inplace=True)

# Fill numeric null values with median (using loop to avoid repetition)
for col in ["Quantity", "Total Spent", "Price Per Unit"]:
    df[col].fillna(df[col].median(), inplace=True)

print("\nNull values after cleaning:")
print(df.isnull().sum())

# =============================================================================
# STEP 6 - FIX DATA TYPES
# =============================================================================

# Convert date column from object to datetime
df["Date"] = pd.to_datetime(df["Date"])

# Ensure numeric columns are correct type
for col in ["Quantity", "Total Spent", "Price Per Unit"]:
    df[col] = pd.to_numeric(df[col], errors="coerce")

print("\nData types after fixing:")
print(df.dtypes)

# =============================================================================
# STEP 7 - DATA INTEGRITY CHECK
# =============================================================================

# Recalculate Total Spent to verify = Quantity x Price Per Unit
df["Calculated Total"] = df["Quantity"] * df["Price Per Unit"]
df["Total Check"] = df["Total Spent"].round(2) == df["Calculated Total"].round(2)

print("\nTotal Spent integrity check (True = correct):")
print(df["Total Check"].value_counts())

# Drop helper columns
df.drop(columns=["Calculated Total", "Total Check"], inplace=True)

# =============================================================================
# STEP 8 - EXTRACT DATE FEATURES
# =============================================================================

df["Month"] = df["Date"].dt.month
df["Month Name"] = df["Date"].dt.strftime("%b")
df["Year"] = df["Date"].dt.year

# =============================================================================
# STEP 9 - VISUALIZATIONS
# =============================================================================

sns.set_theme(style="whitegrid")

# --- Chart 1: Revenue Distribution ---
plt.figure(figsize=(8, 5))
sns.histplot(df["Total Spent"], bins=40, kde=True, color="steelblue")
plt.title("Revenue Distribution")
plt.xlabel("Total Spent")
plt.ylabel("Frequency")
plt.tight_layout()
plt.savefig("chart1_revenue_distribution.png")
plt.show()
print("Chart 1 saved.")

# --- Chart 2: Revenue by Category ---
category_sales = df.groupby("Category")["Total Spent"].sum().sort_values(ascending=False)

plt.figure(figsize=(9, 5))
sns.barplot(x=category_sales.index, y=category_sales.values, palette="Blues_d")
plt.title("Total Revenue by Category")
plt.xlabel("Category")
plt.ylabel("Total Revenue")
plt.xticks(rotation=30)
plt.tight_layout()
plt.savefig("chart2_revenue_by_category.png")
plt.show()
print("Chart 2 saved.")

# --- Chart 3: Monthly Revenue Trend ---
monthly_sales = df.groupby("Month")["Total Spent"].sum()

plt.figure(figsize=(10, 5))
sns.lineplot(x=monthly_sales.index, y=monthly_sales.values, marker="o", color="steelblue")
plt.title("Monthly Revenue Trend")
plt.xlabel("Month")
plt.ylabel("Total Revenue")
plt.xticks(range(1, 13))
plt.tight_layout()
plt.savefig("chart3_monthly_trend.png")
plt.show()
print("Chart 3 saved.")

# =============================================================================
# STEP 10 - EXPORT CLEANED DATA
# =============================================================================

df.to_csv("retail_data_cleaned.csv", index=False)
print("\nCleaned dataset exported to retail_data_cleaned.csv")

print("\nEDA Complete.")
