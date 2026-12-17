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

