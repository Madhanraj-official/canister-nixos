% ---------------------------------------------------------
% File        : {{*file_name*}}
% Author      : {{*author*}}
% Email       : {{*email*}}
% Date        : {{*date*}}
% Description : ERLANG REPOSITORY Template
% ---------------------------------------------------------

-module({{*camel_case_file*}}).
-export([add/2, main/0]).

add(A, B) -> A + B.

-record({{*struct_name*}}, {id, name}).

// {{*cursor*}}
{{*end*}}