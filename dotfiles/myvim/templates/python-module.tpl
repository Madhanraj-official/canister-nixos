# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : PYTHON MODULE Template
# ---------------------------------------------------------

import sys
import os
from typing import List, Dict

from dataclasses import dataclass

@dataclass
class {{*struct_name*}}:
    id: int
    name: str

class {{*class_name*}}:
    def __init__(self) -> None:
        # {{*cursor*}}
        pass

// {{*cursor*}}
{{*end*}}