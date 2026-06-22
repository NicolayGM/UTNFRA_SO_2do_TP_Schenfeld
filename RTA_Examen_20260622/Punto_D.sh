#!/bin/bash

sudo mkdir -p /tmp/2do_parcial/alumno /tmp/2do_parcial/equipo

echo "Nombre: Nicolas" | sudo tee /tmp/2do_parcial/alumno/datos_alumno.txt
echo "Apellido: Schenfeld" | sudo tee -a /tmp/2do_parcial/alumno/datos_alumno.txt

echo "IP: $(hostname -I | awk '{print $1}')" | sudo tee /tmp/2do_parcial/equipo/datos_equipo.txt
echo "Distribucion: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)" | sudo tee -a /tmp/2do_parcial/equipo/datos_equipo.txt

echo "%2PSupervisores ALL=(ALL) NOPASSWD: ALL" | sudo tee -a /etc/sudoers
