# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : NIX MAIN Template
# ---------------------------------------------------------

{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  name = "{{*camel_case_file*}}";
  # {{*cursor*}}
  src = ./.;
}
{{*end*}}