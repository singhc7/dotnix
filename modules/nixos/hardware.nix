# dotnix — Portable auto-detected hardware support
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Hardware capabilities that Linux and udev can auto-detect at boot live here
# instead of in per-machine hardware-configuration.nix files. Each host's
# hardware-configuration.nix only needs to declare its disk mounts
# (fileSystems / swapDevices).

{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  imports = [
    # Standard NixOS fallback for non-detected devices (enables redistributable
    # firmware across Wi-Fi, GPU, Bluetooth, and NIC vendors).
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  hardware = {
    # Explicitly ensure redistributable firmware is on so udev can load the
    # right blobs for whichever Wi-Fi/BT/GPU hardware is present.
    enableRedistributableFirmware = lib.mkDefault true;

    # OpenGL / Vulkan / VA-API graphics stack (auto-selects Mesa on AMD/Intel/VM).
    graphics.enable = lib.mkDefault true;

    # Ship both AMD and Intel CPU microcode on x86; the kernel inspects CPUID at
    # early boot and applies only the matching vendor's updates.
    # KVM modules (kvm-amd / kvm-intel) are auto-loaded by udev on modern kernels.
    cpu = lib.mkIf pkgs.stdenv.hostPlatform.isx86 {
      amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
      intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    };
  };

  # Make common storage, bus, and VM drivers *available* in initrd.
  # Unlike `boot.initrd.kernelModules`, these are NOT force-loaded; udev only
  # loads the drivers that match hardware actually detected at boot.
  boot.initrd.availableKernelModules = [
    # Storage controllers (NVMe, SATA/AHCI, Intel VMD, SCSI/optical)
    "nvme"
    "ahci"
    "vmd"
    "sd_mod"
    "sr_mod"
    # USB & HID (external drives, keyboards for LUKS prompts)
    "xhci_pci"
    "ehci_pci"
    "uhci_hcd"
    "usb_storage"
    "usbhid"
    # SD / eMMC / laptop card readers
    "mmc_block"
    "sdhci_pci"
    "rtsx_pci_sdmmc"
    # Thunderbolt / USB4 external storage
    "thunderbolt"
    # Virtualization guests (QEMU/KVM, VirtualBox, VMware, Hyper-V)
    "virtio_pci"
    "virtio_scsi"
    "virtio_blk"
    "virtio_net"
    "ata_piix"
    "vmw_pvscsi"
    "hv_storvsc"
  ];
}
