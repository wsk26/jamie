set -e

echo "==> Настройка рабочей станции jamie-ws01..."
hostnamectl set-hostname jamie-ws01.ext.ws.kz
timedatectl set-timezone Asia/Almaty
apt-get update -y
export DEBIAN_FRONTEND=noninteractive

# Убрали network-manager-wireguard, добавили wireguard и wireguard-tools
echo "==> Установка GNOME и необходимых программ (это займет время)..."
apt-get install -y locales task-gnome-desktop firefox-esr thunderbird wireguard wireguard-tools sudo

sed -i 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen
locale-gen
update-locale LANG=en_US.UTF-8

echo "==> Настройка сети..."
cat <<EOF > /etc/network/interfaces
auto lo
iface lo inet loopback

auto ens3
iface ens3 inet static
    address 1.1.1.20/24
    gateway 1.1.1.10
iface ens3 inet6 static
    address 2001:db8:1111::20/64
    gateway 2001:db8:1111::10
EOF

echo "==> Создание пользователя Jamie Oliver..."
useradd -m -G sudo -s /bin/bash jamie || true
echo "jamie:Skill39!" | chpasswd

echo "==> Включение автозагрузки графического интерфейса..."
systemctl set-default graphical.target

echo "==> Готово! Настройка завершена. Обязательно выполните перезагрузку (reboot), чтобы зайти в GNOME."

rm -f script.sh
