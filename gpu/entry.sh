# Remove Nouveau modules
sleep 6
echo 0 > /sys/class/vtconsole/vtcon1/bind
sleep 2
rmmod nouveau
sleep 2

# see https://forums.balena.io/t/blacklist-drivers-in-host-os/163437/25

# For loading firmware into the card - WIP
# (-n switch below prevents a newline from being added)
echo -n "/run/mount" > /sys/module/firmware_class/parameters/path
cp /usr/src/nvidia/NVIDIA-Linux-x86_64-580.65.06/firmware/gsp_ga10x.bin /data


# Insert Nvidia modules
insmod /nvidia/driver/nvidia.ko
insmod /nvidia/driver/nvidia-modeset.ko
insmod /nvidia/driver/nvidia-uvm.ko

/usr/bin/nvidia-smi
nvidia-modprobe

sleep infinity
