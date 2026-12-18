---
code: IV075
titel: "*IV075*"
gerelateerde_bedrijfsregels: []
gerelateerde_condities: []
gerelateerde_constraints: []
gerelateerde_invulinstructies: []
gerelateerde_technische_regels: []
gerelateerde_uitgangspunten: []
---

**IV075**

*Hoe moeten productgegevens gevuld worden?*

Welke productcodes gebruikt mogen worden in het berichtenverkeer is afhankelijk van bilaterale afspraken. Er is een landelijke codelijst 021 - PRODUCTCODE beschikbaar. Gemeente en aanbieder leggen in de contractafspraken vast of deze codelijst gebruikt wordt. Het is ook mogelijk dat gemeenten een eigen productcodelijst gebruiken.

*Bij het aanvragen van een product via een VOT of een VOW wordt Product in AangevraagdProduct (VOT) of NieuwProduct (VOW) gevuld afhankelijk van de gewenste toewijzingsvariant:

- Bij het aanvragen van een specifieke toewijzing moet zowel de productcategorie als de productcode gevuld worden.
- Bij het aanvragen van aspecifieke toewijzingen moet alleen de productcategorie gevuld zijn.
- Bij het aanvragen van generieke toewijzingen is het product leeg, de productcategorie en de productcode zijn niet gevuld.*

*Voor het vullen van het Product in Startberichten en Stopberichten (bij inspannings- en outputgerichte uitvoeringsvariant) en Declaratieberichten is de vulling afhankelijk van ToegewezenProduct in de bijbehorende Toewijzing*

*In een Startbericht (305) of Stopbericht (307) wordt altijd hetzelfde zorg- of ondersteuningsproduct opgenomen zoals meegegeven in het Toewijzingsbericht (301).

- Bij specifieke toewijzingen moet in het Startbericht en Stopbericht zowel de productcategorie als de productcode gevuld worden.
- Bij aspecifieke toewijzingen moet in het Startbericht en Stopbericht alleen de productcategorie gevuld zijn.
- Bij generieke toewijzingen is het product leeg, de productcategorie en de productcode zijn niet gevuld.*

*In een Declaratiebericht (323) wordt altijd een productcategorie en productcode gevuld.*

- Aspecifieke toewijzing. Indien in ToegewezenProduct alleen een productcategorie is gevuld, wordt deze productcategorie overgenomen en wordt een bij de toegewezen productcategorie behorende productcode (volgens de productcodelijst die gebruikt moet worden) gevuld. Dit betekent dat op 1 toewijzingsnummer, toegewezen categorie meerdere prestaties voor dezelfde periode kunnen volgen indien meerdere producten van dezelfde productcategorie zijn geleverd.
- Generieke toewijzing met maximaal budget. Indien in ToegewezenProduct de productcategorie en productcode niet gevuld zijn dan wordt de productcategorie en productcode gevuld behorend bij de levering (gebaseerd op de productcodelijst die gebruikt moet worden). Dit betekent dat op 1 toewijzingsnummer meerdere prestatieregels voor dezelfde periode kunnen volgen indien meerdere producten uit dezelfde of verschillende productcategorieën zijn geleverd.

## Gerelateerde Bedrijfsregels
- Geen

## Gerelateerde Condities
- Geen

## Gerelateerde Constraints
- Geen

## Gerelateerde Invulinstructies
- Geen

## Gerelateerde Technische Regels
- Geen

## Gerelateerde Uitgangspunten
- Geen

