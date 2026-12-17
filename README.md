# iot
# iot

https://www.youtube.com/playlist?list=PLrZ2zKOtC_-C4rWfapgngoe9o2-ng8ZBr

VBoxManage modifyvm "iot-1226" --nested-hw-virt on


## 1. Cle VM vers github team repo.

ssh-keygen -t ed25519 -C "vm-iot" -f ~/.ssh/id_ed25519_github
cat ~/.ssh/id_ed25519_github.pub

## 2. Cle ssh. Hote vers VM

VBoxManage modifyvm "iot-1226" --natpf1 "ssh,tcp,127.0.0.1,2222,,22"

sudo apt update && sudo apt install -y openssh-server
sudo systemctl enable --now ssh

## 3. sur l'hote creer la cle and add him to VM

ssh-keygen -t ed25519 -C "host-to-vm" -f ~/.ssh/id_ed25519_vm
ssh-copy-id -i ~/.ssh/id_ed25519_vm.pub -p 2222 iot@127.0.0.1
ssh -i ~/.ssh/id_ed25519_vm -p 2222 iot@127.0.0.1


## 4

cat /etc/os-release | head -3
whoami
grep -c -E 'vmx|svm' /proc/cpuinfo


sudo apt update
sudo apt full-upgrade -y
sudo apt install -y git curl wget gnupg ca-certificates openssh-server build-essential dkms linux-headers-amd64
sudo reboot

  ~ ssh -i ~/.ssh/id_ed25519_vm -p 2222 iot@127.0.0.1 



sudo apt update
wget -O- https://www.virtualbox.org/download/oracle_vbox_2016.asc | sudo gpg --dearmor -o /usr/share/keyrings/oracle-virtualbox-2016.gpg
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/oracle-virtualbox-2016.gpg] https://download.virtualbox.org/virtualbox/debian trixie contrib" | sudo tee /etc/apt/sources.list.d/virtualbox.list
sudo apt update
apt-cache policy virtualbox-7.2


sudo apt install -y virtualbox-7.2
VBoxManage --version


## Vagrant

sudo usermod -aG vboxusers iot
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo $VERSION_CODENAME) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update
apt-cache policy vagrant


sudo apt install -y vagrant
vagrant --version


