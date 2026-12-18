---
code: IV097
titel: "*IV097*"
gerelateerde_bedrijfsregels: []
gerelateerde_condities: []
gerelateerde_constraints: []
gerelateerde_invulinstructies: []
gerelateerde_technische_regels: []
gerelateerde_uitgangspunten: []
---

**IV097**

*Hoe wordt ReferentieAanbieder gevuld in een ToegewezenProduct?*

De ReferentieAanbieder wordt alleen gevuld wanneer een toewijzing wordt gestuurd als direct gevolg van een verzoek om toewijzing of een verzoek om wijziging.

Als een nieuwe of gewijzigde toewijzing wordt gestuurd op initiatief van de gemeente wordt ReferentieAanbieder niet gevuld, ook niet als in een eerder bericht ToegewezenProduct (met hetzelfde ToewijzingNummer) wel een gevuld element ReferentieAanbieder had.

Voorbeeld:

Na een verzoek om toewijzing wordt als gevolg daarvan een ToegewezenProduct gestuurd, deze bevat dan ReferentieAanbieder. Na verloop van tijd stuurt de gemeente op haar initiatief een gewijzigde ToegewezenProduct, bijvoorbeeld met een Einddatum ingevuld. Deze gewijzigde toewijzing heeft dan geen ReferentieAanbieder omdat het geen direct gevolg van een verzoek is.

Bij een verzoek om toewijzing heeft ieder gevraagd product een apart ReferentieAanbieder. Bij de ToegewezenProducten die als direct gevolg van deze aanvraag worden gestuurd krijgt elk ToegewezenProduct de ReferentieAanbieder uit het overeenkomstige gevraagde product.

Bij een verzoek om wijziging gaat het om een samenhangend geheel met 1 ReferentieAanbieder voor alle wijzigingen en/of extra producten.

In het toewijzingbericht dat als gevolg van dit verzoek wordt gestuurd krijgen alle producten dezelfde ReferentieAanbieder in ToegewezenProduct.

Voorbeeld:

Er lopen twee toegewezen producten:

- ToewijzingNummer 345001, Product A, Ingangsdatum 1 januari 2026, einddatum 31 december 2026
- ToewijzingNummer 345002, Product B, Ingangsdatum 1 januari 2026, einddatum 31 december 2026

Er wordt een verzoek om wijziging gestuurd om de toewijzing van Product B te verlengen met een half jaar t/m 30 juni 2027, met ReferentieAanbieder 667788 (NB: beide producten moeten opgenomen worden in het verzoek om wijziging.)

Als de gemeente dit verzoek honoreert dan wordt een toewijzing gestuurd met beide ToegewezenProducten (conform regel OP087) met beiden dezelfde ReferentieAanbieder:

- ToewijzingNummer 345001, Product A, Ingangsdatum 1 januari 2026, einddatum 31 december 2026, Referentieaanbieder 667788
- ToewijzingNummer 345002, Product B, Ingangsdatum 1 januari 2026, einddatum 30 juni 2027, Referentieaanbieder 667788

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

