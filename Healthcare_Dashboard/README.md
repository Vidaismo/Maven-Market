# Healthcare Health Monitoring Dashboard
## Power BI Dashboard — Personal Health Parameter Tracker

---

## Overview

This Power BI dashboard monitors a full suite of personal health parameters across **7 interactive pages**. It tracks daily vitals, blood glucose, body composition, physical activity, sleep quality, cholesterol lab results, and medication adherence — all with clinical reference ranges and trend analysis.

![Dashboard Pages](dashboard_preview.png)

---

## Dashboard Pages

| # | Page | Key Metrics |
|---|------|-------------|
| 1 | **Health Overview** | Composite health score, all KPI cards, quick trend charts |
| 2 | **Vital Signs** | Blood pressure, heart rate, SpO2, temperature |
| 3 | **Blood Glucose** | Fasting & post-meal glucose, estimated HbA1c, in-range % |
| 4 | **Body Metrics** | Weight trend, BMI, body fat %, waist-hip ratio |
| 5 | **Activity & Sleep** | Steps, active minutes, sleep duration & quality, heatmaps |
| 6 | **Cholesterol & Labs** | Total cholesterol, LDL, HDL, triglycerides — quarterly trends |
| 7 | **Medications** | Per-medication adherence %, missed dose calendar |

---

## Data Files

Located in the `data/` folder:

| File | Records | Description |
|------|---------|-------------|
| `vitals.csv` | 179 rows | Daily blood pressure, heart rate, SpO2, temperature (Jan–Jun 2025) |
| `blood_glucose.csv` | 188 rows | Fasting & post-meal glucose readings (Jan–Mar 2025) |
| `body_metrics.csv` | 26 rows | Weekly weight, BMI, body fat %, waist measurements |
| `activity_sleep.csv` | 179 rows | Daily steps, active minutes, sleep duration & quality |
| `cholesterol_labs.csv` | 3 rows | Quarterly lipid panels (Jan, Apr, Jul 2025) |
| `medications.csv` | 72 rows | Medication dose tracking (Lisinopril, Atorvastatin, Metformin) |
| `patient_profile.csv` | 1 row | Patient demographics, conditions, physician info |
| `health_targets.csv` | 19 rows | Clinical reference ranges for all monitored parameters |

---

## How to Build the Dashboard in Power BI Desktop

### Step 1 — Load the Data

1. Open **Power BI Desktop**
2. Click **Get Data → Text/CSV**
3. Load each file from the `data/` folder:
   - `vitals.csv`
   - `blood_glucose.csv`
   - `body_metrics.csv`
   - `activity_sleep.csv`
   - `cholesterol_labs.csv`
   - `medications.csv`
   - `patient_profile.csv`
   - `health_targets.csv`
4. In the Power Query Editor for each table, open **Advanced Editor** and replace the code with the corresponding script from `PowerQuery_M_Scripts.pq`
   - **Update the file path** in each script: replace `C:\[YOUR PATH]\` with your actual folder path
5. Click **Close & Apply**

### Step 2 — Create the Date Table

1. Go to **Modeling → New Table**
2. Paste this DAX:
```dax
Date Table =
ADDCOLUMNS(
    CALENDAR(DATE(2025,1,1), DATE(2025,12,31)),
    "Year", YEAR([Date]),
    "Month Number", MONTH([Date]),
    "Month Name", FORMAT([Date], "MMMM"),
    "Month Short", FORMAT([Date], "MMM"),
    "Quarter", "Q" & FORMAT([Date], "Q"),
    "Week Number", WEEKNUM([Date]),
    "Day Name", FORMAT([Date], "dddd"),
    "Day Short", FORMAT([Date], "ddd"),
    "Is Weekend", IF(WEEKDAY([Date],2) >= 6, "Weekend", "Weekday"),
    "Year-Month", FORMAT([Date], "YYYY-MM")
)
```
3. Mark it as a **Date Table**: right-click → Mark as date table → select the `Date` column

### Step 3 — Create Relationships

In **Model View**, create these relationships (all Many-to-One, with the Date Table as the "one" side):

| From Table | From Column | To Table | To Column |
|------------|-------------|----------|-----------|
| vitals | date | Date Table | Date |
| blood_glucose | date | Date Table | Date |
| body_metrics | date | Date Table | Date |
| activity_sleep | date | Date Table | Date |
| medications | date | Date Table | Date |
| vitals | patient_id | patient_profile | patient_id |
| blood_glucose | patient_id | patient_profile | patient_id |
| body_metrics | patient_id | patient_profile | patient_id |
| activity_sleep | patient_id | patient_profile | patient_id |
| medications | patient_id | patient_profile | patient_id |
| cholesterol_labs | patient_id | patient_profile | patient_id |

### Step 4 — Add DAX Measures

1. Open `DAX_Measures.dax` in a text editor
2. In Power BI, go to **Modeling → New Measure** for each measure
3. Create a dedicated **Measures table** (optional but recommended):
   - Create an empty table: `Modeling → New Table → Measures = {0}`
   - Add all measures to this table

Recommended order of creation:
1. All "Latest" measures (Latest Systolic BP, Latest Weight, etc.)
2. All "Avg" measures
3. Status measures (BP Status, BMI Status, etc.)
4. Score measures (BP Health Score, Overall Health Score)

### Step 5 — Build the Dashboard Pages

Refer to `Dashboard_Layout_Spec.md` for the full specification of every visual on every page.

**Quick start — Page 1 (Health Overview):**
1. Add a new page, rename it "Health Overview"
2. Set canvas background to `#F0F4F8`
3. Add a Text Box at top: "Personal Health Dashboard" (Bold, 24pt)
4. Add **5 KPI Cards** across the top row with measures:
   - `Latest Systolic BP` + `Latest Diastolic BP`
   - `Latest Fasting Glucose`
   - `Latest Weight`
   - `Latest Steps`
   - `Overall Health Score`
5. Add a **Line Chart** for blood pressure trend below
6. Repeat for the remaining 6 pages per the layout spec

### Step 6 — Apply Conditional Formatting

For each KPI card and table column:
1. Select the visual → Format pane → Conditional Formatting
2. Apply color rules per the **Color Palette** section in `Dashboard_Layout_Spec.md`

### Step 7 — Add Slicers

1. Add a **Date Range Slicer** connected to `Date Table[Date]`
2. Add a **Month dropdown slicer** connected to `Date Table[Month Name]`
3. Add a **Quarter tile slicer** connected to `Date Table[Quarter]`
4. Pin slicers to each page using **Sync Slicers** (View → Sync Slicers)

---

## Clinical Reference Ranges Used

| Parameter | Normal Range | Source |
|-----------|-------------|--------|
| Systolic BP | 90–120 mmHg | AHA 2023 |
| Diastolic BP | 60–80 mmHg | AHA 2023 |
| Heart Rate | 60–100 bpm | AHA |
| SpO2 | 95–100% | WHO |
| Body Temperature | 97.8–99.1°F | CDC |
| Fasting Glucose | 70–99 mg/dL | ADA 2024 |
| Post-Meal Glucose (2hr) | 70–139 mg/dL | ADA 2024 |
| Total Cholesterol | < 200 mg/dL | ACC/AHA |
| LDL | < 100 mg/dL | ACC/AHA |
| HDL | > 40 mg/dL (men) | ACC/AHA |
| Triglycerides | < 150 mg/dL | ACC/AHA |
| BMI | 18.5–24.9 | WHO |
| Daily Steps | ≥ 8,000 | WHO |
| Sleep Duration | 7–9 hours | NSF |
| Medication Adherence | ≥ 95% | Clinical standard |

---

## Customizing for Real Data

To replace the sample data with your own:

1. **Vitals**: Export from your blood pressure monitor, Apple Health, Google Fit, or Garmin — match the CSV column names
2. **Blood Glucose**: Export from your glucometer app (Libre, Dexcom, OneTouch)
3. **Activity/Sleep**: Export from Fitbit, Apple Watch, Garmin Connect, or Google Fit
4. **Cholesterol**: Enter your lab results from your doctor's patient portal
5. **Medications**: Log manually or export from a medication tracker app
6. **Patient Profile**: Update `patient_profile.csv` with your information

After replacing the CSV files, click **Refresh** in Power BI to reload all data.

---

## Files in this Folder

```
Healthcare_Dashboard/
├── README.md                       ← This file
├── Dashboard_Layout_Spec.md        ← Detailed visual layout for every page
├── DAX_Measures.dax                ← All DAX calculations (copy into Power BI)
├── PowerQuery_M_Scripts.pq         ← Power Query transformations (one per table)
└── data/
    ├── vitals.csv                  ← Daily vital signs (Jan-Jun 2025)
    ├── blood_glucose.csv           ← Blood glucose readings
    ├── body_metrics.csv            ← Weekly body measurements
    ├── activity_sleep.csv          ← Daily activity and sleep data
    ├── cholesterol_labs.csv        ← Quarterly cholesterol lab results
    ├── medications.csv             ← Medication adherence log
    ├── patient_profile.csv         ← Patient information
    └── health_targets.csv          ← Clinical reference ranges
```

---

## Patient Info (Sample)

> **Note:** The sample data uses a fictional patient "John Doe" — replace with your own data.

- **Patient:** John Doe, 50M
- **Conditions:** Hypertension, Type 2 Diabetes, High Cholesterol
- **Medications:** Lisinopril 10mg, Atorvastatin 20mg, Metformin 500mg (x2/day)
- **Monitoring Period:** January 1 – June 28, 2025

---

## Health Insights from Sample Data

Based on the 6 months of sample data:

| Metric | Status | Trend |
|--------|--------|-------|
| Blood Pressure | Avg 121/77 — Slightly Elevated | Stable |
| Blood Glucose | Avg Fasting 93 mg/dL — Normal | Stable |
| Weight | 182 → 167 lbs (-15 lbs) | Improving |
| BMI | 26.2 → 24.0 | Improving (entering Normal range) |
| Daily Steps | Avg ~8,900/day | Above goal |
| Sleep | Avg 7.6 hrs, Quality 76/100 | Good |
| Cholesterol | LDL 118 → 106 | Improving |
| Medication Adherence | ~94% | Good |
