! ---------------------------------------------------------
! File        : {{*file_name*}}
! Author      : {{*author*}}
! Email       : {{*email*}}
! Date        : {{*date*}}
! Description : FORTRAN FUNCTION Template
! ---------------------------------------------------------

use iso_c_binding

contains
function add(a, b) result(c)
  integer, intent(in) :: a, b
  integer :: c
  c = a + b
end function add

// {{*cursor*}}
{{*end*}}