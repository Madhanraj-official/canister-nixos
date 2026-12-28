# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : ELIXIR MODULE Template
# ---------------------------------------------------------

defmodule {{*camel_case_file*}} do

  defstruct [:id, :name]

  defprotocol Shape do
    def area(shape)
  end

// {{*cursor*}}
{{*end*}}