USBメモリをPCに挿したときのデバイス名を/dev/sdbとしたときの\n
USBにブートファイルを配置する手順

sudo umount /dev/sdb1

sudo mkfs.fat /dev/sdb1

sudo mkdir -p /mnt/usbmem

sudo mount /dev/sdb1 /mnt/usbmem

sudo mkdir -p /mnt/usbmem/EFI/BOOT

sudo cp BOOTX64.EFI /mnt/usbmbm/EFI/BOOT

sudo umount /mnt/usbmem
