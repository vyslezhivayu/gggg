#!/bin/bash
set -e

echo "=== ASUS UX3405MA Arch + Hyprland installer ==="

# Проверка запуска от root
if [[ $EUID -ne 0 ]]; then
  echo "Запусти этот скрипт так: sudo ./install.sh"
  exit 1
fi

echo "[1/6] Обновление системы"
pacman -Syu --noconfirm

echo "[2/6] Установка Intel GPU драйверов (Meteor Lake / Arc)"
pacman -S --needed --noconfirm \
mesa libva intel-media-driver vulkan-intel \
libva-utils vulkan-tools

echo "[3/6] Звук (PipeWire)"
pacman -S --needed --noconfirm \
pipewire pipewire-alsa pipewire-pulse wireplumber

# Включаем сервисы PipeWire
systemctl --user enable --now pipewire pipewire-pulse wireplumber || true

echo "[4/6] ASUS ACPI / питание / Fn-клавиши"
pacman -S --needed --noconfirm \
asusctl power-profiles-daemon

systemctl enable --now asusctl power-profiles-daemon

echo "[5/6] Установка зависимостей для Hyprland"
pacman -S --needed --noconfirm \
wayland wayland-protocols xdg-desktop-portal-hyprland \
qt5-wayland qt6-wayland wl-clipboard grim slurp seatd

systemctl enable --now seatd

echo "[6/6] Полезные утилиты"
pacman -S --needed --noconfirm \
brightnessctl networkmanager bluez bluez-utils

systemctl enable --now NetworkManager bluetooth

echo "=== Установка завершена ==="
echo "Перезагрузите систему: reboot"
