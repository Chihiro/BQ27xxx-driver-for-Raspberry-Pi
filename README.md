# BQ27xxx drivers for Raspberry Pi

## Prerequests

- Linux kernel `5.10.y` from [Raspberrry Pi Kernel Github](https://github.com/raspberrypi/linux/tree/rpi-5.10.y).
- TI BQ27xxx Gauges connected to Raspberry Pi `GPIO2 (I2C1 SDA)` `GPIO3 (I2C1 SCL)`.
- ToolChains：Download from [Raspberry Pi Cross Compilers](https://github.com/abhiTronix/raspberry-pi-cross-compilers?tab=readme-ov-file).
- Ubuntu Host or others.

## How to Compile

- Install Tools in the host machine.
  
  ```Bash
  sudo apt install bc bison flex libssl-dev make libc6-dev libncurses5-dev
  ```
- Get kernel Configs from currently running raspberry os.
  
  ```Bash
  sudo modprobe configs
  cp /proc/config.gz .
  zcat config.gz > .config
  ```
- Transfer  `.config` from your raspberry pi to your host machine's directory and copy to the linux kernel directory.
- Prepare modules compiling environment.
  
  ```Bash
  make ARCH=arm CROSS\_COMPILE=arm-linux-gnueabihf- modules\_prepare -j8
  ```
- Compile the `.ko	`modules
  
  - Modify the `Makefile`. Make sure the `KDIR=<path to your Kernel Directory>.`
  - Just in this repository：
    
    ```Bash
    make
    ```
- Compile the `.dtbo`
  
  - Modify the `.dts`, change the type of gauge to yours. This driver support:
    
    ```
    { "bq27200", BQ27000 },
    { "bq27210", BQ27010 },
    { "bq27500", BQ2750X },
    { "bq27510", BQ2751X },
    { "bq27520", BQ2752X },
    { "bq27500-1", BQ27500 },
    { "bq27510g1", BQ27510G1 },
    { "bq27510g2", BQ27510G2 },
    { "bq27510g3", BQ27510G3 },
    { "bq27520g1", BQ27520G1 },
    { "bq27520g2", BQ27520G2 },
    { "bq27520g3", BQ27520G3 },
    { "bq27520g4", BQ27520G4 },
    { "bq27521", BQ27521 },
    { "bq27530", BQ27530 },
    { "bq27531", BQ27531 },
    { "bq27541", BQ27541 },
    { "bq27542", BQ27542 },
    { "bq27546", BQ27546 },
    { "bq27742", BQ27742 },
    { "bq27545", BQ27545 },
    { "bq27411", BQ27411 },
    { "bq27421", BQ27421 },
    { "bq27425", BQ27425 },
    { "bq27426", BQ27426 },
    { "bq27441", BQ27441 },
    { "bq27621", BQ27621 },
    { "bq27z561", BQ27Z561 },
    { "bq28z610", BQ28Z610 },
    { "bq34z100", BQ34Z100 },
    { "bq78z100", BQ78Z100 },
    ```
  - ```
    dtc -I dts -O dtb -o bq27542_overlay.dtbo bq27542_overlay.dts
    ```
- Install on the raspberry pi.
  
  - Install `.ko`
    
    ```Bash
    sudo mkdir -p /lib/modules/\$(uname -r)/extra
    sudo cp \*.ko /lib/modules/\$(uname -r)/extra/
    sudo depmod -a
    sudo tee /etc/modules-load.d/bq27xxx.conf << EOF 
    bq27xxx_battery 
    bq27xxx_battery_i2c 
    EOF
    sudo modprobe bq27xxx_battery
    sudo modprobe bq27xxx_battery_i2c
    ```
  - Install the `.dtbo`
    
    ```
    cp *.dtbo /boot/overlays
    ```
  - add a line in `/boot/config.txt`
    
    ```
    dtoverlay=bq27542_overlay
    ```

## Demo

![](demo.png)

## If you are using [Pi-star](https://www.pistar.uk/)

Replace  files in your pi's `/var/www/dashboard` directory, using files in the `pistar_dashboard` of this repository.

![pi-star](pi-star.png)

## References

[TI official Drivers](https://www.ti.com.cn/tool/cn/BQ27XXXSW-LINUX)


