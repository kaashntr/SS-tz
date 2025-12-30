#!bin/sh
sudo dpkg -i /PATH/version-specific-package-name.deb
sudo dpkg -i mysql-apt-config_w.x.y-z_all.deb
sudo apt-get update
sudo apt-get install mysql-server -y
