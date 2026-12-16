---
title: "Handreiking trajectfinanciering in iWmo 3.1 en iJw 3.1"
document_type: "handreiking"
domains:
  - iWmo
  - iJw
releases:
  - "iWmo 3.1"
  - "iJw 3.1"
publication_date: "2022-01-10"
document_version: "1.0"
source: "Handreiking-trajectfinanciering-in-iWmo-3.1-en-iJw-3.1.pdf"
source_organisation: "Zorginstituut Nederland"
source_team: "Team Informatiestandaarden"
status: "definitieve versie"
---

# Handreiking trajectfinanciering in iWmo 3.1 en iJw 3.1

**Datum:** 10 januari 2022  
**Versie:** 1.0 – definitieve versie  
**Uitgever:** Zorginstituut Nederland, Team Informatiestandaarden

## Doel en reikwijdte

Deze handreiking beschrijft de landelijke werkwijze voor trajectfinanciering in de informatiestandaarden iWmo 3.1 en iJw 3.1.

De werkwijze bij trajectfinanciering in release 3.1 is niet gewijzigd ten opzichte van de werkwijze bij release 3.0.

## Over trajectfinanciering

Met trajectfinanciering wordt in deze handreiking de mogelijkheid bedoeld om de financiering van een traject of arrangement in twee delen op te splitsen. Gemeente en aanbieder spreken af dat een bepaald percentage bij de start van het traject of arrangement mag worden gedeclareerd en het restant wanneer het traject of arrangement volgens het afgesproken resultaat is beëindigd.

In ieder geval wordt van tevoren tussen gemeente en aanbieder afgesproken hoeveel procent van het bedrag op welk moment mag worden gedeclareerd. Deze declaraties vormen samen uiteindelijk 100% van de afgesproken prijs voor het traject of arrangement.

## Doel van de handreiking

Trajectfinanciering wordt in het iWmo- en iJw-berichtenverkeer op veel verschillende manieren toegepast. Het werkveld heeft de wens uitgesproken om deze variaties te beperken, zodat de complexiteit wordt verminderd.

Het doel van deze handreiking is om één landelijke werkwijze te hebben voor partijen die gebruikmaken van trajectfinanciering. Hiermee wordt voorkomen dat aanbieders en softwareleveranciers met meerdere varianten rekening moeten houden.

Wanneer iedereen op dezelfde manier omgaat met trajectfinanciering, worden de administratieve lasten en de complexiteit verminderd. Hierdoor wordt de kans op fouten kleiner.

## Het nut van landelijke afspraken over samenwerking in het administratieve proces

De informatiestandaarden iWmo en iJw zijn landelijke afspraken over samenwerking in het administratieve proces. Ze zijn ontwikkeld om beleidsonafhankelijk te werken.

Net als iWlz geven iWmo en iJw een kader dat de inhoudelijke beleidsvrijheid niet raakt, maar wel zorgt voor eenduidigheid in het administratieve proces en voor duidelijke bedrijfsafspraken.

In de ministeriële regeling is het gebruik van de informatiestandaarden iWmo en iJw verplicht gesteld met ingang van de dag volgend op de publicatie van de ministeriële regeling. De publicatiedatum was 25 juli 2019.

### Hoe gebruikt u informatiestandaarden?

- Maak in de hele organisatie duidelijk dat landelijke afspraken bestaan over samenwerking in het administratieve proces en dat deze zijn vastgelegd in de standaarden iWmo en iJw.
- Betrek daarbij collega's van beleid, inkoop, financiële administratie, control en informatiemanagement.
- Zorg ervoor dat de landelijke afspraken meegenomen worden in het beleids- en inkoopproces.

## Werkwijze trajectfinanciering in iWmo 3.1 en iJw 3.1

### Beschrijving van de werkwijze

Het gaat om één traject of arrangement dat in delen wordt gedeclareerd. Op welke momenten de aanbieder welke delen mag declareren, wordt buiten het berichtenverkeer om vastgelegd in (contract)afspraken tussen gemeente en aanbieder.

Het kan hierbij gaan om:

- **Een vaste prijs:** voor het betreffende traject of arrangement geldt een vaste prijs, onafhankelijk van de cliënt.
- **Een variabele prijs:** voor het betreffende traject of arrangement geldt een maatwerkprijs voor de betreffende cliënt.

Om een arrangement in delen te kunnen declareren, wordt een **Toewijzing in euro's** afgegeven. De declaraties worden vervolgens ook in euro's ingediend. Dit wordt zowel bij trajecten of arrangementen met een vaste prijs als bij trajecten of arrangementen met een variabele prijs toegepast.

### Voorbeeld: 70% aan het begin en 30% aan het eind

In het voorbeeld van trajectfinanciering hebben gemeente en aanbieder afgesproken dat 70% aan het begin van het traject of arrangement mag worden gedeclareerd en 30% aan het eind.

De handreiking verwijst voor de notatie van de voorbeeldberichten naar het document *Casusbeschrijvingen iWmo 3.1 en iJw 3.1*.

#### 1. Toewijzing (bericht 301)

De gemeente geeft een toewijzing in euro's af voor het traject of arrangement.

| Gegeven | Waarde |
|---|---:|
| Toewijzingnummer | 5627 |
| Productcategorie | 50 |
| Productcode | 50A09 |
| Ingangsdatum toegewezen product | 10-07-2022 |
| Einddatum toegewezen product | 09-04-2023 |
| Volume | 9750,00 |
| Eenheid | 83 (euro's) |
| Frequentie | 6 (totaal binnen geldigheidsduur beschikking) |

#### 2. Declaratie aan het begin van het traject of arrangement (bericht 323)

De aanbieder declareert aan het begin van het traject of arrangement 70% van het toegewezen bedrag.

| Gegeven | Waarde |
|---|---:|
| Declaratienummer | QR234 |
| Declaratieperiode begindatum | 01-07-2022 |
| Declaratieperiode einddatum | 31-07-2022 |
| Declaratie dagtekening | 05-08-2022 |
| Totaal ingediend bedrag | 6825,00 |
| DebetCredit totaal ingediend bedrag | D |

**Prestatie**

| Gegeven | Waarde |
|---|---:|
| Productreferentie | BZ345 |
| Toewijzingnummer | 5627 |
| Productcategorie | 50 |
| Productcode | 50A09 |
| Productperiode begindatum | 10-07-2022 |
| Productperiode einddatum | 31-07-2022 |
| Geleverd volume | 6825,00 |
| Eenheid | 83 (euro's) |
| Tarief | Niet ingevuld in het voorbeeld |
| Ingediend bedrag | 6825,00 |
| DebetCredit ingediend bedrag | D |

#### 3. Declaratie-antwoordbericht na de eerste declaratie (bericht 325)

De gemeente stuurt binnen 10 werkdagen een declaratie-antwoordbericht in reactie op de declaratie van de aanbieder.

| Gegeven | Waarde |
|---|---:|
| Retourcode (eerste vermelding) | 0200 |
| Declaratienummer | QR234 |
| Totaal ingediend bedrag | 6825,00 |
| DebetCredit totaal ingediend bedrag | D |
| Totaal toegekend bedrag | 6825,00 |
| DebetCredit totaal toegekend bedrag | D |
| Retourcode (tweede vermelding) | 8001 |

#### 4. Declaratie aan het eind van het traject of arrangement (bericht 323)

De aanbieder declareert aan het eind van het traject of arrangement de resterende 30% van het toegewezen bedrag.

| Gegeven | Waarde |
|---|---:|
| Declaratienummer | QR567 |
| Declaratieperiode begindatum | 01-04-2023 |
| Declaratieperiode einddatum | 30-04-2023 |
| Declaratie dagtekening | 05-05-2023 |
| Totaal ingediend bedrag | 2925,00 |
| DebetCredit totaal ingediend bedrag | D |

**Prestatie**

| Gegeven | Waarde |
|---|---:|
| Productreferentie | BZ567 |
| Toewijzingnummer | 5627 |
| Productcategorie | 50 |
| Productcode | 50A09 |
| Productperiode begindatum | 01-04-2023 |
| Productperiode einddatum | 09-04-2023 |
| Geleverd volume | 2925,00 |
| Eenheid | 83 (euro's) |
| Tarief | Niet ingevuld in het voorbeeld |
| Ingediend bedrag | 2925,00 |
| DebetCredit ingediend bedrag | D |

#### 5. Declaratie-antwoordbericht na de einddeclaratie (bericht 325)

De gemeente stuurt binnen 10 werkdagen een declaratie-antwoordbericht in reactie op de declaratie van de aanbieder.

| Gegeven | Waarde |
|---|---:|
| Retourcode (eerste vermelding) | 0200 |
| Declaratienummer | QR567 |
| Totaal ingediend bedrag | 2925,00 |
| DebetCredit totaal ingediend bedrag | D |
| Totaal toegekend bedrag | 2925,00 |
| DebetCredit totaal toegekend bedrag | D |
| Retourcode (tweede vermelding) | 8001 |

## Betrokken bedrijfsregels en invulinstructies

De handreiking noemt de volgende bedrijfsregels en invulinstructies als betrokken bij trajectfinanciering:

| Code | Omschrijving volgens de handreiking |
|---|---|
| OP264 | Voor ondersteuningsproducten met een outputgerichte werkwijze wordt vastgesteld op welk moment gedeclareerd wordt. |
| OP267 | De aanbieder declareert in een eenheid die aansluit bij de toewijzing. |
| OP304 | Een declaratie-antwoordbericht bevat alleen detailinformatie over cliënten waarvan berichtklassen zijn afgekeurd. |
| IV024 | Hoe moeten bedragen worden gevuld? |
| IV042 | Hoe moet de omvang van te leveren of geleverde ondersteuning gevuld worden? |
| IV075 | Hoe moeten productgegevens gevuld worden? |
| IV087 | Hoe wordt een declaratie-antwoordbericht opgesteld? |
| IV089 | Hoe moet ProductPeriode gevuld worden? |

## Contactgegevens uit de handreiking

**Zorginstituut Nederland**  
Team Informatiestandaarden

- Telefoon: (020) 797 89 48
- E-mail: info@istandaarden.nl
- Website: www.istandaarden.nl

**Bezoekadres**  
Willem Dudokhof 1  
1112 ZA Diemen

**Postadres**  
Postbus 320  
1110 AH Diemen

## Versiebeheer

| Versie | Datum | Toelichting |
|---|---|---|
| 1.0 | 10 januari 2022 | Definitieve versie |

## Bron en afbakening

Dit Markdown-bestand is een omzetting van de handreiking *Trajectfinanciering in iWmo 3.1 en iJw 3.1*, versie 1.0, van 10 januari 2022.

De inhoud beschrijft de werkwijze zoals die in deze handreiking voor release 3.1 is vastgelegd. De genoemde bedrijfsregels en invulinstructies zijn in de bron alleen met code en korte omschrijving opgenomen; de volledige teksten en eventuele actuele versies daarvan zijn geen onderdeel van deze handreiking.
