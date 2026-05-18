import pandas as pd

# Run this script from the project root:
# python scripts/initiative_dashboard_analysis.py

df = pd.read_csv("data/academic_initiatives_kpi_tracker.csv")

summary = (
    df.groupby("initiative_name")
      .agg(
          avg_actual_kpi=("actual_kpi", "mean"),
          avg_target_kpi=("target_kpi", "mean"),
          avg_variance=("kpi_variance", "mean"),
          total_participants=("participants", "sum"),
          avg_budget_utilization=("budget_utilization_pct", "mean")
      )
      .round(2)
      .reset_index()
)

summary["leadership_priority"] = summary["avg_variance"].apply(
    lambda x: "Immediate Review" if x < -5 else ("Monitor" if x < 2 else "Scale / Continue")
)

summary.to_csv("data/initiative_summary.csv", index=False)

print("\nExecutive Academic Initiatives Insights Dashboard")
print("=" * 58)
print(summary.sort_values("avg_variance"))

print("\nMonthly status distribution:")
print(df["status"].value_counts())
