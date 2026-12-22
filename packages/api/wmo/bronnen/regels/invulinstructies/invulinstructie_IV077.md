---
code: IV077
titel: "*IV077*"
gerelateerde_bedrijfsregels: []
gerelateerde_condities: []
gerelateerde_constraints: []
gerelateerde_invulinstructies: []
gerelateerde_technische_regels: []
gerelateerde_uitgangspunten: []
---

**IV077**

*Hoe moet het maximaal te declareren volume berekend worden over de productperiode bij gebruik van de frequentie per week in de toewijzing voor de eenheid minuut, uur, stuks?*

De frequentie per week is niet 1-op-1 passend binnen de declaratieperiode maand. Hierdoor zijn bij de omrekening naar een maximaal te declareren volume binnen de productperiode aanvullende afspraken noodzakelijk, zodat het volume in de prestatie gecontroleerd kan worden. Afhankelijk van de uitvoeringsvarianten zijn hiervoor verschillende rekenmethoden opgesteld. (voor het vullen van het volume in de prestatie bij toewijzingen met frequentie week, zie IV076)

Stappen
Stap 1: Bepaal de uitvoeringsvariant van de toewijzing, inspanningsgericht of outputgericht.
Stap 2: bereken eerst het max. te declareren volume binnen productperiode. 
Stap 3: bereken of hetgeen geleverd is binnen dit max. te declareren volume binnen productperiode past.
Stap 4: bereken of alles wat gedeclareerd is ook is toegestaan binnen de toewijzing.

Rekenmethode inspanningsgerichte bij toewijzing met frequentie per week.
Het maximale te declareren volume wordt bepaald op basis van het aantal (eventueel gebroken) kalenderweken dat binnen de productperiode ligt, binnen de toewijzing. Dit aantal wordt vermenigvuldigd met het volume uit de toewijzing. Voor het bepalen van het aantal kalenderweken, worden de weeknummers geteld van de productperiode.
Dit resulteert bij een productperiode van een volledige maand in 4, 5 of 6 maal het weekvolume.
Echter indien de toewijzing een Product uit de Wmo Productcategorie 01 (huishoudelijke hulp, HH) betreft, dan wordt het maximale volume bepaald door standaard 6 maal het weekvolume uit de toewijzing te nemen.
Om te voorkomen dat deze rekenmethode resulteert in meer ruimte dan totaal toegewezen is, moet het totaal volume over alle ingediende prestatieregels ook gecontroleerd worden tegen het maximale volume over de toewijzingsperiode.

Rekenmethode Outputgerichte toewijzing met frequentie per week.
Het maximale volume van de productperiode wordt bepaald op basis van het aantal zondagen dat binnen de productperiode ligt (plus 1 indien in die productperiode de laatste zondag van de toewijzing ligt en de einddatum van de toewijzing geen zondag is). Dit aantal wordt vermenigvuldigd met het volume uit de toewijzing.

Voorbeeld bij inspanningsgerichte toewijzing:
Cliënt heeft een toewijzing voor 3 uur per week met ingangsdatum 7-10-2025 en einddatum 30-12-2025
Bepaal het aantal kalenderweken in de productperiode.
- Oktober  2025 : 4 (week 41 t/m 44)
- November 2025: 5 (week 44 t/m 48)
- December 2025: 5 (week 48 t/m 52,01)
Maximaal volume per productperiode: Vermenigvuldig het aantal kalenderweken per productperiode met het toegewezen volume per week:
- Oktober  2025: 12 uur (4 weken x 3 uur)
- November 2025: 15 uur (5 weken x 3 uur)
- December 2025: 15 uur (5 weken x 3 uur)
Maximaal volume over de toewijzingsperiode: tel het aantal weken (eventueel gebroken) binnen de toewijzing en vermenigvuldig dit met het volume uit de toewijzing:
- 07-10-2025 t/m 30-12-2025 = week 41 t/m week 52 + 1 = 13 weken,  13 weken x 3 uur (volume uit de toewijzing) = 39 uur
Het maximale volume over de toewijzingsperiode is 39 uur

Voorbeeld 1 bij Outputgerichte toewijzing:
Cliënt heeft een toewijzing voor 300 euro per week met ingangsdatum 01-10-2025 en einddatum 31-12-2025
Het aantal zondagen in de productperiodes:
- Oktober  2025: 07-10 t/m 31-10 -> telt 3 zondagen
- November 2025: 1-11 t/m 30-11 -> telt 5 zondagen
- December 2025: 1-12 t/m 31-12 -> telt 4 zondagen. Daar wordt een weekvolume bijgeteld, omdat de einddatum van de toewijzing niet op zondag is.
Maximaal volume per productperiode: Het aantal zondagen vermenigvuldigd met het volume uit de toewijzing (evt. vermeerderd met een extra weekvolume):
- Oktober  2025: 3 zondagen : 3 x weekvolume (300 euro) = 900 euro
- November 2025: 4 zondagen: 5 x weekvolume (300 euro) = 1500 euro
- December 2025: 4 zondagen + 1 weekvolume: 5 x weekvolumes (300 euro) = 1500 euro

Voorbeeld 2 bij Outputgerichte toewijzing:
Cliënt heeft een toewijzing voor 300 euro per week met ingangsdatum 07-07-2025 en einddatum 05-09-2025
Het aantal zondagen in de productperiodes:
- Juli:    07-07 t/m 31-07 -> telt 3 zondagen
- Augustus: 1-08 t/m 31-08 -> telt 5 zondagen
 1-08 t/m 31-08 -> telt 5 zondagen. Daar wordt een weekvolume bijgeteld, omdat de einddatum van de toewijzing niet op zondag is, de laatste zondag van de toewijzing 31 augustus is.
  
Maximaal volume per productperiode: Het aantal zondagen vermenigvuldigd met het volume uit de toewijzing (evt. vermeerderd met een extra weekvolume):
- Juli 3 zondagen : 3 x weekvolume (300 euro) = 900 euro
- Augustus 5 zondagen + 1 weekvolume: 6 x weekvolumes (300 euro) = 1800 euro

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

