let
    Source = Crimes,

    Grouped =
        Table.Group(
            Source,
            {"month"},
            {
                {
                    "Crime Count",
                    each Table.RowCount(_),
                    Int64.Type
                }
            }
        ),

    Sorted =
        Table.Sort(
            Grouped,
            {{"month", Order.Ascending}}
        ),

    PythonResult =
        Python.Execute(
"
import pandas as pd
from statsmodels.tsa.statespace.sarimax import SARIMAX

# Copy data from Power BI
df = dataset.copy()

# Convert month text to date
df['Month Date'] = pd.to_datetime(
    df['month'],
    format='%Y-%m'
)

# Sort chronologically
df = df.sort_values('Month Date')

# Split training and testing data
train = df[df['Month Date'] < '2026-04-01'].copy()
test = df[df['Month Date'] >= '2026-04-01'].copy()

# Build SARIMA model
model = SARIMAX(
    train['Crime Count'].astype(float),
    order=(1, 1, 1),
    seasonal_order=(1, 0, 0, 12),
    enforce_stationarity=False,
    enforce_invertibility=False
)

# Train model
fitted_model = model.fit(disp=False)

# Forecast testing period
predictions = fitted_model.forecast(
    steps=len(test)
)

# Add predictions
test['SARIMA Forecast'] = predictions.to_numpy()

# Final output
result = test[[
    'Month Date',
    'Crime Count',
    'SARIMA Forecast'
]]
",
            [dataset = Sorted]
        ),

    ResultTable =
        PythonResult{[Name = "result"]}[Value]

in
    ResultTable
