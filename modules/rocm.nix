{
  config,
  pkgs,
  ...
}:
{
  hardware.graphics.extraPackages = with pkgs; [
    rocmPackages.clr.icd
  ];

  # ROCm diagnostic utilities and libraries
  environment.systemPackages = with pkgs; [
    rocmPackages.rocminfo
    rocmPackages.rocm-smi
    rocmPackages.rocblas
    rocmPackages.hipblas
    clinfo
  ];
}
