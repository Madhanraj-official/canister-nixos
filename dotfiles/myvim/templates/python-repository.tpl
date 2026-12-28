# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : PYTHON REPOSITORY Template
# ---------------------------------------------------------

import sys
import os
from typing import List, Dict

def add(a: int, b: int) -> int:
    return a + b

def recursive(n: int) -> int:
    return 1 if n <= 1 else n * recursive(n-1)

from dataclasses import dataclass

@dataclass
class {{*struct_name*}}:
    id: int
    name: str

// {{*cursor*}}
{{*end*}}