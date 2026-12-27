# Student Withdrawal Analysis (OULAD)

An analysis of student withdrawal using Python, PostgreSQL and Power BI.

## Problem

Almost a third of enrolments (**31.2%**) ended in withdrawal. This project asks:

- How does withdrawal relate to region, gender, age, disability, course, course load and early activity?
- When do students leave?

## Dashboard

![Overview](images/overview.png)
![Drivers of withdrawal](images/drivers.png)
![Insights and recommendations](images/insights.png)

## Data

- **Source:** Open University Learning Analytics Dataset (OULAD), covering 2013 and 2014
- **Size:** 7 tables, 32,593 enrolment records, 28,785 unique students
- **Licence:** CC BY 4.0
- **Citation:** Kuzilek, J., Hlosta, M. and Zdrahal, Z. (2017). Open University Learning Analytics dataset. *Scientific Data*, 4, 170171. https://doi.org/10.1038/sdata.2017.171

## Tools

| Tool | Work done |
|---|---|
| Python | Explored and cleaned the data, summarised the large clicks table, made charts |
| PostgreSQL (Supabase) | Loaded the data and wrote queries using JOIN, CASE, HAVING, a subquery and a window function |
| Power BI | Built a star schema, DAX measures and four pages: Home, Overview, Drivers and Insights |

## Data cleaning

- Treated `?` as missing
- Labelled missing deprivation bands "Unknown"
- Fixed the `10-20` and `55<=` labels
- Dropped two mostly empty columns
- Created the `withdrawn` and withdrawal period columns

## Key findings

| Area | Withdrawal result |
|---|---|
| Course | 11.5% (GGG) to 44.5% (CCC) |
| Course load | 25.4% (60 credits or fewer) to 51.3% (over 120) |
| Early activity | 21.9% (no active days) vs 11.5% (21-28 days), among students registered on day 28 |
| Timing | 26.3% of withdrawals were before the start; about half were before the start or by day 30 |
| Disability | 39.3% declared vs 30.3% not declared |
| Deprivation | 37.2% most deprived vs 25.9% least deprived |
| Region | 23.1% (Ireland) to 35.6% (North Western) |
| Age | 32.2% (0-35) vs 25.0% (55+, a small group) |
| Gender | Little difference: 31.7% male, 30.5% female |

## Files

- `project_1.ipynb`: cleaning and exploratory analysis
- `project1_analysis.sql`: SQL queries
- `project1_dashboard.pbix`: Power BI dashboard
- `charts/`: Python charts
- `images/`: dashboard screenshots

## Recommendations

1. Review course CCC first, then DDD.
2. Advise students before they take more than 120 credits.
3. Improve onboarding and check-ins in the first 30 days.
4. Follow up inactive students early.
5. Pilot regional support.

## Limitations

- The data is old and comes from one UK distance-learning university.
- The findings show associations and do not prove cause.
- 93 withdrawals have no unregistration date, and 9 "Fail" records have one.
- Dates are days from the course start, not calendar dates.

📖 [Read the article on Medium](https://medium.com/@rosyremy2/why-do-students-withdraw-what-32-593-enrollment-records-show-7e931db5aac8)