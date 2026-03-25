# Anunciamos el inicio del proceso
echo "1. Consultando VizieR TAP mediante ADQL..."

ADQL = "SELECT g.Source, g.Gmag, a.W1mag FROM 'I/355/gaiadr3' AS g JOIN 'II/328/allwise' AS a ON 1=CONTAINS(POINT('ICRS', a.RAJ2000, a.DEJ2000), CIRCLE('ICRS', g.RA_ICRS, g.DE_ICRS, 2./3600.))"

# Reemplazamos los espacios por '+' usando 'sed' para que la URL no se rompa en internet
URL_ADQL=$(echo $ADQL | sed 's/ /+/g')
# Definimos el Endpoint base de VizieR
TAP_URL="https://tapvizier.cds.unistra.fr/TAPVizieR/tap/sync?request=doQuery&lang=ADQL&format=csv&query="

# Ejecutamos wget combinando el Endpoint y la consulta codificada
wget -q -O magallanes.csv "$TAP_URL$URL_ADQL"
echo "Descarga finalizada: magallanes.csv"

echo "2. Ejecutando magallanes.py"
python3 magallanes.py

echo "¡Ejecución finalizada!"
