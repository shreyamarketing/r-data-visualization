# R Data Visualization

Coursework for **BIS 471: Advanced Business Analytics** at Illinois State University (Fall 2026). Five short exercises in base R that turn raw survey and census-style tables into frequency tables and charts, each ending with a plain-language reading of the chart.

![Preview of the five charts](preview.png)

*The preview was redrawn in Python from the course data so it can be seen without running R. The assignment itself is written in R: see `data_visualization.R`.*

## What each exercise shows

| # | Data | Chart | Finding |
|---|------|-------|---------|
| 1 | Median house value, 50 US states | Frequency table and histogram | Most states fall in the $100K–$200K bin (26 of 50), and 44 states are at or below $300K. The mean ($199,324) is above the median ($173,000), so the distribution is skewed to the right. |
| 2 | Self-rated health, 150 patients | Frequency table and bar chart | "Good" is the most common rating (75 of 150, 50%). About 71% rate their health Good or Excellent. |
| 3 | Midterm and final scores, 32 students | Scatterplot | Moderate positive relationship (r = 0.55). |
| 4 | Sex and drink choice, 270 bar customers | Contingency table and stacked column chart | Beer is the most popular choice for both groups: 70.3% of men (142 of 202) vs. 55.9% of women (38 of 68). |
| 5 | Math, writing and test takers, 25 high schools | Bubble plot (bubble size = test takers) | Math and writing scores move together very closely (r = 0.96). The number of test takers has almost no relationship with either score. |

## Skills shown

- Frequency and proportion tables with `table()`, `prop.table()` and `cut()`
- Histograms, bar charts, scatterplots, stacked columns and bubble plots in base R
- Contingency tables and conditional proportions
- Correlation with `cor()` and reading charts for shape, skew and association

## Files

- `data_visualization.R`: the R script, with comments
- `preview.png`: redrawn preview of the charts

## Notes

The course data file is not included because it belongs to the course. To run the script, install `openxlsx` and select the file when `file.choose()` asks.

---

Shreya Pokharel, MS Marketing Analytics (STEM), Illinois State University. Portfolio: https://shreyamarketing.github.io
