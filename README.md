# Spotify Podcast Plus Video – A/B Experiment Analysis

## Overview
An end-to-end data analytics project evaluating whether video previews in Spotify's podcast discovery feed improve user engagement.

**Experiment period:** March 3–16, 2025 (14 days)

**Dataset:** 2,000 users

## Objectives
- Measure podcast engagement and discovery interactions.
- Validate experiment randomisation.
- Compare Control and Treatment groups.
- Evaluate music listening and app stability.
- Develop a data-driven product recommendation.

## Technology Stack
- Python, Pandas, NumPy
- SciPy, Statsmodels
- SQL, SQLite
- Matplotlib, Seaborn
- Jupyter Notebook

## Project Workflow
1. Data auditing and cleaning
2. Randomisation validation and demographic balance
3. User-level KPI analysis
4. A/B hypothesis testing
5. Holm multiple-testing correction
6. Region-adjusted regression
7. Missing-data sensitivity analysis
8. App stability guardrail testing
9. SQL analysis and visualisation

## Key Findings
- Podcast listening increased by approximately 15.06 minutes per user.
- Podcast active days increased significantly.
- Discovery feed clicks increased in Treatment.
- Music listening showed no significant difference.
- Crash incidence increased from 19.41% to 23.25%.
- Region-adjusted analysis confirmed a positive podcast listening effect.

## Business Recommendation
**ITERATE**

Video previews show promising engagement improvements, but the increased crash incidence is a significant stability concern. Investigate and resolve the issue before wider rollout.

## Project Structure
- `data/` – Raw and cleaned datasets
- `notebooks/` – Python analysis notebooks
- `sql/` – SQL database and queries
- `reports/` – Executive summary and analysis reports
- `visuals/` – Experiment charts
- `requirements.txt` – Python dependencies

## Limitations
- Premium cancellation impact could not be evaluated because billing data was unavailable.
- Regional imbalance was detected and addressed through adjusted regression.
- Missing podcast observations were assessed through sensitivity analysis.

## Author
Sayli Gaikwad

B.Sc. Computer Science