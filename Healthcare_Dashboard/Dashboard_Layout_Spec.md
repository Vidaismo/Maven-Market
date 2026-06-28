# Healthcare Dashboard - Layout & Visual Specification

## Dashboard Pages Overview

| Page | Name | Purpose |
|------|------|---------|
| 1 | Health Overview | Executive summary of all health KPIs |
| 2 | Vital Signs | Blood pressure, heart rate, SpO2, temperature |
| 3 | Blood Glucose | Fasting & post-meal glucose trends |
| 4 | Body Metrics | Weight, BMI, body fat progress |
| 5 | Activity & Sleep | Steps, sleep quality, active minutes |
| 6 | Cholesterol & Labs | Lipid panel trends and status |
| 7 | Medications | Adherence tracking per medication |

---

## Page 1: Health Overview

**Canvas Size:** 1280 x 720 (16:9)
**Background Color:** #F0F4F8

### Header Row (top 80px)
- Title Text: "Personal Health Dashboard" — Font: Segoe UI Bold, 24pt, Color: #1A2A4A
- Subtitle: "Patient: John Doe | Last Updated: [Today]" — Font: 12pt, Color: #555

### KPI Cards Row (y=100, height=140)
Place 5 KPI Cards side by side:

| # | Card Title | Measure | Unit | Color |
|---|------------|---------|------|-------|
| 1 | Latest BP | `Latest Systolic BP` / `Latest Diastolic BP` | mmHg | Red/Green based on `BP Status Color` |
| 2 | Blood Glucose | `Latest Fasting Glucose` | mg/dL | Conditional: ≤99 Green, ≤125 Yellow, else Red |
| 3 | Weight | `Latest Weight` | lbs | Blue |
| 4 | Daily Steps | `Latest Steps` | steps | Conditional: ≥8000 Green, else Orange |
| 5 | Health Score | `Overall Health Score` | /100 | Gauge visual 0-100 |

### Visual Row 1 (y=260, height=180)
| Visual | Type | Measure | X-Axis | Notes |
|--------|------|---------|--------|-------|
| BP Trend | Line Chart | `systolic_bp`, `diastolic_bp` | date | Dual series, add constant lines at 120 and 80 |
| Glucose Trend | Line Chart | `glucose_mg_dl` | date | Filter to Fasting only, target line at 99 |
| Steps Trend | Area Chart | `steps` | date | Target line at 8000, fill below green |

### Visual Row 2 (y=460, height=220)
| Visual | Type | Details |
|--------|------|---------|
| Medication Adherence | Donut Chart | `Doses Taken` vs `Missed Doses` — Green/Red |
| Sleep Quality | Clustered Bar | `sleep_quality_score` by Month |
| Weight Progress | Line Chart | `weight_lbs` over date, target lines at 160 & 175 |
| Overall Health Gauge | Gauge | `Overall Health Score` — 0 to 100 |

---

## Page 2: Vital Signs

**Background Color:** #EFF6FF

### KPI Cards (top row, 4 cards)
| Card | Measure | Goal | Color Logic |
|------|---------|------|-------------|
| Systolic BP | `Latest Systolic BP` | < 120 | Green <120, Yellow 120-130, Red >130 |
| Heart Rate | `Latest Heart Rate` | 60-100 | Green 60-100, Yellow outside, Red critical |
| SpO2 | `Latest SpO2` | ≥ 95% | Green ≥95, Yellow 90-94, Red <90 |
| Temperature | `Latest Temperature` | 97.8-99.1°F | Green normal, Yellow elevated |

### Main Visuals
1. **Blood Pressure Trend (Line Chart - Large)**
   - Y-Axis: systolic_bp (primary), diastolic_bp (secondary)
   - X-Axis: date
   - Reference Lines: Systolic=120 (green dashed), Systolic=130 (orange dashed), Diastolic=80 (green dashed)
   - Enable: Data labels on last point
   - Width: 60% of canvas

2. **BP Distribution (Box Plot or Column Chart)**
   - Show distribution by month
   - Color by BP Category column

3. **Heart Rate Trend (Line Chart)**
   - Y-Axis: heart_rate
   - X-Axis: date
   - Reference band: 60–100 bpm (shaded)

4. **SpO2 vs Temperature Scatter**
   - X: spo2_percent, Y: body_temperature_f
   - Color: Date (gradient)

5. **Vitals Summary Table**
   - Columns: Date, Systolic, Diastolic, HR, Temp, SpO2, Notes
   - Conditional formatting on each column

---

## Page 3: Blood Glucose

**Background Color:** #FFF8F0

### KPI Cards
| Card | Measure |
|------|---------|
| Avg Fasting | `Avg Fasting Glucose` |
| Post-Meal Avg | `Avg Post-Meal Glucose` |
| In-Range % | `Glucose In Range %` |
| Est. HbA1c | `Estimated HbA1c` |

### Main Visuals
1. **Glucose Time Series (Line Chart)**
   - Dual series: Fasting (solid) + Post-meal (dashed)
   - Reference lines: Fasting target 99 (green), 126 (red); Post-meal target 139 (green)

2. **Glucose Distribution by Month (Clustered Column)**
   - Series: Avg Fasting, Avg Post-Meal grouped by month
   - Include target reference lines

3. **Reading Type Donut**
   - Fasting vs Pre-meal vs Post-meal — count of readings

4. **In-Range Gauge**
   - Measure: `Glucose In Range %`
   - Min: 0, Max: 100, Target: 70%
   - Green zone: 70-100%

5. **Glucose Log Table**
   - Columns: Date, Time, Reading Type, Glucose (mg/dL), Glucose Category, Notes
   - Conditional formatting: Green Normal, Yellow Prediabetes, Red High

---

## Page 4: Body Metrics

**Background Color:** #F0FFF4**

### KPI Cards
| Card | Measure |
|------|---------|
| Current Weight | `Latest Weight` lbs |
| BMI | `Latest BMI` + status badge |
| Body Fat % | `Latest Body Fat %` |
| Weight Change | `Weight Change Since Start` lbs |

### Main Visuals
1. **Weight Trend (Line Chart with Annotations)**
   - Measure: weight_lbs over date
   - Goal band: 160–175 lbs (shaded green)
   - Starting weight annotation

2. **BMI Trend (Line Chart)**
   - Measure: bmi over date
   - BMI category reference bands (shaded)
   - Underweight: <18.5 | Normal: 18.5-24.9 | Overweight: 25-29.9

3. **Body Composition Area Chart**
   - Stacked: body_fat_percent + (100-body_fat_percent) to show muscle vs fat ratio
   - Over date

4. **Waist-Hip Ratio Trend (Line Chart)**
   - waist_hip_ratio over date
   - Reference line at 0.90 (risk threshold for men)

5. **Weekly Metrics Table**
   - Columns: Date, Weight, BMI, Body Fat %, Waist (in), Notes
   - Row conditional formatting: BMI color coding

---

## Page 5: Activity & Sleep

**Background Color:** #F5F0FF

### KPI Cards Row 1 (Activity)
| Card | Measure |
|------|---------|
| Avg Daily Steps | `Avg Daily Steps` |
| Goal Achievement | `Steps Goal Achievement %` |
| Avg Active Minutes | `Avg Active Minutes` |
| Calories Burned | `Avg Calories Burned` |

### KPI Cards Row 2 (Sleep)
| Card | Measure |
|------|---------|
| Avg Sleep | `Avg Sleep Duration` hrs |
| Sleep Quality | `Avg Sleep Quality Score` |
| Days Meeting Goal | `Days Meeting Activity Goal` |
| Resting HR | `Avg Resting Heart Rate` |

### Main Visuals
1. **Steps Daily Trend (Bar Chart + Line Combo)**
   - Bars: steps by date
   - Line: 7-day rolling average (`7-Day Avg Steps`)
   - Reference line at 8000

2. **Sleep Duration + Quality Combo (Line + Column)**
   - Bars: sleep_quality_score
   - Line: sleep_duration_hours
   - Reference band: 7-9 hours optimal zone

3. **Sleep Composition (Stacked Area)**
   - deep_sleep_hours + rem_sleep_hours + light_sleep_hours over date

4. **Activity Heatmap (Matrix Visual)**
   - Rows: Week Number (from Date table)
   - Columns: Day of Week
   - Values: steps (color coded: green ≥8000, yellow 5000-7999, red <5000)

5. **Goal Achievement Donut**
   - `Steps Above 8000 Days` vs total days
   - Label: "% Days Goal Met"

6. **Correlation Scatter (Sleep vs Activity)**
   - X: steps, Y: sleep_quality_score
   - Trend line enabled

---

## Page 6: Cholesterol & Labs

**Background Color:** #FFF0F5

### KPI Cards
| Card | Measure | Target |
|------|---------|--------|
| Total Cholesterol | `Latest Total Cholesterol` | < 200 |
| LDL | `Latest LDL` | < 100 |
| HDL | `Latest HDL` | > 40 |
| Triglycerides | `Latest Triglycerides` | < 150 |

### Main Visuals
1. **Lipid Trend Over Time (Multi-Line Chart)**
   - Series: Total Cholesterol, LDL, HDL, Triglycerides
   - X-Axis: date (quarterly)
   - Reference lines per metric

2. **Cholesterol Component Bar (Current Reading)**
   - Clustered bar for latest lab: TC / LDL / HDL / Triglycerides
   - Color coded vs targets

3. **LDL:HDL Ratio Trend**
   - Line chart: ldl_hdl_ratio over time
   - Target line at 2.0 (ideal) and 3.5 (acceptable)

4. **Labs Comparison Table**
   - All lab results: Date, TC, LDL, HDL, TG, LDL/HDL Ratio, Status
   - Conditional formatting all columns

5. **Cholesterol Composition Donut (Latest)**
   - Shows LDL vs HDL vs Non-HDL breakdown of total cholesterol

---

## Page 7: Medications

**Background Color:** #F0F8FF

### KPI Cards
| Card | Measure |
|------|---------|
| Overall Adherence | `Medication Adherence %` |
| Doses Taken | `Doses Taken` |
| Missed Doses | `Missed Doses` |
| Refills Needed | `Refills Needed` |

### Main Visuals
1. **Adherence Gauge**
   - `Medication Adherence %` — 0 to 100%
   - Green zone: 95-100%, Yellow: 85-94%, Red: <85%

2. **Per-Medication Adherence (Stacked Bar)**
   - Medications: Lisinopril, Atorvastatin, Metformin
   - Stacked: Taken vs Missed
   - Color: Green/Red

3. **Monthly Adherence Trend (Line Chart)**
   - `Medication Adherence %` by month
   - Target line at 95%

4. **Dose Log Table (Filterable)**
   - Columns: Date, Medication, Dose (mg), Time, Taken, Notes
   - Filter slicer: Medication Name, Taken (Yes/No)
   - Conditional formatting: Taken=No highlighted red

5. **Missed Doses Calendar**
   - Matrix: Week vs Day of Week
   - Values: count of missed doses
   - Color: White=0, Light Red=1, Dark Red=2+

---

## Slicers (Global — Pin to all pages)

| Slicer | Field | Type |
|--------|-------|------|
| Date Range | Date Table[Date] | Date Range Picker |
| Month | Date Table[Month Name] | Dropdown |
| Quarter | Date Table[Quarter] | Tile |

---

## Color Palette

| Status | Color | Hex |
|--------|-------|-----|
| Normal / Good | Green | #2ECC71 |
| Elevated / Warning | Yellow-Orange | #F39C12 |
| High / Alert | Red | #E74C3C |
| Critical | Dark Red | #C0392B |
| Low | Blue | #3498DB |
| Background Main | Light Blue-Gray | #F0F4F8 |
| Card Background | White | #FFFFFF |
| Text Dark | Dark Navy | #1A2A4A |
| Text Light | Gray | #555555 |
| Accent | Deep Blue | #2C3E8C |

---

## Conditional Formatting Rules (Apply to all tables/cards)

### Blood Pressure (Systolic)
- < 90: Blue (Low)
- 90-120: Green (Normal)
- 121-130: Yellow (#F39C12)
- 131-140: Orange (#E67E22)
- > 140: Red (#E74C3C)

### Blood Glucose (Fasting)
- < 70: Blue (Low)
- 70-99: Green (Normal)
- 100-125: Yellow (Prediabetes)
- > 125: Red (High)

### BMI
- < 18.5: Blue (Underweight)
- 18.5-24.9: Green (Normal)
- 25-29.9: Yellow (Overweight)
- ≥ 30: Red (Obese)

### Steps
- ≥ 8000: Green
- 5000-7999: Yellow
- < 5000: Red

### Sleep Duration
- 7-9 hours: Green
- 6-6.9 or 9-10 hours: Yellow
- < 6 or > 10 hours: Red

### Medication Adherence
- ≥ 95%: Green
- 85-94%: Yellow
- < 85%: Red
