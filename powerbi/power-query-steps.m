// Power Query (M) — load kpk-crime-2026-dataset.csv (v2, 82 rows)
// Paste into Home > Transform data > New Source > Blank Query > Advanced Editor.
// Adjust the file path to where the CSV sits on your machine.
let
    Source = Csv.Document(
        File.Contents("C:\HConsultation\kpk-crime-2026\kpk-crime-2026-dataset.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Promoted, {
        {"metric", type text}, {"category", type text}, {"group", type text},
        {"value", type number}, {"unit", type text},
        {"period_coverage", type text}, {"source", type text},
        {"source_url", type text}, {"notes", type text}}),
    // Flag sub-categories so charts never double-count them with parent totals
    Flagged = Table.AddColumn(Typed, "is_subcategory", each
        Text.Contains([metric], "sub-category"), type logical),
    // Flag analyst-derived ledger rows (v2) — exclude from category visuals,
    // use only for ledger KPI cards (or recompute via DAX measures)
    Derived = Table.AddColumn(Flagged, "is_derived", each
        Text.StartsWith([metric], "Derived:"), type logical),
    // Separate terrorism (different cut-off) from registered crime
    Panel = Table.AddColumn(Derived, "panel", each
        if [group] = "Terrorism" then "Terrorism (to 15 Dec)" else "Registered crime", type text)
in
    Panel

// Then: duplicate this query 3x to build DimCategory / DimPeriod / DimSource
// (Remove Other Columns -> Remove Duplicates -> Add Index Column as key),
// and merge the keys back into FactFigures. See star-schema-and-pages.md.
