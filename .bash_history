whoami
sudo whoami
exit
sudo whoami
git --version
git clone https://github.com/upszot/UTN-FRA_SO_Examenes.git
./UTN-FRA_SO_Examenes/202406/script_Precondicion.sh
source ~/.bashrc
mkdir -p ~/RTA_Examen_$(date +%Y%m%d)
ls -la
history -a
ls -la ~/UTN-FRA_SO_Examenes/202406/
lsblk
sudo fdisk /dev/sdd
sudo fdisk -l /dev/sdd
sudo wipefs -a /dev/sdd1
sudo pvcreate /dev/sdd1
sudo vgcreate vg_datos /dev/sdd1
sudo vgs
sudo lvcreate -L 5M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_workareas vg_datos
sudo lvs
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_docker
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_workareas
sudo mkdir -p /work
sudo mount /dev/mapper/vg_datos-lv_docker /var/lib/docker
sudo mount /dev/mapper/vg_datos-lv_workareas /work
sudo systemctl restart docker
sudo systemctl status docker
sudo fdisk /dev/sdc
sudo fdisk -l /dev/sdc
sudo wipefs -a /dev/sdc1
sudo pvcreate /dev/sdc1
sudo vgcreate vg_temp /dev/sdc1
sudo vgs
sudo lvcreate -L 512M -n lv_swap vg_temp
sudo mkswap /dev/mapper/vg_temp-lv_swap
sudo swapon /dev/mapper/vg_temp-lv_swap
sudo lvs
free -h
swapon --show
sudo pvs
sudo vgs
cat ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
cd /usr/local/bin
ls
sudo vim gonzalezAltaUser-Groups.sh
sudo chmod +x gonzalezAltaUser-Groups.sh
ls -l gonzalezAltaUser-Groups.sh 
sudo ./gonzalezAltaUser-Groups.sh gonzalez ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
tail -5 /etc/passwd
tail -5 /etc/group
ls -ld /work/2P_*
mkdir -p ~/RTA_Examen_$(date +%Y%m%d)
sudo cp /usr/local/bin/gonzalezAltaUser-Groups.sh ~/RTA_Examen_$(date +%Y%m%d)/Punto_B.sh
ls -l ~/RTA_Examen_$(date +%Y%m%d)/
sudo vim ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
sudo mount -a
sudo swapon -a
cat /etc/fstab
ls -la ~/UTN-FRA_SO_Examenes/202406/docker/
cat ~/UTN-FRA_SO_Examenes/202406/docker/index.html
cat ~/UTN-FRA_SO_Examenes/202406/docker/Dockerfile
vim index.html
pwd
ls -l ~/UTN-FRA_SO_Examenes/202406/docker/index.html
cd ~/UTN-FRA_SO_Examenes/202406/docker/
pwd
vim index.html
cat index.html
pwd
vim dockerfile
cat Dockerfile
cat dockerfile
ls -l
mv dockerfile Dockerfile
vim Dockerfile
cat Dockerfile
ls -l
docker build -t web1-gonzalez .
sudo docker build -t web1-gonzalez .
groups
sudo usermod -aG docker $USER
groups
sudo docker build -t web1-gonzalez .
groups
docker images | grep web1-gonzalez
docker login
su - gonzalez
whoami
cd ~/UTN-FRA_SO_Examenes/202406/docker/
pwd
docker login -u aagustingonzalezdckr_pat_AppPp_xkNIdERv2IsDyM56tWGek
docker login -u aagustingonzalez
docker tag web1-gonzalez aagustingonzalez/web1-gonzalez
docker push aagustingonzalez/web1-gonzalez
docker logout
docker login -u aagustingonzalez
docker push aagustingonzalez/web1-gonzalez
vim run.sh
docker ps
curl http://localhost:8080
cat run.sh
chmod +x run.sh
./run.sh
docker ps
curl http://localhost:8080
vim ~/RTA_Examen_$(date +%Y%m%d)/Punto_C.sh
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_C.sh
curl http://localhost:8080
ls -la ~/UTN-FRA_SO_Examenes/202406/ansible/
pwd
ls -la ~/UTN-FRA_SO_Examenes/202406/ansible/
cat ~/UTN-FRA_SO_Examenes/202406/ansible/README.md
cat ~/UTN-FRA_SO_Examenes/202406/ansible/playbook.yml
ls -la ~/UTN-FRA_SO_Examenes/202406/ansible/roles/
ls -la ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/
ls -la ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/tasks/
cat ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/tasks/main.yml
cat ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/README.md
cat ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/defaults/main.yml
cat ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/vars/main.yml
cat ~/UTN-FRA_SO_Examenes/202406/ansible/ansible.cfg
ls -la ~/UTN-FRA_SO_Examenes/202406/ansible/inventory/
cat ~/UTN-FRA_SO_Examenes/202406/ansible/inventory/hosts
cd ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/
pwd
cd ~/UTN-FRA_SO_Examenes/202406/docker/
./run.sh
docker ps
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ls -l
cd ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/
mkdir templates
cd templates
vim datos_alumno.txt.j2
cat datos_alumno.txt.j2
vim datos_equipo.txt.j2
cat datos_equipo.txt.j2
cd ..
pwd
vim defaults/main.yml
cat defaults/main.yml
vim tasks/main.yml
cat tasks/main.yml 
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ansible-playbook -i inventory/hosts playbook.yml
ansible-playbook -i inventory/hosts playbook.yml --limit produccion --ask-become-pass
su - gonzalez
ansible-playbook -i inventory/hosts playbook.yml --limit produccion --ask-become-pass
sudo grep "2PSupervisores" /etc/sudoers
vim ~/RTA_Examen_$(date +%Y%m%d)/Punto_D.sh
e
exit
su - gonzalez
ex
newgrp docker
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
ls -l
cd RTA_Examen_20260621/
ls
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_B.sh
cat ~/RTA_Examen_$(date +%Y%m%d)/Punto_C.sh
cat Punto_A.sh
cat Punto_B.sh 
cat Punto_C.sh 
cat Punto_D.sh 
sudo cat /etc/fstab
sudo lvs
sudo blkid
history -a
history
sudo cat /etc/fstab
mount | grep work
swapon --show
cat /etc/fstab
docker ps
curl localhost:8080
docker ps
curl localhost:8080
cd ~/UTN-FRA_SO_Examenes/202406/docker
docker build -t web1-gonzalez .
docker run -d -p 8080:80 --name web1 web1-gonzalez
docker ps
curl localhost:8080
cat run.sh 
vim run.sh 
chmod +x run.sh 
./run.sh 
docker rm -f web1
./run.sh
docker ps
curl localhost:8080
cat ~/RTA_Examen_20260621/Punto_C.sh
vim ~/RTA_Examen_20260621/Punto_C.sh
chmod +x ~/RTA_Examen_20260621/Punto_C.sh
cat ~/RTA_Examen_20260621/Punto_C.sh
history -a
lslbk
lsblk
mount | grep -E "work|docker"
cat /etc/fstab
sudo vim /etc/fstab
sudo mount -a
sudo swapon -a
lsblk
df -h | grep work
df -h | grep docker
swapon --show
cd ~/RTA_Examen_20260621
ls -l
vim Punto_A.sh 
lsblk
sudo pvs
sudo vgs
sudo lvs
df -h
swapon --show
cat/etc/fstab
cat /etc/fstab
history -a
history
ls -l /usr/local/bin/ | grep AltaUser
ls -l /usr/local/bin/gonzalezAltaUser-Groups.sh
cat /etc/group | tail
cat /etc/passwd | tail
ls -l /home
tail -n 10 /etc/passwd
tail -n 10 /etc/group
cat ~/RTA_Examen_20260621/Punto_B.sh
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ls roles/2do_parcial/
cat roles/2do_parcial/tasks/main.yml
ls roles/2do_parcial/templates
cat roles/2do_parcial/templates/datos_alumno.txt.j2
cat roles/2do_parcial/templates/datos_equipo.txt.j2
cat roles/2do_parcial/vars/main.yml
cat inventory/hosts
cat playbook.yml
vim roles/2do_parcial/vars/main.yml
cat roles/2do_parcial/vars/main.yml
ansible-playbook -i inventory/hosts playbook.yml
sudo cat /etc/sudoers | grep 2PSupervisores
ls -l /tmp/2do_parcial/alumno/
ls -l /tmp/2do_parcial/equipo/
cat /tmp/2do_parcial/alumno/datos_alumno.txt
cat /tmp/2do_parcial/equipo/datos_equipo.txt
groups
sudo usermod -aG 2PSupervisores gonzalez
ansible-playbook -i inventory/hosts playbook.yml
vim inventory/hosts
ls -la ~/.ssh/
ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa -N ""
ansible-playbook -i inventory/hosts playbook.yml
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ansible-playbook -i inventory/hosts playbook.yml
ssh-copy-id gonzalez@127.0.0.1
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ansible-playbook -i inventory/hosts playbook.yml
vim Punto_D.sh
cd ~/RTA_Examen_20260621/
ls
cat Punto_D.sh 
ls -l
chmod +x Punto_*.sh
sudo ./Punto_D
sudo ./Punto_D.sh
sudo bash Punto_A.sh 
sudo bash Punto_D.sh 
vim Punto_D.sh
sudo bash Punto_D.sh 
vim Punto_D.sh
sudo bash Punto_D.sh 
vim Punto_D.sh
sudo bash Punto_D.sh 
vim Punto_D.sh
bash Punto_D.sh
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ls /tmp/2do_parcial
ls /tmp/2do_parcial/alumno
ls /tmp/2do_parcial/alumno/datos_alumno.txt 
cat /tmp/2do_parcial/alumno/datos_alumno.txt 
ls /tmp/2do_parcial/equipo
ls /tmp/2do_parcial/equipo/datos_equipo.txt 
cat /tmp/2do_parcial/equipo/datos_equipo.txt 
cd ~
pwd
ls
history -a
cp ~/.bash_history ~/UTN-FRA_SO_Examenes/
cp -r ~/RTA_Examen_20260621/ ~/UTN-FRA_SO_Examenes/
cd ~/UTN-FRA_SO_Examenes/
ls
ls -la
ls -l ~/UTN-FRA_SO_Examenes/RTA_Examen_20260621/
git status
git add .
git status
git commit -m "Entrega examen"
git config --global user.email "aagustingonzalez.4@gmail.com"
git config --global user.name "aagustingonzalez"
git commit -m "Entrega examen"
git push origin master
git remote -v
cd ~
mkdir UTNFRA_AYSO_2do_TP_Gonzalez
history -a
sudo useradd -m -s /bin/bash -G sudo gonzalez
sudo passwd gonzalez
