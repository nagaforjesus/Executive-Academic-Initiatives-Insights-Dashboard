# Executive Academic Initiatives Insights Dashboard

## Overview
This project demonstrates an executive-level academic initiatives dashboard for tracking strategic programs, KPI performance, budget utilization, participation, and leadership-facing status summaries.

The repository is designed to show how a Lead Strategic Analyst can translate academic initiative data into executive insights for planning, accountability, and cross-departmental decision-making.

## Business Problem
Academic leadership needs a consolidated view of major initiatives to understand which programs are ahead, on track, or at risk. Without consistent KPI tracking, leadership may struggle to evaluate performance, budget alignment, and institutional impact.

## Key Capabilities
- Academic initiative KPI tracking
- Target-versus-actual performance analysis
- Budget utilization monitoring
- Executive status classification
- Leadership-ready summary reporting
- Cross-departmental strategic insights

## Repository Structure
```text
data/       synthetic initiative KPI tracker and summary output
dashboard/  dashboard-ready initiative visuals
docs/       executive summary document
scripts/    Python executive reporting workflow
sql/        KPI and initiative reporting queries
```

## How to Run
From the project root:

```bash
python scripts/initiative_dashboard_analysis.py
```

The script reads from:

```text
data/academic_initiatives_kpi_tracker.csv
```

and writes:

```text
data/initiative_summary.csv
```

## Tools Used
Python, Pandas, SQL, KPI reporting, executive dashboard design.

## Strategic Analyst Alignment
This project aligns with executive summaries, academic initiative tracking, senior leadership advising, performance metrics, strategic decision-making, and institution-wide visibility.
