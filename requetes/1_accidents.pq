// Requête : Accidents
let
    Source = Folder.Files("C:\mon_dossier\donnees\accidents"),
    Fichiers = Table.SelectRows(Source, each [Extension] = ".csv"),
    Lire = (f) => Table.PromoteHeaders(Csv.Document(f, [Delimiter = ";", Encoding = 65001])),
    MemeTitre = (t) => Table.RenameColumns(t, {{"Accident_Id", "Num_Acc"}}, MissingField.Ignore),
    Lu = Table.AddColumn(Fichiers, "t", each MemeTitre(Lire([Content]))),
    Garde = Table.SelectColumns(Lu, {"t"}),
    Empile = Table.ExpandTableColumn(Garde, "t", {"Num_Acc", "jour", "mois", "an", "hrmn", "lum", "dep", "com", "agg", "adr", "lat", "long"}),
    #"Type modifié" = Table.TransformColumnTypes(Empile,{{"Num_Acc", type text}, {"jour", type text}, {"mois", type text}, {"an", type text}, {"hrmn", type text}, {"lum", type text}, {"dep", type text}, {"com", type text}, {"agg", type text}, {"adr", type text}, {"lat", type text}, {"long", type text}}),
    #"Lignes filtrées" = Table.SelectRows(#"Type modifié", each [Num_Acc] <> null and [Num_Acc] <> ""),
    #"Espaces supprimés" = Table.TransformColumns(#"Lignes filtrées",{{"long", Text.Trim, type text}, {"lat", Text.Trim, type text}, {"adr", Text.Trim, type text}, {"lum", Text.Trim, type text}}),
    #"Valeur remplacée" = Table.ReplaceValue(#"Espaces supprimés","N/A",null,Replacer.ReplaceValue,{"adr"}),
    #"Personnalisée ajoutée" = Table.AddColumn(#"Valeur remplacée", "Date", each #date(Number.From([an]), Number.From([mois]), Number.From([jour]))),
    #"Personnalisée ajoutée1" = Table.AddColumn(#"Personnalisée ajoutée", "Lieu", each if [agg] = "1" then "Hors agglomération" else "En agglomération"),
    #"Personnalisée ajoutée2" = Table.AddColumn(#"Personnalisée ajoutée1", "Moment", each if [lum] = "1" then "Jour"
else if [lum] = "2" then "Aube ou crépuscule"
else if [lum] = "-1" then null
else "Nuit"),
    #"Type modifié1" = Table.TransformColumnTypes(#"Personnalisée ajoutée2",{{"Date", type date}, {"Lieu", type text}, {"Moment", type text}}),
    #"Type modifié avec paramètres régionaux" = Table.TransformColumnTypes(#"Type modifié1", {{"lat", type number}}, "fr-FR"),
    #"Type modifié avec paramètres régionaux1" = Table.TransformColumnTypes(#"Type modifié avec paramètres régionaux", {{"long", type number}}, "fr-FR"),
    #"Colonnes supprimées" = Table.RemoveColumns(#"Type modifié avec paramètres régionaux1",{"jour", "mois", "lum", "agg"}),
    #"Type modifié2" = Table.TransformColumnTypes(#"Colonnes supprimées",{{"an", Int64.Type}})
in
    #"Type modifié2"
