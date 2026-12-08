# Data Sources

1. Primary Dataset: NUFORC UFO Sighting Reports

   Source: TidyTuesday — UFO Sightings Redux, June 20, 2023

  Original Data Source: National UFO Reporting Center (NUFORC)

   Dataset access and processing: NUFORC Sighting Reports Dataset on GitHub

   Description:
   The primary dataset consists of reports submitted by individuals to the national UFO reporting center. Reports include information such as the date and time, city, state, reported object shape, duration, and other written descriptions.

   The GitHub project collects NUFORC reports and provides a processed version with standardized dates, locations, and shapes, along with geographic coordinates where available.

   Important Variables include:
   - reported_date_time: Original reported date and time
   - posted_date: date the report was posted
   - city: city where the sighting occured
   - state: state or other regional division
   - country_code: Two-letter country code
   - shape: Reported shape of the object
   - duration_seconds: estimated duration converted into seconds
   - summary: written description of the sighting
   - day_part: approximate time_of_day category

   Purpose of this project:
   This dataset will be used to investigate geographic, temporal, and descriptive patterns in reported UFO sightings.

   Important Considerations:
   - These are eyewitness reports, not independently verified extraterrestrial events.
   - Reporting behavior can vary between locations and time periods
   - Some reports may have missing or incomplete information
   - The processed dataset includes standard fields, so the original source and cleaning process need to be documented.
   - We will record the dataset version or download date used in our analysis.

2. Supplementary Dataset: Geographic places (places.csv)

   Source: TidyTuesday — UFO Sightings Redux, June 20, 2023

   Original geographic information source: GeoNames

  Description: 

  The supplementary dataset contains geographic information for cities associated with reported sightings. It provides additional location-related attributes that are not included in the primary sighting records.

  Important variables include:
  - city: city name
  - state: State or regional division
  - country: country name
  - country_code: Two-letter country code
  - latitude: Geographic latitude
  - longitude: Geographic longitude
  - timezone: Time zone of the location
  - population: city population
  - elevation_m: Elevation in meters

  Purpose in this project: 

  This dataset supplements the sighting reports with geographic and demographic information. Combining the two datasets allows us to examine sightings in relation to location, map geographic patterns, and potentially explore population-related differences.

  3. Combining the Datasets

     The two datasets were imported separately into R as ufo_raw and places_raw.

     The geographic places data was combined with the UFO sighting records using matching location information. This provides additional geographic attributes for the sighting records and allows for more detailed geographic analysis.

     The exact join columns and join type will be documented along with the data-cleaning and wrangling process in the final report.

     Data Provenance and Limitations

     The June 20, 2023 TidyTuesday release was prepared by Jon Harmon using NUFORC reports, with cleaning and enrichment that includes time-of-day information based on sunrise-sunset.org.

     These records represent reports submitted by individuals and should not be interpreted as independently verified extraterrestrial events.

     Potential limitations include:
     - Missing or incomplete information in some sighting reports
     - Differences in reporting behavior across locations and time periods
     - Inconsistent or ambiguous descriptions of reported objects
     - Geographic and population information may not perfectly represent conditions at the time of each sighting.
    
     Data Management
     - Original datasets will be stored in data/raw/.
     - Cleaned and combined datasets will be stored in data/processed/.
     - Data cleaning, transformations, and joining procedures will be documented in the final Quatro report.
     - The Tidy Tuesday release and its underlying data sources will be cited in the final report.

  


