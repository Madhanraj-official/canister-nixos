# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : NIX STRUCT Template
# ---------------------------------------------------------

{ pkgs ? import <nixpkgs> {} }:

let
  user = { id = 1; };
in

// {{*cursor*}}
{{*end*}}