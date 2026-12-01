#!/bin/bash
sudo fdisk /dev/sdc << FDISK_EOF
n
p
1


t
8e
w
FDISK_EOF

sudo fdisk /dev/sdb << FDISK_EOF
n
p
1

+512M
t
82
w
FDISK_EOF

sudo partprobe /dev/sdc /dev/sdb

sudo mkswap /dev/sdb1
sudo swapon /dev/sdb1
echo "/dev/sdb1 none swap sw 0 0" | sudo tee -a /etc/fstab

sudo pvcreate /dev/sdc1
sudo vgcreate vg_Datos /dev/sdc1
sudo lvcreate -L 10M -n lv_docker vg_Datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_Datos

sudo mkfs.ext4 /dev/mapper/vg_Datos-lv_docker
sudo mkfs.ext4 /dev/mapper/vg_Datos-lv_multimedia

sudo systemctl stop docker
sudo mkdir -p /var/lib/docker /Multimedia
echo "/dev/mapper/vg_Datos-lv_docker /var/lib/docker ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "/dev/mapper/vg_Datos-lv_multimedia /Multimedia ext4 defaults 0 0" | sudo tee -a /etc/fstab
sudo mount -a
sudo systemctl start docker
