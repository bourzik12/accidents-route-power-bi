// Requête : Usagers
let
    Source = Folder.Files("C:\mon_dossier\donnees\usagers"),
    Fichiers = Table.SelectRows(Source, each [Extension] = ".csv"),
    Lire = (f) => Table.PromoteHeaders(Csv.Document(f, [Delimiter = ";", Encoding = 65001])),
    Lu = Table.AddColumn(Fichiers, "t", each Lire([Content])),
    Garde = Table.SelectColumns(Lu, {"t"}),
    Empile = Table.ExpandTableColumn(Garde, "t", {"Num_Acc", "id_usager", "grav"}),
    #"Type modifié" = Table.TransformColumnTypes(Empile,{{"Num_Acc", type text}, {"id_usager", type text}, {"grav", type text}}),
    #"Lignes filtrées" = Table.SelectRows(#"Type modifié", each [Num_Acc] <> null and [Num_Acc] <> ""),
    #"Espaces supprimés" = Table.TransformColumns(#"Lignes filtrées",{{"grav", Text.Trim, type text}}),
    #"Personnalisée ajoutée" = Table.AddColumn(#"Espaces supprimés", "Gravité", each if [grav] = "1" then "Indemne"
else if [grav] = "2" then "Tué"
else if [grav] = "3" then "Hospitalisé"
else if [grav] = "4" then "Blessé léger"
else null),
    #"Type modifié1" = Table.TransformColumnTypes(#"Personnalisée ajoutée",{{"Gravité", type text}}),
    #"Colonnes supprimées" = Table.RemoveColumns(#"Type modifié1",{"grav"})
in
    #"Colonnes supprimées"
