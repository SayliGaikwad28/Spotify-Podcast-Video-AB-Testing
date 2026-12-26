# Spotify Podcast Plus Video – Executive Summary

## 1. Project Overview
This analysis evaluates whether introducing video previews in Spotify's podcast discovery feed improves user engagement. The experiment compares 1,015 Control users and 985 Treatment users over a 14-day period (March 3–16, 2025).

## 2. Key Findings

### Podcast Engagement
- Treatment users listened to 159.93 podcast minutes compared with 144.88 minutes in Control.
- The estimated improvement was approximately 15.06 minutes per user.
- The result remained statistically significant after Holm correction (adjusted p = 0.0447).
- Podcast active days also increased significantly (adjusted p = 0.0359).

### Discovery Engagement
- Treatment users generated approximately 4.17 additional discovery feed clicks per user.
- The difference was statistically significant after secondary-metric correction.

### Music Listening
- Average music listening was nearly unchanged.
- No statistically significant difference was detected.

### App Stability
- Control crash incidence: 19.41%.
- Treatment crash incidence: 23.25%.
- Increase: 3.84 percentage points.
- One-sided p-value: 0.018.

The increase in crash incidence represents a significant stability concern.

## 3. Additional Statistical Validation
- Sample Ratio Mismatch test: p = 0.5023.
- Region distribution imbalance was detected (p = 0.0257).
- Region-adjusted regression estimated a positive treatment effect of 15.45 podcast minutes (p = 0.0139).
- Complete-case sensitivity analysis found a 15.47-minute difference (p = 0.015).
- Podcast missingness did not differ significantly between groups (p = 0.0804).

## 4. Limitations
- Premium cancellation impact could not be evaluated because billing data was unavailable.
- Region imbalance may affect interpretation and was addressed through adjusted regression.
- Missing podcast listening observations were retained and assessed through sensitivity analysis.
- The analysis does not establish the cause of the increased app crashes.

## 5. SQL Analysis

The cleaned datasets were loaded into a SQLite database containing three tables:

- `users` – Experiment group assignments and user demographics.
- `activity` – Daily listening activity, discovery clicks and app crashes.
- `user_level` – Aggregated user-level engagement metrics.

Six SQL analyses were performed to independently examine the experiment results:

1. Experiment group KPI comparison.
2. Podcast conversion analysis.
3. Discovery feed click analysis.
4. App crash incidence analysis.
5. Region-level engagement comparison.
6. Daily engagement trend analysis.

The SQL queries were executed successfully, and their results were exported as CSV files into `reports/sql_results/`. These analyses provide an additional validation layer for the findings presented in this report.
:::

### ITERATE

Video previews show promising improvements in podcast engagement and discovery interactions. However, the statistically significant increase in crash incidence means the feature should not be rolled out broadly yet.

Recommended actions:
1. Investigate the cause of increased app crashes.
2. Improve video-preview performance and app stability.
3. Run another controlled experiment after fixes.
4. Monitor podcast engagement, discovery clicks, music listening and crash incidence.
5. Evaluate premium cancellation once billing data becomes available.

## 6. Final Conclusion
The experiment provides evidence that video previews can improve podcast discovery and listening engagement. However, app stability must be improved before considering a wider rollout.