# BirdRace i nettleseren

Spill på https://tyrenian.github.io/birdrace/, eller åpne `index.html` på PC-en. Mappen `leaflet` må ligge ved siden av `index.html` for at kartet skal vises. Spillet trenger ingen installasjon, konto eller egen server.

## Moduser

- **Én spiller:** velg varighet og område. Området er en sirkel (500 m til 5 km) rundt stedet der du trykker Start. Du får poeng per art, og registreringen stenger når tiden er ute.
- **Fri modus:** ingen tidsfrist, område eller poeng.
- **Flerspiller:** én lager jakten og deler koden, og de andre blir med med kode og kallenavn. Ingen konto. Se under.

Du kan se eller høre fuglen, og hver art teller én gang.

## Flerspiller

- Spillederen velger varighet og område (sirkel rundt der spillederen står), og starter for alle. Det går an å bli med etter start, men sluttiden er den samme.
- Alle ser stilling, løpende funn og kart over funnsteder. Oppdateringer kommer omtrent hvert fjerde sekund mens siden er åpen.
- Høyest poengsum vinner, og antall arter avgjør ved likhet. Er begge like, deler spillerne plassen.
- Spillederen kan rette art, slette funn, fjerne deltakere og avslutte for alle, til ti minutter etter slutt. En som er fjernet, kan bli med på nytt med koden.
- Uten dekning lagres funnene på telefonen og sendes senere. De teller hvis de kommer fram innen ti minutter etter slutt.
- Funnsted vises bare for dem som har sagt ja, og aldri for artene på listen over sensitive artsdata (Miljødirektoratets veileder M-606, vedlegg 1) eller for arter skrevet inn for hånd.
- Posisjoner slettes innen et kvarter etter slutt, resten etter et døgn. Se `personvern.html`.
- Spillet stoler på deltakerne: posisjon og tidspunkt kommer fra telefonen og kan jukses med.
- Plassen i jakten ligger i nettleseren. Bytter du telefon, må du bli med på nytt med et annet kallenavn.

### Server

- Supabase, regionen North EU (Stockholm). `supabase/oppsett.sql` lager alt og kan kjøres på nytt.
- Adressen og den offentlige nøkkelen står i `SERVER` i `index.html`. Er de tomme, er flerspiller slått av. Den hemmelige nøkkelen og databasepassordet skal aldri ligge her.
- Endrer du poeng, må du gjøre det både i `SPECIES` i `index.html` og i `supabase/oppsett.sql`.
- Gratisplanen settes på pause etter en uke uten bruk, og må da startes igjen i Supabase.

## Poeng

- Poengene bygger på antall fugleobservasjoner i Norge 2016–2025 hos GBIF (gbif.org), hentet 22. desember 2026.
- Skalaen er festet i to arter: gråspurv (237 298 observasjoner) gir 1, og gråstrupedykker (10 218) gir 10. Artene mellom er fordelt på en logaritmisk skala. Vanligere arter gir 1, og sjeldnere gir 10.
- Alle poeng og tall står i `poeng.csv`. Filen er til kontroll. Poengene spillet bruker, står i `SPECIES` i `index.html`.
- Tallene viser hvor ofte en art rapporteres, ikke nøyaktig hvor vanlig den er. De tar ikke hensyn til årstid eller landsdel.
- Skjønn: bydue er satt til 1 poeng (tallene ville gitt 4), fordi den trolig er sterkt underrapportert.
- Brunsisik ligger under gråsisik hos GBIF. Observasjoner ført som brunsisik er skilt ut, så begge tall er omtrentlige.
- Arter du skriver inn selv, gir 1 poeng (`OWN_POINTS`).
- Sett `SCORING` til `'arter'` for å la antall arter avgjøre i stedet.

## Posisjon

- Posisjon krever en https-adresse på mobil og virker ikke på den private Claude-lenken.
- Du kan ikke registrere når du sikkert er utenfor området. Er posisjonen unøyaktig, kommer tvilen deg til gode.
- Er posisjonen ukjent, kan du registrere, men arten merkes «Posisjon ikke bekreftet».
- Er posisjon avslått, kan du spille uten områdekontroll. Resultatet viser det.
- I én spiller og fri modus sender spillet ikke posisjonen din noe sted, og koordinatene slettes når runden er ferdig. Kartbildene hentes fra Kartverket, som dermed kan se omtrent hvilket område du er i. Med «Skjul kart» hentes de ikke.

## Kart

- Kartet vises når du spiller med område. Sirkelen er grensen, og punktet er deg. Skyggen rundt punktet viser hvor usikker posisjonen er.
- Grensen blir rød når du er utenfor.
- Uten dekning mangler kartbildet, men grensen og punktet vises fortsatt.
- Kart: © Kartverket, gråtonekart, CC BY 4.0. Kartvisning: Leaflet 1.9.4 (se `leaflet/LICENSE`).

## Statistikk, toppliste og sikkerhetskopi

- Statistikken teller alle fullførte runder: antall arter, funn og runder, og en artsliste med dato for første funn.
- Topplisten viser dine ti beste runder for én spiller, delt etter valgt varighet. Størrelsen på området vises, men deler ikke listen. Runder fra spillets første versjon har ikke poeng og er bare med i statistikken.
- «Lagre kopi» gir en fil med alle rundene. «Hent inn kopi» legger til rundene som mangler, og overskriver ingenting.

## Andre begrensninger

- Runder lagres bare i nettleseren du bruker, og forsvinner hvis nettleserdata slettes.
- Siden må være åpnet før du mister dekningen. Laster telefonen siden på nytt uten dekning, kommer den ikke opp før du har nett igjen. Registrerte arter er fortsatt lagret.
- Klokken stemmer selv om skjermen låses, men det kommer ingen lyd eller varsel når tiden er ute. Posisjonen oppdateres ikke mens skjermen er låst.

## Artslisten

325 arter, men ikke alle arter påvist i Norge. Norske navn er fra den norske navnefilen i BirdNET-Analyzer v1.5.1 (https://github.com/kahst/BirdNET-Analyzer/tree/v1.5.1). Alkekonge, toppskarv, stellerand, ismåke og bydue er fra Store norske leksikon (snl.no). «Klippedue» gir treff på bydue.
