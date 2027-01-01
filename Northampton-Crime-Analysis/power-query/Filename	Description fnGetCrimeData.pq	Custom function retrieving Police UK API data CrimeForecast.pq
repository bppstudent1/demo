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
  #"Renamed columns" = Table.RenameColumns(Sorted, {{"month", "Month Date"}}),
    PythonResult =
        Python.Execute(
            "import pandas as pd#(lf)" &
            "df = dataset.copy()#(lf)" &
            "df['Month Date'] = pd.to_datetime(df['Month Date'])#(lf)" &
            "df = df.sort_values('Month Date')#(lf)" &
            "df['Dataset'] = df['Month Date'].apply(lambda x: 'Training' if x < pd.Timestamp('2026-04-01') else 'Testing')#(lf)" &
            "result = df",
            [dataset = #"Renamed columns"]
        ),
  Navigation = PythonResult{[Name = "result"]}[Value],
  #"Changed column type" = Table.TransformColumnTypes(Navigation, {{"Month Date", type date}, {"Crime Count", Int64.Type}, {"Dataset", type text}}, "en-US")
in
    #"Changed column type"
