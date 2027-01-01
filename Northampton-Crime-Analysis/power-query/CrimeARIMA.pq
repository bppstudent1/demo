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
from statsmodels.tsa.arima.model import ARIMA

# Copy data from Power BI
df = dataset.copy()

# Convert month text into a proper date
df['Month Date'] = pd.to_datetime(
    df['month'],
    format='%Y-%m'
)

# Sort chronologically
df = df.sort_values('Month Date')

# Split training and testing data
train = df[df['Month Date'] < '2026-04-01'].copy()
test = df[df['Month Date'] >= '2026-04-01'].copy()

# Build ARIMA model
model = ARIMA(
    train['Crime Count'].astype(float),
    order=(1, 1, 1)
)

# Train model
fitted_model = model.fit()

# Forecast six testing months
predictions = fitted_model.forecast(
    steps=len(test)
)

# Add predictions
test['ARIMA Forecast'] = predictions.to_numpy()

# Final output
result = test[[
    'Month Date',
    'Crime Count',
    'ARIMA Forecast'
]]
",
            [dataset = Sorted]
        ),

    ResultTable =
        PythonResult{[Name = "result"]}[Value]

in
    ResultTable
