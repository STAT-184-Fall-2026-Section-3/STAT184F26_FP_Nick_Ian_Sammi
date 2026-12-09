# Analysis Plan

Project Objective: 
Explore geographic, temporal, and descriptive patterns in reported UFO sightings across the United States using the NUFORC sighting records and supplementary geographic information.

1. Data preparation:
   - Import both raw CSV files into R.
   - Look at the structure, variable types, and dimensions of each dataset.
   - Identify missing values and potential duplications
   - Clean and standardize the relevant date, location, and categorical variables
   - Combine the datasets using the appropriate geographic matching variables
   - Check the resulting dataset for unmatched records and unexpected missing values.
   - Save the cleaned data into data/proccessed/.

2. Exploratory Data Analysis:
   Investigate the following areas:
   - Geographic patterns: compare the number of sightings across states and locations
   - Temporal Patterns: Examine how the reported sightings vary by year, month, and time of day.
   - Reported Shapes: Identify the most commonly reported shapes
   - Duration: Explore the distribution of reported sighting durations
   - Geographic Characteristics: Use the supplementary location information to explore geographic patterns and make maps that are appropriate
  
3. Planned Visualizations

   The final report will have multiple visualizations, such as:
   - A bar chart comparing reported sightings over time.
   - A chart comparing sightings across months.
   - A visualization of the most frequently reported object shapes
   - A map showing the geographic distribution of reported sightings
   - A summary table showcasing our key findings
  
   The final selection will depend on the quality and completeness of the available data.

4. Interpretation and limitations

   Results will be interpreted as patterns in submitted eyewitness reports, not proof of extraterrestrial activity

   The analysis will consider limitations such as missing data, reporting bias, inconsistent descriptions, and differences in population and reporting behavior across locations.

5. Reproducibility

   All the data preparation, analysis, visualizations, and interpretations will be included in one self-contained Quarto document. The project will use clear code comments, appropriate citations, and a structured, documented workflow. 
