#! /bin/sh -ex

# disk.imgという名前の200MBの空ファイルを作成
qemu-img create -f raw disk.img 200M

# FAT形式でフォーマット
mkfs.fat -n 'MIKAN OS' -s 2 -f 2 -R 32 -F 32 disk.img

mkdir -p mnt

sudo mount -o loop disk.img mnt

sudo mkdir -p mnt/EFI/BOOT

sudo cp BOOTX64.EFI mnt/EFI/BOOT/BOOTX64.EFI

sudo umount mnt


