# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : NIX MODULE Template
# ---------------------------------------------------------

{ pkgs ? import <nixpkgs> {} }:

let
  user = { id = 1; };
in

# No OOP in nix

// {{*cursor*}}
{{*end*}}