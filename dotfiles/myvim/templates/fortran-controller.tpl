! ---------------------------------------------------------
! File        : {{*file_name*}}
! Author      : {{*author*}}
! Email       : {{*email*}}
! Date        : {{*date*}}
! Description : FORTRAN CONTROLLER Template
! ---------------------------------------------------------

use iso_c_binding

contains
function add(a, b) result(c)
  integer, intent(in) :: a, b
  integer :: c
  c = a + b
end function add

type :: {{*struct_name*}}
  integer :: id
end type {{*struct_name*}}

// {{*cursor*}}
{{*end*}}