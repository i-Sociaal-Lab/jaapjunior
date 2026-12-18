---
gerelateerde_bedrijfsregels: [OP267]
gerelateerde_condities: []
gerelateerde_constraints: []
gerelateerde_invulinstructies: []
gerelateerde_technische_regels: [TR341]
gerelateerde_uitgangspunten: []
---

**IV081**

*Hoe moet het ProductTarief gevuld worden?*

De eenheid in de prestatie moet gelijk zijn aan de eenheid van de toewijzing. Voor die eenheid dient in het contract een tarief voor het betreffende product te zijn vastgelegd. Het producttarief in de prestatie wordt gevuld met dat betreffende tarief.

Alleen voor uren en minuten is er een uitzondering mogelijk. Gemeente en aanbieder kunnen een tariefeenheid per uur afgesproken hebben, terwijl gedeclareerd wordt in minuten. In dat geval wordt in de Prestatie het ProductTarief omgerekend naar een tarief per minuut (tarief delen door 60 minuten) en afgerond op 2 decimalen volgens de rekenkundige regels. Dit betekent dat 1,455 wordt afgerond naar 1,46 en dat 1,454 wordt afgerond naar 1,45.
Dit (afgeronde) tarief wordt in de Prestatie bij ProductTarief opgenomen, maar niet gebruikt voor de berekening van IngediendBedrag.
Het IngediendBedrag wordt als volgt bepaald: (contractuele uurtarief * aantal minuten) / 60. Dit bedrag wordt vervolgens afgerond op 2 decimalen (TR346).

## Gerelateerde bedrijfsregels

- OP267

## Gerelateerde condities

- Geen

## Gerelateerde constraints

- Geen

## Gerelateerde invulinstructies

- Geen

## Gerelateerde technische regels

- TR341

## Gerelateerde uitgangspunten

- Geen
