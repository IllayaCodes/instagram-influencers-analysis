import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
from pathlib import Path

# Load the original dataset
data_file = Path(__file__).parent / "influencers_sql.csv"
df = pd.read_csv(data_file, encoding="utf-8-sig")

# Clean column names
df.columns = df.columns.str.strip()

# Convert required columns to numeric values
df["followers"] = pd.to_numeric(
    df["followers"].astype(str).str.replace(",", ""),
    errors="coerce"
)

df["eng_rate_60d_pct"] = pd.to_numeric(
    df["eng_rate_60d_pct"].astype(str).str.replace("%", ""),
    errors="coerce"
)

df["country"] = df["country"].fillna("Unknown").str.strip()

sns.set_theme(style="whitegrid")

# Chart 1: Average followers by country
country_data = (
    df[df["country"].str.lower() != "unknown"]
    .groupby("country")["followers"]
    .mean()
    .sort_values(ascending=True)
)

plt.figure(figsize=(12, 9))
sns.barplot(
    x=country_data.values,
    y=country_data.index
)
plt.title("Average Followers by Country", fontsize=16)
plt.xlabel("Average Followers")
plt.ylabel("Country")
plt.ticklabel_format(axis="x", style="plain")
plt.tight_layout()
plt.savefig("chart_avg_followers_by_country.png", dpi=300)
plt.show()

# Chart 2: Engagement rate vs followers
scatter_data = df.dropna(
    subset=["followers", "eng_rate_60d_pct"]
)

plt.figure(figsize=(10, 6))
sns.scatterplot(
    data=scatter_data,
    x="followers",
    y="eng_rate_60d_pct",
    s=70
)
plt.title("Engagement Rate vs Followers", fontsize=16)
plt.xlabel("Number of Followers")
plt.ylabel("Engagement Rate (%)")
plt.ticklabel_format(axis="x", style="plain")
plt.tight_layout()
plt.savefig("chart_engagement_vs_followers.png", dpi=300)
plt.show()

print("Both charts have been saved successfully!")