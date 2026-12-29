##
#  Copyright (c) 2011 - 2022, ARM Limited. All rights reserved.
#  Copyright (c) 2014, Linaro Limited. All rights reserved.
#  Copyright (c) 2015 - 2020, Intel Corporation. All rights reserved.
#  Copyright (c) 2018, Bingxing Wang. All rights reserved.
#  Copyright (c) Microsoft Corporation.
#  Lenovo Legion Y700 Gen 2 (2023, asphalt) derived from the Nothing Phone (2) (pong) SM8475 package.
#
#  SPDX-License-Identifier: BSD-2-Clause-Patent
##

################################################################################
#
# Defines Section - statements that will be processed to create a Makefile.
#
################################################################################
[Defines]
  PLATFORM_NAME                  = asphalt
  PLATFORM_GUID                  = A7B3C2D1-6E4F-4A5B-8C9D-0E1F2A3B4C5D
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/asphaltPkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = asphaltPkg/asphalt.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 0

  #
  # Vendor UEFI modules under Binaries/<BINARIES_DEVICE>. pong carries the SM8475 QcomPkg
  # drivers of the same SM8475 BSP generation; Binaries/pong is used as the placeholder.
  #
  # asphaltPkg reuses the pong SM8475 vendor binaries (Binaries/pong); there is no stock
  # asphalt uefi.elf import yet. Replace with an asphalt import once one exists.
  BINARIES_DEVICE                = pong

  #
  # The initrd FAT discovery driver (PongBootMemoryDxe). unixnu passes the value of
  # board.toml [firmware.defines]; a standalone build_uefi.py build takes this default.
  #
!ifndef ASPHALT_INITRD_DISK_ENABLED
  DEFINE ASPHALT_INITRD_DISK_ENABLED = 1
!endif

  #
  # 0 = SM8475
  # 1 = SM8475    (Overclocked)
  # 2 = SM7475-AB
  #
  SOC_TYPE                       = 0

!include PalimaPkg/PalimaPkg.dsc.inc

[PcdsFixedAtBuild]
  #
  # DDR Memory
  #
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x80000000

  #
  # UEFI Stack
  #
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0xA760D000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  #
  # SMBIOS
  #
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"Lenovo"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Legion Y700 Gen 2"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"asphalt"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"Y700_Gen_2_asphalt"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"Legion Y700 Gen 2"

  #
  # Simple Frame Buffer
  #
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferWidth|2560
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferHeight|1600
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32

  #
  # Platform PEI
  #
  gQcomPkgTokenSpaceGuid.PcdPlatformType|"LA"

[LibraryClasses]
  # UniXNU boot manager core; DarwinBoot provides the XNU loader protocol.
  UniXNULib|UniXNUPkg/Library/UniXNULib/UniXNULib.inf

  #
  # Memory Libraries
  #
  MemoryMapLib|asphaltPkg/Library/MemoryMapLib/MemoryMapLib.inf

  #
  # QCOM Libraries
  #
  ConfigurationMapLib|asphaltPkg/Library/ConfigurationMapLib/ConfigurationMapLib.inf

[Components]
  UniXNUPkg/Application/UniXNU/UniXNU.inf
  UniXNUPkg/Driver/UniXNUDxe/UniXNUDxe.inf
  DarwinBootPkg/Driver/DarwinBoot.inf
  pongPkg/Drivers/PongBootMemoryDxe/PongBootMemoryDxe.inf

