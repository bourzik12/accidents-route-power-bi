// Requête : Départements
let
    Source = Population,
    Garde = Table.SelectColumns(Source, {"dep", "Département"}),
    Uniques = Table.Distinct(Garde, {"dep"}),
    AvecZone = Table.AddColumn(Uniques, "Zone", each if Text.Length([dep]) = 2 then "Métropole" else "Outre-mer", type text)
in
    AvecZone
