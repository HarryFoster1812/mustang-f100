#! /bin/bash
echo $1
echo $2
sudo busybox devmem 0xa2200000 32 $1
sudo busybox devmem 0xa2200010 32 $2
sudo busybox devmem 0xa2200020 32
