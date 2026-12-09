@echo off
rem Einmal nach dem Klonen ausfuehren (Doppelklick oder in der Eingabeaufforderung):
rem richtet den Git-Filter ein, der Preis- und Lagerfelder beim Hochladen leert.
rem Die Werte in der eigenen Arbeitskopie bleiben dabei erhalten.
cd /d "%~dp0.."
git config filter.kicad-supplier-data.clean "LC_ALL=C sed -E -f .gitfilters/strip-supplier-data.sed"
git config core.safecrlf false
git add --renormalize symbols
echo Filter eingerichtet: Preise und Lagerbestaende werden nicht mehr hochgeladen.
