# Overzicht codelijsten iWmo

## Definitie

Overzicht van codelijsten die in de WMO-kennisbank van JaapJunior zijn opgenomen. De lijsten worden gebruikt bij validatie, codering, retourmeldingen en functionele duiding van het iWmo-berichtenverkeer.

Dit overzicht is een wegwijzer naar de afzonderlijke codelijstdocumenten. De inhoud van een afzonderlijke codelijst is altijd leidend voor de betekenis en waarden van codes.

---

## Metadata

| Veld | Waarde |
|---|---|
| Domein | iWmo |
| Type | Overzicht codelijsten |
| Gebruik | AI-chatbot / RAG / documentatie |
| Formaat | Markdown / JSON |
| Doel | Semantische zoekbaarheid en functionele ondersteuning |
| Bron | https://informatiemodel.istandaarden.nl/informatiemodel/iwmo/3.2/codelijsten/ |

---

## Codelijsten

De bestandsnamen hieronder zijn gecontroleerd aan de hand van de bestanden die op dit moment in `packages/api/wmo/bronnen/codelijsten/` aanwezig zijn.

| Code | Naam | Beschrijving | Bestand |
|---|---|---|---|
| Fo01 | Foutcodelijst | Foutcodes die kunnen optreden binnen het berichtenverkeer. Raadpleeg de bron voor de precieze reikwijdte en betekenis. | `Fo01_Foutcodelijst.md` |
| CBS_Gemeentecodes | Gemeentecodes | Gemeentecodes volgens de opgenomen CBS-codelijst. | `CBS_Gemeentecodes.md` |
| COD002VEKTIS | Berichtcode | Berichtcode volgens de Vektis-standaard. | `COD002VEKTIS_Berichtcode.md` |
| COD032 | Land | Identificatie van een land of gebiedsdeel. | `COD032_Land.json` |
| COD043 | Indicatie debet/credit | Gecodeerde aanduiding voor debet of credit. | `COD043_Indicatie_debet_credit.md` |
| COD046 | Geslacht | Gecodeerde aanduiding van geslacht. | `COD046_Geslacht.md` |
| COD170 | Datumgebruik | Codering voor het aangeven van een onbekend deel van een datum. | `COD170_Datumgebruik.md` |
| COD260 | Ja of nee | Gecodeerde aanduiding voor ja of nee. | `COD260_Ja_of_nee.md` |
| COD327 | Code verwijzer | Aanduiding van de aard van de (zelf)verwijzer. | `COD327_Code_verwijzer.md` |
| COD467 | Status aanlevering | Indicatie over de status van informatie in de berichtklasse. | `COD467_Status_aanlevering.md` |
| COD472 | Soort relatie | Aanduiding van de relatie van een persoon ten opzichte van de cliënt. | `COD472_Soort_relatie.md` |
| COD700 | Naamgebruik | Gecodeerde aanduiding van naamgebruik. | `COD700_Naamgebruik.md` |
| COD747 | Communicatievorm | Gecodeerde aanduiding van de bijzondere communicatievorm. | `COD747_Communicatievorm.md` |
| COD757 | Soort adres | Nadere typering van een adres. | `COD757_Soort_adres.md` |
| Foutcodelijst VECOZO | Aanvullende foutcodelijst | Aanvullende foutinformatie volgens het opgenomen VECOZO-document. Raadpleeg het bronbestand voor de precieze inhoud. | `Foutcodelijst_Vecozo.md` |
|20220105-indeling-categorien-hulpmiddelen-iWmo | hulpmiddelen | standaard hulpmiddelenlijst| 20220105-indeling-categorien-hulpmiddelen-iWmo.md |
| WMO002 | Reden wijziging toewijzing | Reden waarom een Wmo-toewijzing wordt gewijzigd. | `WMO002_Reden_wijziging toewijzing.md` |
| WMO020 | Productcategorie | Gecodeerde aanduiding van een productcategorie binnen de Wmo. | `WMO020_Productcategorie.md` |
| WMO588 | Reden beëindiging | Reden voor beëindiging van Wmo-ondersteuning. | `WMO588_Reden_beeindiging.md` |
| NUM061 | Aanduiding woonadres | Aanduiding voor adressen zonder gebruikelijke straatnaam- en huisnummeraanduiding. | `NUM061_Aanduiding_woonadres.md` |
| WJ001 | Retourcode | Code die in een retourbericht het resultaat van de beoordeling van een ontvangen bericht(deel) weergeeft. | `WJ001_Retourcode.md` |
| WJ003 | Wettelijke vertegenwoordiging | Wettelijke vertegenwoordiging die voor de cliënt van toepassing is. | `WJ003_Wettelijke_vertegenwoordiging.md` |
| WJ232 | Juridische status | Juridische situatie die voor de cliënt van toepassing is. | `WJ232_Juridische_status.md` |
| WJ756 | Eenheid | Gecodeerde aanduiding van de eenheid waarin de omvang van een product of ondersteuning wordt uitgedrukt. | `WJ756_Eenheid.md` |
| WJ758 | Reden verzoek | Gecodeerde aanduiding voor de reden van een verzoek. | `WJ758_Reden verzoek.md` |
| WJ759 | Reden afwijzing verzoek | Gecodeerde aanduiding voor de reden van afwijzing van een verzoek. | `WJ759_Reden_afwijzing_verzoek.md` |
| WJ760 | Verzoek antwoord | Gecodeerde aanduiding voor het antwoord op een verzoek. | `WJ760_Verzoek antwoord.md` |
| WMO757 | Frequentie | Frequentie van de te leveren of geleverde Wmo-ondersteuning. | `WMO757_Frequentie.md` |


---

## Gebruik door JaapJunior

- Gebruik dit overzicht uitsluitend om de aanwezige codelijstdocumenten te vinden.
- De afzonderlijke codelijst is leidend voor de codewaarden, betekenissen en omschrijvingen.
- Leid een codebetekenis nooit af uit alleen het codenummer of uit een andere codelijst.
- Controleer vóór beantwoording of het genoemde bestand daadwerkelijk in de kennisbank aanwezig is.
- Een WJ-prefix betekent niet automatisch dat een codelijst uitsluitend bij iJw hoort. De hierboven opgenomen WJ-codelijsten zijn ook in de WMO-kennisbank aanwezig.
- WJ756 is de codelijst voor Eenheid; WMO757 is de codelijst voor Frequentie.
- Wanneer een bestand ontbreekt of niet kan worden opgehaald, meld dan dat de betreffende informatie niet in de opgehaalde WMO-bronnen is gevonden.

## AI-context

De opgenomen codelijsten kunnen relevant zijn voor onder meer:

- toewijzingen en wijzigingen;
- start- en stopberichten;
- verzoeken om toewijzing en wijziging;
- antwoordberichten;
- declaraties en declaratie-antwoorden;
- retourmeldingen en foutanalyse;
- validatie van berichtgegevens.

De precieze toepasselijkheid van een codelijst op een bericht of gegevenselement moet worden vastgesteld aan de hand van de officiële iWmo 3.2-specificaties en de afzonderlijke bronbestanden.
