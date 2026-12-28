# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : NIX TEST Template
# ---------------------------------------------------------

{ pkgs ? import <nixpkgs> {} }:

assert add 2 2 == 4;

// {{*cursor*}}
{{*end*}}