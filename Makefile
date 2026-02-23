SDK_PREFIX ?= arm-none-eabi-
CC = $(SDK_PREFIX)gcc
OBJCOPY = $(SDK_PREFIX)objcopy
QEMU = /home/nazar/opt/xPacks/qemu-arm/xpack-qemu-arm-7.2.0-1/bin/qemu-system-gnuarmeclipse

all: target

target:
	$(CC) -x assembler-with-cpp -c -O0 -g3 -mcpu=cortex-m4 -mthumb -Wall start.S -o start.o
	$(CC) start.o -mcpu=cortex-m4 -mthumb -Wall --specs=nosys.specs -nostdlib -lgcc -T./lscript.ld -o firmware.elf

qemu:
	$(OBJCOPY) -O binary -F elf32-littlearm firmware.elf firmware.bin
	$(QEMU) --board STM32F4-Discovery --mcu STM32F407VG --image firmware.bin -s -S -nographic

clean:
	rm -f *.o *.elf *.bin
