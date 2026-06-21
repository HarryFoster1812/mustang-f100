sudo tee /sys/bus/pci/devices/0000:01:00.0/remove <<< 1
sudo tee /sys/bus/pci/rescan <<< 1
lspci -vvv -s 01:00.0
sudo setpci -s 01:00.0 COMMAND=0402

lspci -vvv -s 01:00.0
