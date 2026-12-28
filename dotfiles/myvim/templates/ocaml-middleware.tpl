(* --------------------------------------------------------- *)
(* File        : {{*file_name*}} *)
(* Author      : {{*author*}} *)
(* Email       : {{*email*}} *)
(* Date        : {{*date*}} *)
(* Description : OCAML MIDDLEWARE Template *)
(* --------------------------------------------------------- *)

open List

let add a b = a + b
let rec recursive n = if n <= 1 then 1 else n * recursive (n-1)

type {{*struct_name*}} = { id : int; name : string }

// {{*cursor*}}
{{*end*}}