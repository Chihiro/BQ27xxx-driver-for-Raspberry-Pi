# 模块驱动，必须以obj-m=xxx形式编写
obj-m += bq27xxx_battery_i2c.o bq27xxx_battery.o


KDIR = ../linux
CROSS = ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf-

all:
	$(MAKE) -C $(KDIR) M=$(PWD) $(CROSS) modules

clean:
	$(MAKE) -C $(KDIR) M=`pwd` $(CROSS) clean