let
    Source = (MonthText as text) =>

let
    Source =
        Json.Document(
            Web.Contents(
                "https://data.police.uk/api/crimes-street/all-crime?lat=52.2405&lng=-0.9027&date=" & MonthText
            )
        ),

    Result =
        Table.FromRecords(Source)

in
    Result
in
    Source
