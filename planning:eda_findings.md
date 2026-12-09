# Exploratory Data Analysis Findings

# 1. Dataset Overview

The combined UFO sightings dataset contains 96,429
observations and 25 variables.

The dataset covers reported sighting dates from
December 29, 1925, through May 18, 2023.

The dataset includes 88,213 reports from the United
States, representing approximately 91% of all
observations. The remaining reports come from
international locations.

# 2. Missing Data

The initial missing-value assessment identified:

| Variable | Missing Values | Percentage |
|---|---:|---:|
| Elevation | 7,899 | 8.19% |
| Alternate city names | 7,357 | 7.63% |
| Day part | 2,563 | 2.66% |
| Shape | 2,039 | 2.11% |
| State | 85 | 0.09% |
| Summary | 31 | 0.03% |

All reported timestamps, latitude values, longitude
values, and population values were present.

# 3. Initial Data Quality Decisions

- Missing UFO shapes will be excluded from shape
  frequency calculations.
- Missing day-part values will be excluded from
  day-part comparisons.
- The original dataset will be retained without
  deleting observations solely because descriptive
  information is missing.
- Elevation will not be a primary focus because of
  its relatively higher missing-value percentage.
- The primary analysis will focus on U.S. reports.

# 4. Initial Observations

The dataset is predominantly made up of U.S. reports.

The report timestamps provide a long historical
period for investigating changes in reported
sightings over time.

Geographic coordinates are available for every
observation, supporting geographic analysis.

# 5. Next Steps

- Create a U.S.-only analysis dataset.
- Calculate summary statistics.
- Investigate state-level report frequencies.
- Examine yearly and monthly patterns.
- Analyze reported UFO shapes.
- Develop visualizations to investigate the
  research questions.