TARGET := gd_dsi
BUILD := build
SRC := src/main.c

CC := /opt/devkitpro/devkitARM/bin/arm-none-eabi-gcc
CFLAGS := -mthumb -mthumb-interwork -O2 -Wall
LDFLAGS := -mthumb -mthumb-interwork -O2 -Wall

all:
	mkdir -p $(BUILD)
	$(CC) $(CFLAGS) $(SRC) -o $(BUILD)/$(TARGET).elf $(LDFLAGS) -lc -lm -lnosys
	/opt/devkitpro/devkitARM/bin/arm-none-eabi-objcopy -O binary $(BUILD)/$(TARGET).elf $(BUILD)/$(TARGET).nds

clean:
	rm -rf $(BUILD)/*