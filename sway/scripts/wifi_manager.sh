#!/bin/bash

# Colores para que se vea bien en la terminal
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # Sin color

show_menu() {
  echo -e "${BLUE}--- GESTOR DE WIFI (nmcli) ---${NC}"
  echo "1. Escanear redes disponibles"
  echo "2. Conectarse a una red"
  echo "3. Encender WiFi"
  echo "4. Apagar WiFi"
  echo "5. Ver estado actual"
  echo "6. Salir"
  echo -n "Elige una opción: "
}

scan_wifi() {
  echo -e "${GREEN}Escaneando redes...${NC}"
  # Muestra una tabla limpia con SSID, Seguridad y Señal
  nmcli --fields SSID,SECURITY,BARS device wifi list
}

connect_wifi() {
  scan_wifi
  echo ""
  echo -n "Escribe el nombre de la red (SSID): "
  read ssid
  echo -n "Escribe la contraseña: "
  read -s password
  echo ""
  echo -e "${GREEN}Intentando conectar a $ssid...${NC}"
  nmcli device wifi connect "$ssid" password "$password"
}

while true; do
  show_menu
  read opt
  case $opt in
  1) scan_wifi ;;
  2) connect_wifi ;;
  3) nmcli radio wifi on && echo -e "${GREEN}WiFi Encendido${NC}" ;;
  4) nmcli radio wifi off && echo -e "${RED}WiFi Apagado${NC}" ;;
  5) nmcli device status | grep wifi ;;
  6) exit 0 ;;
  *) echo -e "${RED}Opción no válida${NC}" ;;
  esac
  echo -e "\nPresiona Enter para continuar..."
  read
  clear
done
