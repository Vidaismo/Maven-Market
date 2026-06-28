// ============================================================
// HEALTHCARE DASHBOARD - POWER QUERY M SCRIPTS
// Paste each query into Power BI Desktop:
//   Transform Data > Advanced Editor (replace existing code)
// ============================================================


// ============================================================
// QUERY 1: Vitals (paste into the vitals table query)
// ============================================================
let
    Source = Csv.Document(
        File.Contents("C:\[YOUR PATH]\Healthcare_Dashboard\data\vitals.csv"),
        [Delimiter=",", Columns=13, Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),
    PromoteHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangeTypes = Table.TransformColumnTypes(PromoteHeaders, {
        {"record_id",           Int64.Type},
        {"patient_id",          type text},
        {"date",                type date},
        {"time",                type time},
        {"systolic_bp",         Int64.Type},
        {"diastolic_bp",        Int64.Type},
        {"heart_rate",          Int64.Type},
        {"respiratory_rate",    Int64.Type},
        {"body_temperature_f",  type number},
        {"spo2_percent",        Int64.Type},
        {"notes",               type text}
    }),
    AddBPCategory = Table.AddColumn(ChangeTypes, "BP Category", each
        if [systolic_bp] < 90  then "Low"
        else if [systolic_bp] <= 120 then "Normal"
        else if [systolic_bp] <= 130 then "Elevated"
        else if [systolic_bp] <= 140 then "High Stage 1"
        else "High Stage 2",
        type text
    ),
    AddPulse = Table.AddColumn(AddBPCategory, "Pulse Pressure", each
        [systolic_bp] - [diastolic_bp], Int64.Type
    ),
    AddMAP = Table.AddColumn(AddPulse, "Mean Arterial Pressure", each
        Number.Round([diastolic_bp] + ([systolic_bp] - [diastolic_bp]) / 3, 1),
        type number
    ),
    AddWeekday = Table.AddColumn(AddMAP, "Day of Week", each
        Date.DayOfWeekName([date]), type text
    ),
    AddMonth = Table.AddColumn(AddWeekday, "Month", each
        Date.MonthName([date]), type text
    )
in
    AddMonth


// ============================================================
// QUERY 2: Blood Glucose
// ============================================================
let
    Source = Csv.Document(
        File.Contents("C:\[YOUR PATH]\Healthcare_Dashboard\data\blood_glucose.csv"),
        [Delimiter=",", Columns=9, Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),
    PromoteHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangeTypes = Table.TransformColumnTypes(PromoteHeaders, {
        {"record_id",       Int64.Type},
        {"patient_id",      type text},
        {"date",            type date},
        {"time",            type time},
        {"glucose_mg_dl",   Int64.Type},
        {"reading_type",    type text},
        {"meal_context",    type text},
        {"notes",           type text}
    }),
    AddGlucoseCategory = Table.AddColumn(ChangeTypes, "Glucose Category", each
        if [reading_type] = "Fasting" then
            if [glucose_mg_dl] < 70    then "Low"
            else if [glucose_mg_dl] <= 99  then "Normal"
            else if [glucose_mg_dl] <= 125 then "Prediabetes"
            else "Diabetic"
        else
            if [glucose_mg_dl] < 70    then "Low"
            else if [glucose_mg_dl] <= 139 then "Normal"
            else if [glucose_mg_dl] <= 199 then "Elevated"
            else "High",
        type text
    ),
    AddMonth = Table.AddColumn(AddGlucoseCategory, "Month", each
        Date.MonthName([date]), type text
    )
in
    AddMonth


// ============================================================
// QUERY 3: Body Metrics
// ============================================================
let
    Source = Csv.Document(
        File.Contents("C:\[YOUR PATH]\Healthcare_Dashboard\data\body_metrics.csv"),
        [Delimiter=",", Columns=13, Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),
    PromoteHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangeTypes = Table.TransformColumnTypes(PromoteHeaders, {
        {"record_id",                    Int64.Type},
        {"patient_id",                   type text},
        {"date",                         type date},
        {"weight_lbs",                   type number},
        {"height_inches",                Int64.Type},
        {"bmi",                          type number},
        {"body_fat_percent",             type number},
        {"muscle_mass_lbs",              type number},
        {"waist_circumference_inches",   type number},
        {"hip_circumference_inches",     type number},
        {"waist_hip_ratio",              type number},
        {"notes",                        type text}
    }),
    AddBMICategory = Table.AddColumn(ChangeTypes, "BMI Category", each
        if [bmi] < 18.5 then "Underweight"
        else if [bmi] < 25.0 then "Normal"
        else if [bmi] < 30.0 then "Overweight"
        else "Obese",
        type text
    ),
    AddWeightKg = Table.AddColumn(AddBMICategory, "Weight kg", each
        Number.Round([weight_lbs] * 0.453592, 1), type number
    ),
    AddMonth = Table.AddColumn(AddWeightKg, "Month", each
        Date.MonthName([date]), type text
    )
in
    AddMonth


// ============================================================
// QUERY 4: Activity & Sleep
// ============================================================
let
    Source = Csv.Document(
        File.Contents("C:\[YOUR PATH]\Healthcare_Dashboard\data\activity_sleep.csv"),
        [Delimiter=",", Columns=15, Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),
    PromoteHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangeTypes = Table.TransformColumnTypes(PromoteHeaders, {
        {"record_id",               Int64.Type},
        {"patient_id",              type text},
        {"date",                    type date},
        {"steps",                   Int64.Type},
        {"active_minutes",          Int64.Type},
        {"calories_burned",         Int64.Type},
        {"distance_miles",          type number},
        {"floors_climbed",          Int64.Type},
        {"sleep_duration_hours",    type number},
        {"sleep_quality_score",     Int64.Type},
        {"deep_sleep_hours",        type number},
        {"rem_sleep_hours",         type number},
        {"light_sleep_hours",       type number},
        {"awakenings",              Int64.Type},
        {"resting_heart_rate",      Int64.Type},
        {"notes",                   type text}
    }),
    AddStepsGoal = Table.AddColumn(ChangeTypes, "Steps Goal Met", each
        if [steps] >= 8000 then "Met" else "Not Met", type text
    ),
    AddSleepStatus = Table.AddColumn(AddStepsGoal, "Sleep Status", each
        if [sleep_duration_hours] < 6    then "Insufficient"
        else if [sleep_duration_hours] < 7    then "Below Recommended"
        else if [sleep_duration_hours] <= 9   then "Optimal"
        else "Excessive",
        type text
    ),
    AddActivityGoal = Table.AddColumn(AddSleepStatus, "Activity Goal Met", each
        if [active_minutes] >= 30 then "Met" else "Not Met", type text
    ),
    AddWeekday = Table.AddColumn(AddActivityGoal, "Day of Week", each
        Date.DayOfWeekName([date]), type text
    ),
    AddMonth = Table.AddColumn(AddWeekday, "Month", each
        Date.MonthName([date]), type text
    )
in
    AddMonth


// ============================================================
// QUERY 5: Medications
// ============================================================
let
    Source = Csv.Document(
        File.Contents("C:\[YOUR PATH]\Healthcare_Dashboard\data\medications.csv"),
        [Delimiter=",", Columns=12, Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),
    PromoteHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangeTypes = Table.TransformColumnTypes(PromoteHeaders, {
        {"record_id",        Int64.Type},
        {"patient_id",       type text},
        {"date",             type date},
        {"medication_name",  type text},
        {"dosage_mg",        Int64.Type},
        {"frequency",        type text},
        {"time_taken",       type text},
        {"taken",            type text},
        {"refill_needed",    type text},
        {"notes",            type text}
    }),
    AddTakenBinary = Table.AddColumn(ChangeTypes, "Taken Binary", each
        if [taken] = "Yes" then 1 else 0, Int64.Type
    ),
    AddMonth = Table.AddColumn(AddTakenBinary, "Month", each
        Date.MonthName([date]), type text
    )
in
    AddMonth


// ============================================================
// QUERY 6: Cholesterol Labs
// ============================================================
let
    Source = Csv.Document(
        File.Contents("C:\[YOUR PATH]\Healthcare_Dashboard\data\cholesterol_labs.csv"),
        [Delimiter=",", Columns=13, Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),
    PromoteHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangeTypes = Table.TransformColumnTypes(PromoteHeaders, {
        {"record_id",             Int64.Type},
        {"patient_id",            type text},
        {"date",                  type date},
        {"total_cholesterol",     Int64.Type},
        {"ldl_cholesterol",       Int64.Type},
        {"hdl_cholesterol",       Int64.Type},
        {"triglycerides",         Int64.Type},
        {"non_hdl_cholesterol",   Int64.Type},
        {"ldl_hdl_ratio",         type number},
        {"total_hdl_ratio",       type number},
        {"lab_location",          type text},
        {"ordered_by",            type text},
        {"notes",                 type text}
    }),
    AddTCStatus = Table.AddColumn(ChangeTypes, "Total Cholesterol Status", each
        if [total_cholesterol] < 200 then "Desirable"
        else if [total_cholesterol] < 240 then "Borderline High"
        else "High",
        type text
    ),
    AddLDLStatus = Table.AddColumn(AddTCStatus, "LDL Status", each
        if [ldl_cholesterol] < 100 then "Optimal"
        else if [ldl_cholesterol] < 130 then "Near Optimal"
        else if [ldl_cholesterol] < 160 then "Borderline High"
        else if [ldl_cholesterol] < 190 then "High"
        else "Very High",
        type text
    )
in
    AddLDLStatus


// ============================================================
// QUERY 7: Health Targets (Reference table)
// ============================================================
let
    Source = Csv.Document(
        File.Contents("C:\[YOUR PATH]\Healthcare_Dashboard\data\health_targets.csv"),
        [Delimiter=",", Columns=10, Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),
    PromoteHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangeTypes = Table.TransformColumnTypes(PromoteHeaders, {
        {"target_id",       Int64.Type},
        {"patient_id",      type text},
        {"parameter",       type text},
        {"target_min",      type number},
        {"target_max",      type number},
        {"unit",            type text},
        {"critical_low",    type number},
        {"critical_high",   type number},
        {"source",          type text}
    })
in
    ChangeTypes
