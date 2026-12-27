// Requête : Population
let
    Source = Excel.Workbook(File.Contents("C:\mon_dossier\donnees\population\estim-pop-dep-sexe-gca-1975-2026.xlsx"), null, true),
    Annees = Table.SelectRows(Source, each List.Contains({"2022", "2023", "2024", "2025"}, [Name])),
    Garde = Table.SelectColumns(Annees, {"Name", "Data"}),
    Ouvre = Table.ExpandTableColumn(Garde, "Data", {"Column1", "Column2", "Column8"}, {"dep", "Département", "Habitants"}),
    SansVides = Table.SelectRows(Ouvre, each [Département] <> null and [Département] <> ""),
    AvecDate = Table.AddColumn(SansVides, "Date", each #date(Number.From([Name]), 1, 1)),
    SansName = Table.RemoveColumns(AvecDate, {"Name"}),
    Types = Table.TransformColumnTypes(SansName, {{"dep", type text}, {"Département", type text}, {"Habitants", Int64.Type}, {"Date", type date}}),
    Propre = Table.TransformColumns(Types, {{"Département", Text.Trim, type text}})
in
    Propre
