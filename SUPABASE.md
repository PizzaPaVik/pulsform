# Synk mellan dator och iPhone (Supabase, gratis)

Appen fungerar utan synk: allt sparas då bara på enheten. Med synk följer avbockningar, vikter och reps med mellan dator och iPhone.

Supabase gratisnivå räcker gott. Inget kort behövs.

## 1. Skapa projektet
1. Gå till supabase.com och skapa ett konto.
2. Klicka **New project**. Välj en region nära dig (till exempel Stockholm eller Frankfurt) och skriv ett databaslösenord som du sparar.

## 2. Skapa tabellen och bildlagringen
1. Öppna **SQL Editor** i projektet.
2. Klistra in allt från `supabase/migrations/0001_app_state.sql` och klicka **Run**.
3. Gör samma sak med `supabase/migrations/0002_progress_photos.sql`.

Det skapar tabellen `app_state` och den privata bucketen `progress` för progressbilder. Radsäkerheten gör att varje konto bara kommer åt sin egen data och sin egen bildmapp. Bucketen är aldrig publik.

## 3. Inloggning
Gå till **Authentication → Sign In / Providers → Email**. Du har två val:
- Stäng av **Confirm email**. Då kan du logga in direkt efter att du skapat kontot.
- Låt det vara på. Sätt då **Authentication → URL Configuration → Site URL** till `https://pizzapavik.github.io/pulsform/` så att länken i mejlet går till appen.

## 4. Koppla appen
1. Gå till **Project Settings → API** (eller **Connect**). Kopiera **Project URL** och **publishable key** (eller **anon public key**).
2. Öppna Pulsform, tryck på knappen uppe till höger och sedan **Synk mellan enheter**.
3. Klistra in adress och nyckel. Tryck **Spara**.
4. Skriv e-post och lösenord. Tryck **Skapa konto** första gången och **Logga in** därefter.
5. Gör samma sak på den andra enheten med samma konto.

Nyckeln är offentlig och får finnas i appen. Det är radsäkerheten i steg 2 som skyddar datan.

## Så fungerar synken
- Appen hämtar senaste versionen när den öppnas och när du går tillbaka till den.
- Ändringar skickas upp någon sekund efter att du bockat av eller skrivit något.
- Den nyaste versionen vinner. Logga inte samma pass på två enheter samtidigt.
- Progressbilder och inspirationsbilder laddas upp till den privata bucketen och visas på den andra enheten när du är inloggad.
