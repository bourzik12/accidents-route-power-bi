# Road accidents in France, 2022-2025: frequency and severity

A **Power BI** dashboard built on French open data: road accidents with casualties, and population.
Personal project, self-taught (second-year Master's student in Actuarial Science, University of Montpellier).

![Summary page of the report](images/synthese.jpg)

*The report is in French. The labels are translated [below](#reading-the-report).*

## The question

Case study: a motor insurer wants to know **where** the risk of a serious accident is highest, and **whether it is changing**.
Counting accidents is not enough: a department with more people will always have more of them. Accidents and deaths have to be divided by the population.

## The results (mainland France)

| | 2022 | 2023 | 2024 | 2025 | 4 years |
|---|---:|---:|---:|---:|---:|
| Accidents with casualties | 52,380 | 51,641 | 51,058 | 51,837 | 206,916 |
| Deaths | 3,267 | 3,167 | 3,193 | 3,263 | 12,890 |
| Accidents per 100,000 inhabitants, per year | 79.5 | 78.0 | 76.9 | 77.9 | 78.1 |
| Deaths per 100 accidents | 6.24 | 6.13 | 6.25 | 6.29 | 6.23 |
| Deaths per million inhabitants, per year | 49.6 | 47.9 | 48.1 | 49.0 | 48.6 |

Accidents outside built-up areas are 37% of all accidents but 68% of the deaths.
Five departments have more than 100 deaths per million inhabitants per year: Jura (118), Haute-Marne (113), Aude (104), Alpes-de-Haute-Provence (102) and Haute-Corse (101).

## The conclusion for the insurer

- **Finding.** In mainland France, the risk is not really falling: 49.6 deaths per million inhabitants in 2022, 49.0 in 2025.
- **Explanation.** An accident is more than 3 times as deadly outside built-up areas (11.3 deaths per 100 accidents, against 3.2). Five departments have more than 100 deaths per million inhabitants, with Jura first (118).
- **Recommendation.** Do not raise premiums on this report alone. First compare it with the insurer's own claims and with the distance driven: small departments have few deaths.

## The data

| Source | Content | Size |
|---|---|---:|
| [French Ministry of the Interior, ONISR](https://www.data.gouv.fr/datasets/bases-de-donnees-annuelles-des-accidents-corporels-de-la-circulation-routiere-annees-de-2005-a-2025) (French Open Licence, "Licence Ouverte") | accidents: 4 CSV files | 219,619 rows |
| same source | people involved: 4 CSV files | 504,014 rows |
| [Insee, population estimates](https://www.insee.fr/fr/statistiques/8721456) | inhabitants per department on 1 January: 1 Excel workbook, one sheet per year | 4 sheets used |

The original files are not copied here: the links lead to them. The file `accidents_route.pbix` already contains the imported data.

## The method

1. **Combine** the yearly files with Power Query. The identifier column does not have the same name every year.
2. **Clean**: empty rows, spaces, the codes `-1` and `N/A` that mean "not provided", decimal commas, dates rebuilt from three columns.
3. **Translate the codes** with the official documentation: area, time of day, severity.
4. **Check**: departments with no population, impossible coordinates, accidents that may have been recorded twice. Doubtful rows are listed, not deleted.
5. **Link** the tables, then write the DAX measures.

| Table | Linked to | By |
|---|---|---|
| Usagers (people involved) | Accidents | accident number |
| Accidents | Départements (departments) | department code |
| Accidents | Calendrier (calendar) | date |
| Population | Départements (departments) | department code |
| Population | Calendrier (calendar) | date |

## The limits

- Exposure is measured by the **number of inhabitants**, not by the distance driven. A department with a lot of through traffic looks riskier than it is.
- Small departments have **few deaths** (29 in four years in Lozère): their rank can change from one period to the next by chance.
- Only accidents **with casualties** known to the police are counted. Damage-only accidents, which are very common for an insurer, are not included.
- 1,935 accidents took place in territories that are not in the Insee file. They are left out of the rates.

## Reading the report

| In the report | In English |
|---|---|
| Synthèse | Summary |
| Constat, Explication, Conseil | Finding, Explanation, Recommendation |
| Fréquence | Accidents per 100,000 inhabitants, per year |
| Tués pour 100 accidents | Deaths per 100 accidents |
| Tués par million | Deaths per million inhabitants, per year |
| Métropole, Outre-mer | Mainland France, Overseas |
| Hors agglomération, En agglomération | Outside built-up areas, In built-up areas |

Numbers in the report use a decimal comma: 78,1 means 78.1.

## The files

- `accidents_route.pbix`: the full report (22 MB). Download it and open it with Power BI Desktop, free on Windows. It opens as is; to **refresh** the data, first replace `C:\mon_dossier` in the queries
- `requetes/`: the Power Query queries (replace `C:\mon_dossier` with your own folder)
- `mesures/mesures.dax`: the calendar table and the measures
- `images/synthese.jpg`: the summary page
