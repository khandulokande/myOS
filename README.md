# myOS

**myOS** is a minimal bootable operating system for x86 PCs that prints a “Hello, World” message on boot.  
It is designed as a learning project for understanding **bootloaders, assembly programming, and OS basics**.


## Features

- Pure x86 assembly bootloader
- Prints `Hello, World from MyOS!` directly on boot
- Bootable ISO to test in VirtualBox or QEMU
- Easy to expand with a C kernel in the future


## Tools Required

- Visual Studio Code (VS Code) – Edit assembly files
- CMD or PowerShell - Command Prompt
- NASM – Assemble bootloader  
- OSCDIMG – Create bootable ISO
- VirtualBox – Run and test the OS


## Project Structure

```
myOS/
│
├─ boot.asm
├─ boot.bin
├─ README.md
└─ iso
    └─ myos.iso
```

## How to Build myOS

### Step 1: Assemble the Bootloader

Open **CMD** or **PowerShell** in the project folder and run:

```cmd
nasm -f bin boot.asm -o boot.bin
```

### Step 2: Create Bootable ISO

Use OSCDIMG to generate the ISO:
```cmd
oscdimg -b <PROJECT_PATH>\boot.bin -h -o -m <PROJECT_PATH>\iso <PROJECT_PATH>\iso\myos.iso
```

myos.iso → output ISO file

### Step 3: Run in VirtualBox

- Open VirtualBox → create a new VM
- Type: Other, Version: 32-bit
- Attach myos.iso to the CD-ROM in Storage settings
- Start the VM → you should see:

```
Hello, World from MyOS!
```

*Thank You*