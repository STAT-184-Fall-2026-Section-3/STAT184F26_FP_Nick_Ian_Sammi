# Exploratory Data Analysis Findings


## Dataset Overview

The combined dataset contains 96,429 UFO sighting reports and 25 variables. The reports span December 1925 through May 2023.

The United States accounts for 88,213 reports, approximately 91.5% of the combined dataset. The geographic and temporal analyses therefore focus on U.S. reports.


## Missing Data

The largest amount of missing data occurs in elevation (8.19%) and alternate city names (7.63%). Missing values also occur in day part (2.66%), shape (2.11%), state (0.09%), and summary (0.03%).

Rows were not removed solely because descriptive information was missing. Shape and day-part comparisons exclude records with missing values for those variables.


## Geographic Patterns: Reports by State

The United States subset contains 88,213 reports across 50 states and Washington, D.C.

California has the highest number of reports (11,472), followed by Florida (5,838), Washington (5,055), Texas (4,170), and New York (3,854).

These are raw report counts rather than population-adjusted rates. Higher counts do not necessarily indicate that residents of those states are more likely to report sightings.

The chart is saved at `figures/state_reports_by_state.png`.


## Temporal Patterns: Reports Over Time

The dataset contains U.S. reports spanning 1925 through 2023. Annual report counts increase substantially beginning in the late 1990s.

The highest annual total occurred in 2014, with 6,480 reports. Other notable increases occurred in 2012 (5,679 reports) and 2013 (5,668 reports).

The 2023 data is incomplete, ending on May 18, 2023. Therefore, its annual count should not be directly compared with complete years.

These patterns describe submitted reports over time and do not necessarily represent changes in the actual frequency of sightings.

The chart is saved at `figures/ufo_reports_over_time.png`.


## Seasonal Patterns: Reports by Month

July had the highest number of reports (10,431), followed by August (8,944) and September (8,435).

February had the lowest number of reports (5,212).

Overall, reports were more concentrated during the summer and early fall months. This does not establish that sightings themselves are more frequent during these months.

The chart is saved at `figures/ufo_reports_by_month.png`.


## Shape Patterns: Most Commonly Reported Shapes

Light was the most frequently reported shape, with 17,295 reports. Circle was second (8,554), followed by triangle (8,280) and fireball (6,744).

Other frequently reported descriptions included unknown (5,866), other (5,862), disk (4,806), sphere (4,771), oval (3,823), and orb (3,616).

Light-based descriptions were substantially more common than any other individual shape category. These categories reflect witness descriptions and do not establish the actual identity or physical characteristics of reported objects.

Reports with missing or blank shape values were excluded.

The chart is saved at `figures/top_10_ufo_shapes.png`.


## Regional Patterns

The regional analysis showed that the Western United States had the highest number of reported UFO sightings, with 30,474 reports. The South followed with 26,298 reports, 

while the Midwest had 17,369 and the Northeast had 14,072. This suggests that reported sightings were concentrated more heavily in the West and South within the data. 

However, these are total report counts rather than population-adjusted rates, so they do not necessarily indicate that individuals in those regions were more likely to report 

sightings.


## Time-of-Day Patterns

The time-of-day analysis revealed that nighttime had the highest number of reported UFO sightings, with 44,777 reports. Afternoon was the second most common category, with 

11,543 reports, followed by astronomical dusk with 9,604 reports. The remaining categories had considerably fewer reports. This suggests that reported sightings were 

concentrated heavily during nighttime hours. One possible explanation is that objects in the sky may be more noticeable against a dark background, although the dataset does 

not establish why this pattern exists. These results describe the timing of submitted reports rather than independently verified events.

Figure: `figures/ufo_reports_by_daypart.png`.

## Sighting Duration Patterns

The duration analysis showed that the median reported UFO sighting lasted 180 seconds, or approximately three minutes. However, the mean duration was much higher at 10,973 

seconds, indicating that a small number of unusually long reports influenced the average. In fact, 5,687 reports lasted longer than one hour, while 2,675 lasted longer than 

one day. To make the typical duration patterns easier to examine, the histogram focuses on reports lasting between zero and 60 minutes, excluding zero-duration reports and 

unusually long durations.

These results suggest that most reported sightings were relatively short, although some reports described events lasting considerably longer. Because these durations come 

from witness reports, they should be interpreted as reported estimates rather than independently verified measurements.

Figure: figures/ufo_sighting_duration_distribution.png





