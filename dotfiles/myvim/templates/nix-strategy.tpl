# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : NIX STRATEGY Template
# ---------------------------------------------------------

{ pkgs ? import <nixpkgs> {} }:

add = a: b: a + b;

let
  user = { id = 1; };
in

// {{*cursor*}}
{{*end*}}