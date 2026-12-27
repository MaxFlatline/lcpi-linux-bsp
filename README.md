LCPI PC T113 Linux BSP
Buildroot-based Linux board support package for LCPI PC board with Allwinner T113S3 SoC
Components:
  Buildroot 2026.11
  Linux 7.3
  U-Boot 2026.10
  BusyBox
  ARM Cortex-A7 toolchain with musl libc
Board-specific patches are maintained separately (and privately, cause.. not good)

Build prerequisites:
Linux host
Regular buildroot deps
  sudo apt update
  sudo apt install build-essential git wget cpio unzip rsync \
    bc file python3 libncurses-dev bzip2 gzip patch perl

Building BSP:
  initialize buildroot with external dir
    make -C buildroot \
      O="$PWD/output" \
      BR2_EXTERNAL="$PWD/br2_external" \
      lcpi_pc_t113_s3_defconfig
  build SDK
    make -C output

  The resulting bootable SD card image will be available at: output/images/sdcard.img

  Serial:
    i'm using UART3 115200 on PB6 PB7 3.3 V 8N1 (The only availiable port with correct voltages)

This project is under active development and i will be glad for feedback. Thanks
