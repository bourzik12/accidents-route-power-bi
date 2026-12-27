// Requête : A vérifier
let
    Faux = Table.SelectRows(Accidents, each
        ([dep] = "976" and ([lat] > -12 or [long] < 44))
        or (Text.Length([dep]) = 2 and ([lat] < 41 or [lat] > 51.5 or [long] < -5.5 or [long] > 10))),
    GPS = Table.AddColumn(Faux, "Problème", each "coordonnées impossibles", type text),
    SansCommune = Table.AddColumn(Table.SelectRows(Accidents, each [com] = "N/C"), "Problème", each "commune absente", type text),
    Groupes = Table.Group(Accidents, {"Date", "hrmn", "dep", "com", "adr", "lat", "long"},
        {{"Nb", each Table.RowCount(_), Int64.Type}, {"Num_Acc", each Text.Combine([Num_Acc], " et "), type text}}),
    Jumeaux = Table.AddColumn(Table.SelectRows(Groupes, each [Nb] > 1), "Problème", each "même minute, même adresse, même point", type text),
    Tout = Table.Combine({GPS, SansCommune, Jumeaux}),
    Colonnes = Table.SelectColumns(Tout, {"Num_Acc", "Date", "hrmn", "dep", "com", "adr", "lat", "long", "Problème"})
in
    Colonnes
