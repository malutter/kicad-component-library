# Clean-Filter fuer *.kicad_sym (siehe .gitattributes und README, Abschnitt Git):
# leert beim Hochladen die Werte der Preis- und Lagerfelder
#   Price (EUR, <n> pcs), Price Mouser (EUR, <n> pcs), Stock (LCSC), Stock (Mouser)
# Die Felder selbst bleiben stehen, die Arbeitskopie wird nicht veraendert.
s/^([[:space:]]*\(property "(Price|Stock)[^"]*" )"[^"]*"/\1""/
