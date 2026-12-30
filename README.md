# GTD Smart Assistant v0.2 (privécloud)

Deze versie bevat Supabase Auth (e-mail/wachtwoord), cloudopslag met PostgreSQL Row Level Security, taken, projecten en Weekly Review. Werkgegevens en Microsoft 365-integraties zijn **niet** actief.

## Installatie, volledig online via Replit
1. Maak een privéproject op https://supabase.com/dashboard .
2. Open **SQL Editor** en voer `supabase/schema.sql` uit.
3. Controleer in Supabase **Authentication > Providers > Email** of e-mailaanmelding aanstaat. Schakel e-mailbevestiging bij voorkeur in. Configureer onder **Authentication > URL Configuration** de Replit-URL als Site URL/Redirect URL wanneer nodig.
4. Maak in Replit een **Node.js**-project, upload de inhoud van deze ZIP, en gebruik de ingebouwde Shell/Run. Replit installeert packages uit `package.json` met `npm install`; start met `npm run dev`.
5. Voeg bij **Replit Secrets** de twee variabelen `VITE_SUPABASE_URL` en `VITE_SUPABASE_ANON_KEY` toe. Gebruik de **publishable/anon** sleutel uit Supabase Project Settings > API Keys, **nooit** `service_role` of secret key. Herstart Run.
6. Open de preview, maak een account en bevestig zo nodig je e-mailadres. Log in en test taken/projecten/reviews.

## Beveiliging en grenzen
- `VITE_`-waarden zijn zichtbaar in de browser. Dat is alleen toegestaan voor de Supabase publishable/anon key; bescherming komt van RLS.
- Houd het Replit-project privé; zet geen vertrouwelijke gegevens of sleutels in Git.
- Alle database-tabellen staan alleen `scope='private'` toe. **Voer geen bedrijfsinformatie in.** Zakelijke data vereist aparte, door IT goedgekeurde architectuur.
- De Supabase-database staat in de door jou gekozen regio. Controleer AVG, bewaartermijnen en back-ups voordat je echte privégegevens gebruikt.
- Deze versie heeft geen automatische migratie van v0.1-localStorage, geen offline-modus, geen AI/Outlook/Teams en geen gedeelde werk/privé-weergave.
- Er is nog geen productie-hardening zoals MFA-beleid, monitoring, rate limiting buiten providerinstellingen, export en auditlogging.

## Testchecklist
- Account registreren, bevestigen, aanmelden en afmelden.
- Taak aanmaken, status wijzigen, afronden en verwijderen.
- Project aanmaken en taak koppelen.
- Review opslaan en terugzien na verversen.
- In tweede testaccount verifiëren dat gegevens van het eerste account onzichtbaar zijn.
- Probeer SQL-insert met scope `work`: dit moet door de database worden geweigerd.

## Vervolg
Voor een echte hybride versie: afzonderlijke zakelijke datastore en Entra ID-authenticatie, server-side Graph-connector met minimale machtigingen en AI-voorstellen na menselijke goedkeuring.
