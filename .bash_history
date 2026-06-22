sudo cp -r /home/vagrant/UTN-FRA_SO_Examenes /home/Nicolas/
sudo chown -R Nicolas:Nicolas /home/Nicolas/UTN-FRA_SO_Examenes
ls ~/UTN-FRA_SO_Examenes
cd ~
pwd
mkdir -p ~/RTA_Examen_$(date +%Y%m%d)
ls ~
sudo pvs
sudo vgs
sudo lvs
whoami
sudo pvs
sudo vgs
sudo lvs
df -h
swapon --show
touch ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
# Creacion de particiones LVM
sudo fdisk /dev/sdc
sudo fdisk /dev/sdd
# Creacion de Physical Volumes
sudo pvcreate /dev/sdc1
sudo pvcreate /dev/sdd1
# Creacion de Volume Groups
sudo vgcreate vg_datos /dev/sdc1
sudo vgcreate vg_temp /dev/sdd1
# Creacion de Logical Volumes
sudo lvcreate -L 5M -n lv_docker vg_datos
sudo lvcreate -L 1536M -n lv_workareas vg_datos
sudo lvcreate -L 512M -n lv_swap vg_temp
# Formateo
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_workareas
sudo mkswap /dev/vg_temp/lv_swap
# Creacion de directorios
sudo mkdir -p /work
sudo mkdir -p /var/lib/docker
# Montaje
sudo mount /dev/vg_datos/lv_workareas /work
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
# Activacion de swap
sudo swapon /dev/vg_temp/lv_swap
# Verificaciones
sudo pvs
sudo vgs
sudo lvs
df -h
swapon --show
cat > ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
ls -la ~/UTN-FRA_SO_Examenes/202406/bash_script
sudo nano /usr/local/bin/SchenfeldAltaUser-Groups.sh
whoami
pwd
cd ~
ls
cp -r /home/vagrant/UTN-FRA_SO_Examenes ~/
su - vagrant
cd
sudo pvs
sudo vgs
sudo lvs
/usr/local/bin/<tu-apellido>AltaUser-Groups.sh 
cd usr/local/bin/
ls -la ~/UTN-FRA_SO_Examenes/202406/bash_script
whoami
./UTN-FRA_SO_Examenes/202406/script_Precondicion.sh 
source ~/.bashrc 
cat << 'EOF' > ~/SchenfeldAltaUser-Groups.sh
fi

ARCHIVO=$2

IFS=$'\n'

for LINEA in `cat $ARCHIVO | grep -v ^#`
    sudo groupadd -f "$GRUPO"
    sudo useradd -m -s /bin/bash -g "$GRUPO" -p "$PASS_HASH" "$USUARIO"
    
    echo "Usuario $USUARIO creado con éxito."
done
 su Nicolas
nicolas
su Nicolasolas
ica

su Nicolas
cd
cat << 'EOF' > ~/SchenfeldAltaUser-Groups.sh
#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Uso: $0 <usuario_clave> <archivo_usuarios>"
    exit 1
fi

USUARIO_CLAVE=$1
ARCHIVO=$2
PASS_HASH=$(sudo grep "^$USUARIO_CLAVE:" /etc/shadow | awk -F: '{print $2}')

ANT_IFS=$IFS
IFS=$'\n'

for LINEA in `cat $ARCHIVO | grep -v ^#`
do
    USUARIO=$(echo $LINEA | awk -F ':' '{print $1}')
    GRUPO=$(echo $LINEA | awk -F ':' '{print $2}')

    sudo groupadd -f "$GRUPO"
    sudo useradd -m -s /bin/bash -g "$GRUPO" -p "$PASS_HASH" "$USUARIO"
    echo "Usuario $USUARIO creado con éxito."
done

IFS=$ANT_IFS
EOF

chmod +x ~/SchenfeldAltaUser-Groups.sh
sudo mv ~/SchenfeldAltaUser-Groups.sh /usr/local/bin/SchenfeldAltaUser-Groups.sh
mkdir -p ~/RTA_Examen_20251111
cp /usr/local/bin/SchenfeldAltaUser-Groups.sh ~/RTA_Examen_20260622/
cat ~/SchenfeldAltaUser-Groups.sh
cat << 'EOF' > ~/SchenfeldAltaUser-Groups.sh
#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Uso: $0 <usuario_clave> <archivo_usuarios>"
    exit 1
fi

USUARIO_CLAVE=$1
ARCHIVO=$2
PASS_HASH=$(sudo grep "^$USUARIO_CLAVE:" /etc/shadow | awk -F: '{print $2}')

ANT_IFS=$IFS
IFS=$'\n'

for LINEA in `cat $ARCHIVO | grep -v ^#`
do
    USUARIO=$(echo $LINEA | awk -F ':' '{print $1}')
    GRUPO=$(echo $LINEA | awk -F ':' '{print $2}')

    sudo groupadd -f "$GRUPO"
    sudo useradd -m -s /bin/bash -g "$GRUPO" -p "$PASS_HASH" "$USUARIO"
    echo "Usuario $USUARIO creado con éxito."
done

IFS=$ANT_IFS
EOF

chmod +x ~/SchenfeldAltaUser-Groups.sh
sudo mv ~/SchenfeldAltaUser-Groups.sh /usr/local/bin/SchenfeldAltaUser-Groups.sh
mkdir -p ~/RTA_Examen_20260622
sudo cp /usr/local/bin/SchenfeldAltaUser-Groups.sh ~/RTA_Examen_20260622/SchenfeldAltaUser-Groups.sh
cat /usr/local/bin/SchenfeldAltaUser-Groups.sh
sudo /usr/local/bin/SchenfeldAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
cat ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
cat << 'EOF' > ~/SchenfeldAltaUser-Groups.sh
#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Uso: $0 <usuario_clave> <archivo_usuarios>"
    exit 1
fi

USUARIO_CLAVE=$1
ARCHIVO=$2
PASS_HASH=$(sudo grep "^$USUARIO_CLAVE:" /etc/shadow | awk -F: '{print $2}')

ANT_IFS=$IFS
IFS=$'\n'

for LINEA in `cat $ARCHIVO | grep -v ^#`
do
    USUARIO=$(echo $LINEA | awk -F ',' '{print $1}')
    GRUPO=$(echo $LINEA | awk -F ',' '{print $2}')
    HOME_DIR=$(echo $LINEA | awk -F ',' '{print $3}')

    sudo groupadd -f "$GRUPO"
    sudo useradd -m -d "$HOME_DIR" -s /bin/bash -g "$GRUPO" -p "$PASS_HASH" "$USUARIO"
    echo "Usuario $USUARIO creado con éxito en $HOME_DIR."
done

IFS=$ANT_IFS
EOF

chmod +x ~/SchenfeldAltaUser-Groups.sh
sudo mv ~/SchenfeldAltaUser-Groups.sh /usr/local/bin/SchenfeldAltaUser-Groups.sh
sudo cp /usr/local/bin/SchenfeldAltaUser-Groups.sh ~/RTA_Examen_20260622/SchenfeldAltaUser-Groups.sh
sudo /usr/local/bin/SchenfeldAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
sudo lvs
df -h
swapon --show
cd ~
git clone https://github.com/tu-usuario/UTNFRA_SO_2do_TP_Schenfeld.git
cd ~
mkdir UTNFRA_SO_2do_TP_Schenfeld
cd UTNFRA_SO_2do_TP_Schenfeld
git init
cp -r ~/UTN-FRA_SO_Examenes/202406
cp -r ~/RTA_Examen_20260622
cd
[200~cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh~
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
cat << 'EOF' > ~/RTA_Examen_20260622/Punto_B.sh
#!/bin/bash

# 1. Creación del script en /usr/local/bin
cat << 'INTERNAL_EOF' > ~/SchenfeldAltaUser-Groups.sh
#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Uso: $0 <usuario_clave> <archivo_usuarios>"
    exit 1
fi

USUARIO_CLAVE=$1
ARCHIVO=$2
PASS_HASH=$(sudo grep "^$USUARIO_CLAVE:" /etc/shadow | awk -F: '{print $2}')

ANT_IFS=$IFS
IFS=$'\n'

for LINEA in \`cat $ARCHIVO | grep -v ^#\`
do
    USUARIO=$(echo $LINEA | awk -F ',' '{print $1}')
    GRUPO=$(echo $LINEA | awk -F ',' '{print $2}')
    HOME_DIR=$(echo $LINEA | awk -F ',' '{print $3}')

    sudo groupadd -f "$GRUPO"
    sudo useradd -m -d "$HOME_DIR" -s /bin/bash -g "$GRUPO" -p "$PASS_HASH" "$USUARIO"
    echo "Usuario $USUARIO creado con éxito."
done

IFS=$ANT_IFS
INTERNAL_EOF

# 2. Permisos y movimiento al sistema
chmod +x ~/SchenfeldAltaUser-Groups.sh
sudo mv ~/SchenfeldAltaUser-Groups.sh /usr/local/bin/SchenfeldAltaUser-Groups.sh

# 3. Ejecución de prueba
sudo /usr/local/bin/SchenfeldAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
EOF

chmod +x ~/RTA_Examen_20260622/Punto_B.sh
cd
cat << 'EOF' > ~/RTA_Examen_20260622/Punto_B.sh
#!/bin/bash

cat << 'INTERNAL_EOF' > ~/SchenfeldAltaUser-Groups.sh
#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Uso: $0 <usuario_clave> <archivo_usuarios>"
    exit 1
fi

USUARIO_CLAVE=$1
ARCHIVO=$2
PASS_HASH=$(sudo grep "^$USUARIO_CLAVE:" /etc/shadow | awk -F: '{print $2}')

ANT_IFS=$IFS
IFS=$'\n'

for LINEA in \`cat $ARCHIVO | grep -v ^#\`
do
    USUARIO=$(echo $LINEA | awk -F ',' '{print $1}')
    GRUPO=$(echo $LINEA | awk -F ',' '{print $2}')
    HOME_DIR=$(echo $LINEA | awk -F ',' '{print $3}')

    sudo groupadd -f "$GRUPO"
    sudo useradd -m -d "$HOME_DIR" -s /bin/bash -g "$GRUPO" -p "$PASS_HASH" "$USUARIO"
    echo "Usuario $USUARIO creado con éxito."
done

IFS=$ANT_IFS
INTERNAL_EOF


chmod +x ~/SchenfeldAltaUser-Groups.sh
sudo mv ~/SchenfeldAltaUser-Groups.sh /usr/local/bin/SchenfeldAltaUser-Groups.sh


sudo /usr/local/bin/SchenfeldAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
EOF

cat << 'EOF' > ~/RTA_Examen_20260622/Punto_B.sh
#!/bin/bash

cat << 'INTERNAL_EOF' > ~/SchenfeldAltaUser-Groups.sh
#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Uso: $0 <usuario_clave> <archivo_usuarios>"
    exit 1
fi

USUARIO_CLAVE=$1
ARCHIVO=$2
PASS_HASH=$(sudo grep "^$USUARIO_CLAVE:" /etc/shadow | awk -F: '{print $2}')

ANT_IFS=$IFS
IFS=$'\n'

for LINEA in \`cat $ARCHIVO | grep -v ^#\`
do
    USUARIO=$(echo $LINEA | awk -F ',' '{print $1}')
    GRUPO=$(echo $LINEA | awk -F ',' '{print $2}')
    HOME_DIR=$(echo $LINEA | awk -F ',' '{print $3}')

    sudo groupadd -f "$GRUPO"
    sudo useradd -m -d "$HOME_DIR" -s /bin/bash -g "$GRUPO" -p "$PASS_HASH" "$USUARIO"
    echo "Usuario $USUARIO creado con éxito."
done

IFS=$ANT_IFS
INTERNAL_EOF


chmod +x ~/SchenfeldAltaUser-Groups.sh
sudo mv ~/SchenfeldAltaUser-Groups.sh /usr/local/bin/SchenfeldAltaUser-Groups.sh


sudo /usr/local/bin/SchenfeldAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
EOF

cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_B.sh
cd ~/UTN-FRA_SO_Examenes/202406/docker/
cat << 'EOF' > index.html
<html>
<body>
    <h1>Parcial de SO - Nicolas Schenfeld</h1>
    <p>Division: [Tu-Division]</p>
</body>
</html>
EOF

cat << 'EOF' > Dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EOF

sudo docker build -t web1-schenfeld .
cat << 'EOF' > run.sh
#!/bin/bash
docker run -d -p 8080:80 --name web1-container web1-schenfeld
EOF

chmod +x run.sh
cat << 'EOF' > ~/RTA_Examen_20260622/Punto_C.sh
#!/bin/bash

sudo docker build -t web1-schenfeld .

./run.sh
EOF

chmod +x ~/RTA_Examen_20260622/Punto_C.sh
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_C.sh
cd
sudo docker login
sudo docker tag web1-schenfeld nicolaysg/web1-schenfeld
adas
sudo docker push nicolaysg/web1-schenfeld
cat << 'EOF' >> ~/RTA_Examen_20260622/Punto_C.sh

sudo docker tag web1-schenfeld nicolaysg/web1-schenfeld
sudo docker push nicolaysg/web1-schenfeld
EOF

#!/bin/bash
cat << 'EOF' > ~/UTN-FRA_SO_Examenes/202406/docker/run.sh
#!/bin/bash

sudo docker run -d -p 8080:80 --name web1-container nicolaysg/web1-schenfeld
EOF

cat ~/UTN-FRA_SO_Examenes/202406/docker/run.shs[200~chmod +x ~/UTN-FRA_SO_Examenes/202406/docker/run.shNicolas@NicolasSchenfeldParcial:~$ cat ~/UTN-FRA_SO_Examenes/202406/docker/run.shs^[[200~chmod +x ~/UTN-FRA_SO_Examenes/202406/docker/run.sh      >cd
chmod +x ~/UTN-FRA_SO_Examenes/202406/docker/run.sh
cat ~/UTN-FRA_SO_Examenes/202406/docker/run.sh
cd
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
mkdir -p templates
aasdsas
mkdir -p templates
cat << 'EOF' > templates/datos_alumno.txt.j2
Nombre: Nicolas
Apellido: Schenfeld
Division: 115
EOF

cat << 'EOF' > templates/datos_equipo.txt.j2
IP: {{ ansible_default_ipv4.address }}
Distribucion: {{ ansible_distribution }}
Cores: {{ ansible_processor_count }}
EOF

cat << 'EOF' > playbook.yml
---
- name: Automatización del Parcial
  hosts: localhost
  become: yes
  tasks:
    - name: Crear directorios
      file:
        path: "{{ item }}"
        state: directory
      loop:
        - /tmp/2do_parcial/alumno
        - /tmp/2do_parcial/equipo

    - name: Generar datos alumno
      template:
        src: templates/datos_alumno.txt.j2
        dest: /tmp/2do_parcial/alumno/datos_alumno.txt

    - name: Generar datos equipo
      template:
        src: templates/datos_equipo.txt.j2
        dest: /tmp/2do_parcial/equipo/datos_equipo.txt

    - name: Configurar sudoers para 2PSupervisores
      lineinfile:
        path: /etc/sudoers
        line: '%2PSupervisores ALL=(ALL) NOPASSWD: ALL'
        validate: 'visudo -cf %s'
EOF

cd
sudo cp -r /home/vagrant/UTN-FRA_SO_Examenes /home/Nicolas/
sudo cp -r /home/vagrant/RTA_Examen_20260622 /home/Nicolas/
sudo chown -R Nicolas:Nicolas /home/Nicolas/UTN-FRA_SO_Examenes
sudo chown -R Nicolas:Nicolas /home/Nicolas/RTA_Examen_20260622
lsblk
df -h
swapon --show
ls -l /usr/local/bin/SchenfeldAltaUser-Groups.sh
sudo /usr/local/bin/SchenfeldAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
grep "usuario_de_prueba" /etc/passwd
sudo docker images
~/UTN-FRA_SO_Examenes/202406/docker/run.sh
curl -I localhost:8080
ls -l /tmp/2do_parcial/alumno/datos_alumno.txt
ls -l /tmp/2do_parcial/equipo/datos_equipo.txt
sudo grep "2PSupervisores" /etc/sudoers
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ls playbook.yml
ansible-playbook -i inventory playbook.yml
ls -l /tmp/2do_parcial/alumno/datos_alumno.txt
ls -l /tmp/2do_parcial/equipo/datos_equipo.txt
sudo grep "2PSupervisores" /etc/sudoers
cat << 'EOF' > inventory
localhost ansible_connection=local
EOF

ansible-playbook -i inventory playbook.yml
sudo mkdir -p /tmp/2do_parcial/alumno /tmp/2do_parcial/equipo
echo "Nombre: Nicolas" | sudo tee /tmp/2do_parcial/alumno/datos_alumno.txt
echo "Apellido: Schenfeld" | sudo tee -a /tmp/2do_parcial/alumno/datos_alumno.txt
echo "IP: $(hostname -I | awk '{print $1}')" | sudo tee /tmp/2do_parcial/equipo/datos_equipo.txt
echo "Distribucion: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)" | sudo tee -a /tmp/2do_parcial/equipo/datos_equipo.txt
echo "%2PSupervisores ALL=(ALL) NOPASSWD: ALL" | sudo tee -a /etc/sudoers
ls -l /tmp/2do_parcial/alumno/datos_alumno.txt
ls -l /tmp/2do_parcial/equipo/datos_equipo.txt
sudo grep "2PSupervisores" /etc/sudoers
cat << 'EOF' > ~/RTA_Examen_20260622/Punto_D.sh
#!/bin/bash

sudo mkdir -p /tmp/2do_parcial/alumno /tmp/2do_parcial/equipo

echo "Nombre: Nicolas" | sudo tee /tmp/2do_parcial/alumno/datos_alumno.txt
echo "Apellido: Schenfeld" | sudo tee -a /tmp/2do_parcial/alumno/datos_alumno.txt

echo "IP: $(hostname -I | awk '{print $1}')" | sudo tee /tmp/2do_parcial/equipo/datos_equipo.txt
echo "Distribucion: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)" | sudo tee -a /tmp/2do_parcial/equipo/datos_equipo.txt

echo "%2PSupervisores ALL=(ALL) NOPASSWD: ALL" | sudo tee -a /etc/sudoers
EOF

cd ~/UTNFRA_SO_2do_TP_Schenfeld
cd
ls -l /tmp/2do_parcial/alumno/datos_alumno.txt
ls -l /usr/local/bin/SchenfeldAltaUser-Groups.sh
cd ~/UTNFRA_SO_2do_TP_Schenfeld
ls -R
cd
cp ~/RTA_Examen_20260622/*.sh ~/UTNFRA_SO_2do_TP_Schenfeld/
cp -r ~/UTN-FRA_SO_Examenes/202406 ~/UTNFRA_SO_2do_TP_Schenfeld/
cd ~/UTNFRA_SO_2do_TP_Schenfeld
ls -R
cd
git config --global user.email nicolasschen@hotmail.com
git config --global user.name "Nicolas Schenfeld"
cd ~/UTNFRA_SO_2do_TP_Schenfeld
ls -R
mkdir -p RTA_Examen_20260622
mv Punto_A.sh Punto_B.sh Punto_C.sh Punto_D.sh SchenfeldAltaUser-Groups.sh RTA_Examen_20260622/
ls -R
history -a
cp -r ~/UTN-FRA_SO_Examenes/202406
cp -r ~/RTA_Examen_20260622
