(* --------------------------------------------------------- *)
(* File        : {{*file_name*}} *)
(* Author      : {{*author*}} *)
(* Email       : {{*email*}} *)
(* Date        : {{*date*}} *)
(* Description : COQ FUNCTION Template *)
(* --------------------------------------------------------- *)

Require Import Arith.

Fixpoint fact (n : nat) : nat :=
  match n with
  | 0 => 1
  | S n' => S n' * fact n'
  end.

// {{*cursor*}}
{{*end*}}