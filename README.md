# Accidents de la route en France, 2022-2025 : fréquence et gravité

Tableau de bord **Power BI** construit sur les données publiques des accidents corporels et de la population.
Projet personnel, réalisé en autoformation (M2 Actuariat, Université de Montpellier).

![Page de synthèse du rapport](images/synthese.jpg)

## La question

Cas d'étude : un assureur auto veut savoir **où** le risque d'accident grave est le plus élevé, et **s'il évolue**.
Compter les accidents ne suffit pas : un département peuplé en a forcément plus. Il faut rapporter les accidents et les tués à la population.

## Les résultats (France métropolitaine)

| | 2022 | 2023 | 2024 | 2025 | 4 ans |
|---|---:|---:|---:|---:|---:|
| Accidents corporels | 52 380 | 51 641 | 51 058 | 51 837 | 206 916 |
| Tués | 3 267 | 3 167 | 3 193 | 3 263 | 12 890 |
| Accidents pour 100 000 habitants, par an | 79,5 | 78,0 | 76,9 | 77,9 | 78,1 |
| Tués pour 100 accidents | 6,24 | 6,13 | 6,25 | 6,29 | 6,23 |
| Tués par million d'habitants, par an | 49,6 | 47,9 | 48,1 | 49,0 | 48,6 |

Les accidents hors agglomération font 37 % des accidents et 68 % des tués.
Les cinq départements au-dessus de 100 tués par million d'habitants et par an sont le Jura (118), la Haute-Marne (113), l'Aude (104), les Alpes-de-Haute-Provence (102) et la Haute-Corse (101).

## La conclusion pour l'assureur

- **Constat.** En métropole, le risque ne baisse pas vraiment : 49,6 tués par million d'habitants en 2022, 49,0 en 2025.
- **Explication.** Un accident est plus de 3 fois plus grave hors agglomération (11,3 tués pour 100 accidents, contre 3,2). Cinq départements dépassent 100 tués par million d'habitants, dont le Jura (118).
- **Conseil.** Ne pas augmenter le tarif sur ce seul rapport. Comparer d'abord avec les sinistres de l'assureur et les kilomètres parcourus : les petits départements comptent peu de tués.

## Les données

| Source | Contenu | Volume |
|---|---|---:|
| [Ministère de l'Intérieur, ONISR](https://www.data.gouv.fr/datasets/bases-de-donnees-annuelles-des-accidents-corporels-de-la-circulation-routiere-annees-de-2005-a-2025) (Licence Ouverte) | accidents : 4 fichiers CSV | 219 619 lignes |
| même source | usagers : 4 fichiers CSV | 504 014 lignes |
| [Insee, estimations de population](https://www.insee.fr/fr/statistiques/8721456) | habitants par département au 1er janvier : 1 classeur Excel, une feuille par année | 4 feuilles utilisées |

Les fichiers d'origine ne sont pas copiés ici : les liens y mènent. Le fichier `accidents_route.pbix` contient les données déjà importées.

## La méthode

1. **Réunir** les fichiers annuels avec Power Query. La colonne d'identifiant n'a pas le même titre tous les ans.
2. **Nettoyer** : lignes vides, espaces, codes `-1` et `N/A` qui veulent dire « non renseigné », décimales à virgule, dates reconstruites à partir de trois colonnes.
3. **Traduire les codes** à l'aide de la notice : lieu, moment de la journée, gravité.
4. **Contrôler** : départements sans population, coordonnées impossibles, accidents peut-être enregistrés deux fois. Les lignes douteuses sont listées, pas effacées.
5. **Relier** les tables, puis écrire les mesures DAX.

| Table | Reliée à | Par |
|---|---|---|
| Usagers | Accidents | numéro d'accident |
| Accidents | Départements | code du département |
| Accidents | Calendrier | date |
| Population | Départements | code du département |
| Population | Calendrier | date |

## Les limites

- L'exposition est mesurée par le **nombre d'habitants**, pas par les kilomètres parcourus. Un département traversé par beaucoup de trafic paraît plus risqué.
- Les petits départements ont **peu de tués** (29 en quatre ans en Lozère) : leur rang peut changer d'une période à l'autre par hasard.
- Seuls les accidents **corporels** connus des forces de l'ordre sont comptés. Les accidents matériels, très nombreux pour un assureur, n'y sont pas.
- 1 935 accidents ont eu lieu dans des territoires absents du fichier de l'Insee. Ils ne sont pas dans les taux.

## Les fichiers

- `accidents_route.pbix` : le rapport complet (22 Mo), à télécharger puis à ouvrir avec Power BI Desktop, gratuit sous Windows. Il s'ouvre sans rien changer ; pour **actualiser** les données, remplacer d'abord `C:\mon_dossier` dans les requêtes
- `requetes/` : les requêtes Power Query (remplacer `C:\mon_dossier` par son propre dossier)
- `mesures/mesures.dax` : la table Calendrier et les mesures
- `images/synthese.jpg` : la page de synthèse
