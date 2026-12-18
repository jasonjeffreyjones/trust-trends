# 2025 ACS national adult calibration targets

Prepared December 18, 2026 from the U.S. Census Bureau’s **2025 American Community Survey 1-year Detailed Tables**, released October 29, 2026.

Target population: people aged 18 or older in the United States. Total target population: **270,095,708**.

The target file `acs-2025-national-adult-targets.csv` contains three separately normalized calibration dimensions:

- joint age group × sex;
- race/ethnicity categories harmonized to the released AI Daily `Ethnicity` labels; and
- nativity harmonized to whether AI Daily `BirthCountry` is the United States.

## Source tables

- B01001, Sex by Age: <https://www2.census.gov/programs-surveys/acs/summary_file/2025/table-based-SF/data/1YRData/acsdt1y2025-b01001.dat>
- B01001A, Sex by Age (White Alone): <https://www2.census.gov/programs-surveys/acs/summary_file/2025/table-based-SF/data/1YRData/acsdt1y2025-b01001a.dat>
- B01001B, Sex by Age (Black or African American Alone): <https://www2.census.gov/programs-surveys/acs/summary_file/2025/table-based-SF/data/1YRData/acsdt1y2025-b01001b.dat>
- B01001D, Sex by Age (Asian Alone): <https://www2.census.gov/programs-surveys/acs/summary_file/2025/table-based-SF/data/1YRData/acsdt1y2025-b01001d.dat>
- B01001G, Sex by Age (Two or More Races): <https://www2.census.gov/programs-surveys/acs/summary_file/2025/table-based-SF/data/1YRData/acsdt1y2025-b01001g.dat>
- B05003, Sex by Age by Nativity and Citizenship Status: <https://www2.census.gov/programs-surveys/acs/summary_file/2025/table-based-SF/data/1YRData/acsdt1y2025-b05003.dat>
- Release documentation: <https://www.census.gov/programs-surveys/acs/news/data-releases/2025/release.html>

All URLs were retrieved December 18, 2026. SHA-256 checksums of the complete downloaded source tables at retrieval were:

```text
1cf0b23348d6bc0f3fbc64e0c6926d2827d10c5a0842142a2498f15305011d9b  acsdt1y2025-b01001.dat
5aa87a137aa4973e25294a2ce5cf5de342e79adf5916a6b30c08129f552cd748  acsdt1y2025-b01001a.dat
a3bc26f017613e5e9a7606183f53ca5a9b8b4927ded7ca725be9a93ba297e5b7  acsdt1y2025-b01001b.dat
d53f2bbd15926ee588254839596e33f729d7447f4e6ab8b79527c2b002de8bcf  acsdt1y2025-b01001d.dat
d490ec1423786c5d0ec0cd2b9725993daebd022b0094dcb46b832c0cf932a46f  acsdt1y2025-b01001g.dat
8a0a641e248493dc0fce29d517824bfb4574b42e2cd9521abf085e16d2824396  acsdt1y2025-b05003.dat
```

## Harmonization decisions

### Age and sex

The ACS B01001 adult cells were summed into the manuscript’s age groups (18–24, 25–34, 35–44, 45–54, 55–64, and 65+) separately for male and female estimates. AI Daily values other than `Male` and `Female`, including unavailable labels, cannot be assigned to these targets and are excluded from this calibration analysis with counts reported.

### Race/ethnicity

The AI Daily field is labeled `Ethnicity` and contains `White`, `Black`, `Asian`, `Mixed`, and `Other`, plus unavailable or nonresponse labels. We align those five substantive categories to ACS race-alone and multiple-race tables:

- `White`: White alone (B01001A);
- `Black`: Black or African American alone (B01001B);
- `Asian`: Asian alone (B01001D);
- `Mixed`: Two or More Races (B01001G);
- `Other`: the adult total minus those four groups, comprising American Indian and Alaska Native alone, Native Hawaiian and Other Pacific Islander alone, and Some Other Race alone.

This is an approximate harmonization: the AI Daily field does not separately identify Hispanic ethnicity, while the ACS race categories include people of any Hispanic origin. The limitation must accompany every Census-calibrated estimate.

### Nativity

ACS native and foreign-born adults come from B05003. AI Daily respondents whose `BirthCountry` is `United States` are aligned to the native target and respondents naming another country are aligned to the outside-United-States target. This is also approximate because Census “native” includes some people born outside the 50 states and District of Columbia, including people born abroad to U.S.-citizen parents.

## Interpretation

These calibration margins make the observed AI Daily endpoint samples resemble an official U.S. adult demographic profile on measured, harmonizable characteristics. They do not convert the opt-in Prolific sample into a probability sample, correct selection on unmeasured variables, or warrant design-based population inference.

