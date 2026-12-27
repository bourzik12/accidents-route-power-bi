// Requête : Sans population
let
    Source = Table.NestedJoin(Accidents, {"dep"}, Départements, {"dep"}, "Départements", JoinKind.LeftAnti),
    #"Lignes groupées" = Table.Group(Source, {"dep"}, {{"Nombre", each Table.RowCount(_), Int64.Type}})
in
    #"Lignes groupées"
