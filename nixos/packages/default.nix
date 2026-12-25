{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./latex.nix
      ./misc.nix
    ];
}
